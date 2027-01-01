@TestOn("vm")
library;

import "dart:isolate";

import "package:sealed_countries/sealed_countries.dart";
import "package:test/test.dart";

void main() => group("deeply immutable classes", () {
  final minutes = DateTime.now().minute;

  for (final value in <Object>[
    Region(name: "Name $minutes"),
    UtcOffset(minutes: minutes),
  ]) {
    test("${value.runtimeType} is sent to a port without copying", () async {
      final port = ReceivePort()..sendPort.send(value);

      expect(await port.first, same(value));
    });
  }
});
