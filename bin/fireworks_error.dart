import 'dart:io';
import 'dart:typed_data';

import 'package:fireworks_error/fireworks_dummy.dart';

void main(List<String> arguments) async {
  print('Starting!');
  await testFireworks();
  print("Done!");
}

Future testFireworks() async {
  final file = File("natulangData.wav");

  final expectedText =
      "Ich verlese das und du folgst die Schritte. Ich verlese das, ich lese das vor und du folgst die Schritte.";

  final data = await file.readAsBytes();

  final chunks = chunk(data, 4096);

  for (int i = 0; i < 1000; i++) {
    final dummy = FireworksDummy();

    await dummy.connect();

    for (final chunk in chunks) {
      await dummy.sendAudio(chunk);
    }
    for (int i = 0; i < 50 && dummy.lastText != expectedText; i++) {
      await Future.delayed(Duration(milliseconds: 100));
    }
    await dummy.disconnect();

    print("Received text: ${dummy.lastText}");
  }
}

List<Uint8List> chunk(List<int> list, int size) {
  final chunks = <Uint8List>[];
  for (var i = 0; i < list.length; i += size) {
    final end = (i + size < list.length) ? i + size : list.length;
    chunks.add(Uint8List.fromList(list.sublist(i, end)));
  }
  return chunks;
}
