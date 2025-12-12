import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:web_socket_channel/io.dart';
import "package:web_socket_channel/web_socket_channel.dart";

class FireworksDummy {
  final String baseUrl =
      "wss://audio-streaming.api.fireworks.ai/v1/audio/transcriptions/streaming";

  final String apiKey = //ENTER_YOUR_API_KEY_HERE;

  late WebSocketChannel _channel;

  String lastText = "";

  Future<void> connect() async {
    final params = {...connectionQueryParameters(language: "de")};

    final uri = Uri.parse(baseUrl).replace(queryParameters: params);

    try {
      await _doConnect(uri);
    } on SocketException catch (e) {
      throw Exception("Failed to open WebSocket: ${e.message}");
    }
  }

  Future<void> disconnect() async {
    await _channel.sink.close();
  }

  Future<void> _doConnect(Uri uri) async {
    final socket = await WebSocket.connect(
      uri.toString(),
      headers: connectionHeaders(),
    );
    _channel = IOWebSocketChannel(socket);

    _channel.stream.listen(_onData, onError: _onError, cancelOnError: true);
  }

  Future<void> sendAudio(Uint8List audioChunk) async {
    _channel.sink.add(audioChunk);
    await Future.delayed(Duration(milliseconds: 50));
  }

  Map<String, String> connectionHeaders() {
    return {'Authorization': "Bearer $apiKey"};
  }

  Map<String, String> connectionQueryParameters({String? language}) {
    return {
      if (language != null) "language": language,
      "prompt":
          "Expect the following words: [ vor, und, lese, Schritten, es, du, folgst, den, Ich]",
      "temperature": 0.toString(),
    };
  }

  void _onData(event) {
    final map = jsonDecode(event);

    final text = map["text"];
    lastText = text;
  }

  void _onError(e) {
    throw Exception("Error from fireworks: $e");
  }

}
