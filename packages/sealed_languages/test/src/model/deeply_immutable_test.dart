@TestOn("vm")
library;

import "dart:isolate";

import "package:sealed_languages/sealed_languages.dart";
import "package:test/test.dart";

void main() => group("deeply immutable classes", () {
  final name = "Name ${DateTime.now().year}";

  for (final value in <Named<String>>[
    LanguageFamily(name: name),
    WritingSystem(name: name),
    ScriptCustom(name: name, code: "Abcd", codeNumeric: "999", date: "2027"),
  ]) {
    test("${value.runtimeType} is sent to a port without copying", () async {
      final port = ReceivePort()..sendPort.send(value);

      expect(await port.first, same(value));
    });
  }
});
