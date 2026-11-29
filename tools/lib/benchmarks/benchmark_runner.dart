// ignore_for_file: avoid-non-ascii-symbols

import "dart:convert";
import "dart:io";

import "package:path/path.dart" as p;

import "benchmark_config.dart";

/// An Android setting, as `adb shell settings get|put <namespace> <key>`
/// reads or writes it.
typedef _DeviceSetting = ({String key, String namespace, String value});

/// Runs the benchmark workflow for a configured example project.
final class BenchmarkRunner {
  new({
    required this.config,
    this.verbose = false,
    this.dryRun = false,
    DateTime Function()? now,
  }) : _root = _resolveRoot(Directory.current.path, config.examplePath),
       _now = now ?? DateTime.now;

  final BenchmarkConfig config;
  final bool verbose;
  final bool dryRun;

  /// What `settings get` prints for a setting that was never set.
  static const _unsetValue = "null";

  final String _root;
  // ignore: prefer-correct-callback-field-name, just a CLI tool.
  final DateTime Function() _now;
  final _stopwatch = Stopwatch();

  /// The signal that interrupted the run while the settings were pinned.
  ProcessSignal? _interrupt;

  /// `adb` commands that failed to put a pinned setting back.
  List<String> _unrestored = const [];

  /// The child process [_runCommand] waits for, an interrupt is forwarded to.
  Process? _activeProcess;

  Future<void> run() async {
    _stopwatch.start();
    _logStep("Starting benchmark workflow!");

    try {
      final deviceId = await _findDevice();
      await _cleanProject();
      await _buildApk();
      await _installApk(deviceId);
      final timestamp = _now().toUtc().millisecondsSinceEpoch;
      final version = _handleMetadata(timestamp);
      await _withPinnedSettings(deviceId, () => _runBenchmark(version));
      await _generateReport(version, timestamp);
    } on Exception catch (error) {
      _logError("Benchmark failed: $error");

      rethrow;
    } finally {
      _stopwatch.stop();
      _logInfo("Total benchmark time: ${_stopwatch.elapsed}");
      _reportUnrestored();
    }
  }

  Future<String> _findDevice() async {
    _logStep("Finding connected ${config.targetPlatform} device...");
    if (dryRun) return "dry-run-device";

    final args = [config.flutterExecutable, "devices", "--machine"];
    final result = await Process.run(
      config.flutterWrapperExecutable ?? config.flutterExecutable,
      config.flutterWrapperExecutable == null ? args.sublist(1) : args,
      workingDirectory: _exampleDirectory,
    );
    if (result.exitCode != 0) throw Exception("No devices: ${result.stderr}");

    final decoded = jsonDecode(result.stdout.toString());
    if (decoded is! List) throw Exception("Failed to parse output from device");

    for (final entry in decoded.cast<Map<String, dynamic>>()) {
      final platform = entry["targetPlatform"]?.toString();
      final isEmulator = entry["emulator"] == true;
      if (platform != config.targetPlatform) continue;
      if (isEmulator && config.requirePhysicalDevice) continue;

      final deviceId = entry["id"]?.toString();
      if (deviceId == null || deviceId.isEmpty) continue;
      _logInfo("Found device: $deviceId");

      return deviceId;
    }

    throw Exception(
      config.requirePhysicalDevice
          ? "No physical ${config.targetPlatform} device found"
          : "No ${config.targetPlatform} device found",
    );
  }

  Future<void> _cleanProject() async {
    _logStep("Cleaning project...");
    if (!dryRun) await _runFlutterCommand(config.cleanArguments);
  }

  Future<void> _buildApk() async {
    _logStep("Upgrading dependencies...");
    if (!dryRun) await _runFlutterCommand(["pub", "upgrade"]);
    _logStep("Building APK with Flutter...");
    if (!dryRun) await _runFlutterCommand(config.buildArguments);
  }

  Future<void> _installApk(String deviceId) async {
    _logStep("Installing APK to device $deviceId...");
    if (dryRun) return;
    final apkPath = config.apkPath(_root);
    if (!File(apkPath).existsSync()) throw Exception("No APK file at $apkPath");

    final args = [
      ...config.installArgumentsPrefix,
      "-d",
      deviceId,
      "--use-application-binary=$apkPath",
    ];

    await _runFlutterCommand(args);
  }

  String _handleMetadata(int timestamp) {
    _logStep("Processing output metadata...");
    if (dryRun) return "dry-run";

    final metadataFile = File(config.metadataPath(_root));
    if (!metadataFile.existsSync()) {
      throw Exception("Missing metadata: ${metadataFile.path}");
    }

    final jsonString = metadataFile.readAsStringSync();
    final json = jsonDecode(jsonString);
    if (json is! Map<String, dynamic>) {
      throw Exception("Metadata JSON must be an object");
    }

    final elements = json["elements"];
    if (elements is! List || elements.isEmpty) {
      throw Exception("Metadata JSON is missing elements");
    }

    // ignore: avoid_dynamic_calls, it's a CLI tool.
    final version = elements.first["versionName"]?.toString();
    if (version == null || version.isEmpty) {
      throw Exception("Failed to extract version from metadata JSON");
    }
    _logInfo("Extracted version: $version");

    final prettyJson = const JsonEncoder.withIndent("  ").convert({
      ...json,
      // Not a part of the Gradle build, but they drive the measured flow too.
      "flashlightVersion": _toolVersion(config.flashlightExecutable, "-v"),
      // `null` when the device keeps its own font scale.
      "fontScale": config.fontScale,
      "maestroVersion": _toolVersion(_maestroExecutable, "--version"),
    });
    metadataFile.writeAsStringSync(prettyJson);
    _logInfo("JSON formatted successfully!");

    final benchmarksDir = Directory(config.benchmarksPath(_root));
    if (!benchmarksDir.existsSync()) benchmarksDir.createSync(recursive: true);

    final metadataCopy = File(
      p.join(
        benchmarksDir.path,
        "${config.metadataPrefix}_${version}_$timestamp.json",
      ),
    )..writeAsStringSync(prettyJson);

    _logInfo("Metadata copied to: ${metadataCopy.path}");

    return version;
  }

  Future<void> _runBenchmark(String version) async {
    _logStep("Running Flashlight benchmark...");
    if (dryRun) return;

    final benchmarksDir = Directory(config.benchmarksPath(_root));
    final args = [
      "test",
      "--bundleId",
      config.bundleId,
      "--testCommand",
      config.testCommand,
      ..._maybeBeforeEachArgs,
      "--resultsTitle",
      version,
      ...config.additionalFlashlightArguments,
    ];

    await _runCommand(
      args,
      executable: config.flashlightExecutable,
      workingDirectory: benchmarksDir.path,
    );
  }

  /// Device settings pinned while Flashlight runs, so the results don't depend
  /// on how the device is set up (e.g. a larger font makes a list taller).
  List<_DeviceSetting> get _pinnedSettings => [
    if (config.fontScale case final fontScale?)
      (key: "font_scale", namespace: "system", value: fontScale),
    // Bold text (Android 12+) makes the text wider.
    (key: "font_weight_adjustment", namespace: "secure", value: "0"),
    // A zero transition scale reaches Flutter as `disableAnimations`.
    (key: "animator_duration_scale", namespace: "global", value: "1.0"),
    (key: "transition_animation_scale", namespace: "global", value: "1.0"),
    (key: "window_animation_scale", namespace: "global", value: "1.0"),
    // The battery saver throttles the CPU and GPU.
    (key: "low_power", namespace: "global", value: "0"),
    // Keeps the screen on (while charging over AC, USB or wirelessly) and in
    // portrait during the iterations.
    (key: "stay_on_while_plugged_in", namespace: "global", value: "7"),
    (key: "accelerometer_rotation", namespace: "system", value: "0"),
    (key: "user_rotation", namespace: "system", value: "0"),
  ];

  /// Runs the [benchmark] with the [_pinnedSettings] on the device, and puts
  /// the previous values back afterwards, also when the [benchmark] fails or
  /// the run is interrupted.
  Future<void> _withPinnedSettings(
    String deviceId,
    Future<void> Function() benchmark,
  ) async {
    _logStep("Pinning device settings on $deviceId...");
    // Ctrl+C would end the VM without the `finally` below. The signal goes on
    // to the running child process (Flashlight, adb), a `kill` of this process
    // alone wouldn't reach it, so the run gets to the `finally` once it stops.
    final signals = [
      ProcessSignal.sigint,
      if (!Platform.isWindows) ProcessSignal.sigterm,
    ];
    final subscriptions = [
      for (final signal in signals) signal.watch().listen(_onInterrupt),
    ];

    final previous = <_DeviceSetting>[];
    try {
      for (final setting in _pinnedSettings) {
        if (_interrupt != null) break;
        final pinned = await _pinSetting(deviceId, setting);
        if (pinned != null) previous.add(pinned);
      }
      if (_interrupt == null) await benchmark();
    } finally {
      _unrestored = await _restoreSettings(deviceId, previous);
      await Future.wait(subscriptions.map((sub) => sub.cancel()));
    }
    // After the restore, so an interrupt during it fails the run as well.
    if (_interrupt case final interrupt?) {
      throw Exception("Interrupted: $interrupt");
    }
  }

  void _onInterrupt(ProcessSignal signal) {
    _interrupt = signal;
    _activeProcess?.kill(signal);
  }

  /// Pins the [setting] and returns its previous value to put back, `null`
  /// when the device kept its value. A setting the device can't read or
  /// rejects is skipped with a warning, so it doesn't stop the benchmark on
  /// devices that restrict some settings.
  Future<_DeviceSetting?> _pinSetting(
    String deviceId,
    _DeviceSetting setting,
  ) async {
    final (:key, :namespace, :value) = setting;
    final current = await _readSetting(deviceId, setting);
    if (current == null) return null;

    final previous = (key: key, namespace: namespace, value: current);
    try {
      await _runAdbCommand(deviceId, [
        "shell",
        "settings",
        "put",
        namespace,
        key,
        value,
      ]);
      _logInfo("$namespace/$key: $current -> $value");

      return previous;
    } on Exception catch (error) {
      _logWarning("Not pinned $namespace/$key: $error");

      // A write the device rejected changed nothing, but one that landed
      // before the failure (e.g. the connection dropped) has to be put back.
      return await _readSetting(deviceId, setting) == current ? null : previous;
    }
  }

  /// Returns the current value of the [setting], `"null"` (as `settings get`
  /// prints it) when it was never set, `null` with a warning when the device
  /// can't read it.
  Future<String?> _readSetting(String deviceId, _DeviceSetting setting) async {
    if (dryRun) return _unsetValue;

    final (:key, :namespace, value: _) = setting;
    try {
      final result = await Process.run(config.adbExecutable, [
        "-s",
        deviceId,
        "shell",
        "settings",
        "get",
        namespace,
        key,
      ]);
      if (result.exitCode == 0) {
        final value = result.stdout.toString().trim();

        return value.isEmpty ? _unsetValue : value;
      }

      _logWarning(
        "Can't read $namespace/$key (exit ${result.exitCode}): "
        "${result.stderr.toString().trim()}",
      );
    } on ProcessException catch (error) {
      _logWarning("Can't read $namespace/$key: $error");
    }

    return null;
  }

  /// Puts the [previous] values back, the ones that were never set are
  /// deleted again, and returns the commands that failed. A failure doesn't
  /// hide the error of the benchmark itself, [_reportUnrestored] lists them at
  /// the end of the run.
  Future<List<String>> _restoreSettings(
    String deviceId,
    List<_DeviceSetting> previous,
  ) async {
    if (previous.isEmpty) return const [];

    _logStep("Restoring device settings on $deviceId...");
    final failed = <String>[];
    for (final (:key, :namespace, :value) in previous.reversed) {
      final command = value == _unsetValue
          ? ["delete", namespace, key]
          : ["put", namespace, key, value];
      final args = ["shell", "settings", ...command];
      try {
        await _runAdbCommand(deviceId, args);
      } on Exception catch (error) {
        _logError("Failed to restore $namespace/$key: $error");
        failed.add(
          _formatCommand(config.adbExecutable, ["-s", deviceId, ...args]),
        );
      }
    }

    return failed;
  }

  /// Lists the commands that put the settings back, when restoring them
  /// failed, and fails the run so it's not taken for a clean one.
  void _reportUnrestored() {
    if (_unrestored.isEmpty) return;

    _logError(
      "Device settings were not restored, run:\n${_unrestored.join("\n")}",
    );
    if (exitCode == 0) exitCode = 1;
  }

  Future<void> _runAdbCommand(String deviceId, List<String> args) =>
      _runCommand(
        ["-s", deviceId, ...args],
        executable: config.adbExecutable,
        workingDirectory: _exampleDirectory,
      );

  Future<void> _generateReport(String version, int timestamp) async {
    _logStep("Generating Flashlight report...");
    if (dryRun) return;

    final benchmarksDir = Directory(config.benchmarksPath(_root));
    final jsonFiles = benchmarksDir
        .listSync()
        .whereType<File>()
        .where(
          (file) =>
              file.path.endsWith(".json") &&
              file.uri.pathSegments.last.startsWith(version),
        )
        .toList();

    if (jsonFiles.isEmpty) {
      throw Exception(
        "No JSON file found starting with '$version' in ${benchmarksDir.path}",
      );
    }

    final originalFile = jsonFiles.first;
    final renamed = p.join(
      benchmarksDir.path,
      "${config.resultPrefix}_${version}_$timestamp.json",
    );
    originalFile.renameSync(renamed);
    _logInfo("Renamed ${originalFile.path} to $renamed");

    final shell = Platform.isWindows ? "cmd" : "sh";
    final shellArg = Platform.isWindows ? "/c" : "-c";
    final command =
        "${config.flashlightExecutable} report ${config.reportPattern}";

    await _runCommand(
      [shellArg, command],
      executable: shell,
      workingDirectory: benchmarksDir.path,
    );

    _logInfo("Report generated in ${benchmarksDir.path}");
    _logSuccess("Benchmark completed successfully!");
  }

  List<String> get _maybeBeforeEachArgs {
    final cmd = config.beforeEachCommand;
    if (cmd == null || cmd.isEmpty) return const [];

    return ["--beforeEachCommand", cmd];
  }

  /// The Maestro executable the test command runs (e.g. `maestro` in
  /// `maestro test test.yaml`), else [BenchmarkConfig.maestroExecutable].
  String get _maestroExecutable {
    final executable = config.testCommand.trim().split(" ").first;

    return p.basenameWithoutExtension(executable) == "maestro"
        ? executable
        : config.maestroExecutable;
  }

  Future<void> _runFlutterCommand(List<String> args) async {
    await _runCommand(
      config.flutterWrapperExecutable == null
          ? args
          : [config.flutterExecutable, ...args],
      executable: config.flutterWrapperExecutable ?? config.flutterExecutable,
      workingDirectory: _exampleDirectory,
    );
  }

  Future<void> _runCommand(
    List<String> arguments, {
    required String executable,
    required String workingDirectory,
  }) async {
    final commandLine = _formatCommand(executable, arguments);
    _logInfo("Running: $commandLine (cwd: $workingDirectory)");
    if (verbose) {
      _logInfo("Verbose: enabled");
    }
    if (dryRun) return;

    final process = await Process.start(
      executable,
      arguments,
      workingDirectory: workingDirectory,
      mode: ProcessStartMode.inheritStdio,
    );

    _activeProcess = process;
    final exitCode = await process.exitCode;
    _activeProcess = null;
    if (exitCode != 0) {
      throw Exception(
        "$executable ${arguments.join(' ')} exited with: $exitCode",
      );
    }
  }

  static void _logError(String message) => stderr.writeln("\n❌ $message");

  static void _logInfo(String message) => stdout.writeln("ℹ️ $message");

  static void _logStep(String message) => stdout.writeln("\n🔄 $message");

  static void _logSuccess(String message) => stdout.writeln("\n✅ $message");

  static void _logWarning(String message) => stdout.writeln("⚠️ $message");

  static String _formatCommand(String executable, List<String> arguments) {
    if (arguments.isEmpty) return executable;

    final formattedArgs = arguments.map(_quoteArg).join(" ");

    return "$executable $formattedArgs";
  }

  /// The first line the [executable] prints for its [versionFlag], `null`
  /// when it fails.
  static String? _toolVersion(String executable, String versionFlag) {
    try {
      final result = Process.runSync(
        executable,
        [versionFlag],
        // Finds `.bat`/`.cmd` scripts (e.g. Maestro) on Windows.
        runInShell: Platform.isWindows,
      );
      final output = result.stdout.toString().trim();
      if (result.exitCode != 0 || output.isEmpty) return null;

      return LineSplitter.split(output).first;
    } on ProcessException {
      return null;
    }
  }

  static String _quoteArg(String arg) {
    if (arg.isEmpty) return '""';
    final needsQuotes =
        arg.contains(" ") || arg.contains('"') || arg.contains("'");
    if (!needsQuotes) return arg;

    return '"${arg.replaceAll('"', r'\"')}"';
  }

  String get _exampleDirectory =>
      p.normalize(p.join(_root, config.examplePath));

  static String _resolveRoot(String start, String examplePath) {
    if (p.isAbsolute(examplePath)) return "";

    Directory dir = Directory(start);
    while (true) {
      final candidate = Directory(p.join(dir.path, examplePath));
      if (candidate.existsSync()) return p.normalize(dir.path);

      final parent = dir.parent;
      if (parent.path == dir.path) {
        throw StateError(
          "Unable to locate example path '$examplePath' from '$start'",
        );
      }
      dir = parent;
    }
  }
}
