# fireworks_error

Minimal reproducible example demonstrating an error in the Fireworks.ai
audio streaming transcription (STT) WebSocket API using Dart.

This repo contains a small CLI that:
- Connects to the Fireworks.ai streaming STT endpoint over WebSocket
- Streams an example WAV file in chunks
- Optionally sends trace events
- Prints the transcribed text


## Contents
- `bin/fireworks_error.dart` — CLI entrypoint that runs the streaming demo loop
- `lib/fireworks_dummy.dart` — minimal client wrapper around the WebSocket API
- `natulangData.wav` — sample audio used for the demo
- `test/fireworks_error_test.dart` — basic smoke test


## Prerequisites
- Dart SDK 3.10.0 or newer (see `pubspec.yaml`)
- A Fireworks.ai API key with access to audio transcription


## Setup
1) Install dependencies
```
dart pub get
```

2) Set your API key

Edit `lib/fireworks_dummy.dart` and replace the placeholder value in the `apiKey` field:
```
final String apiKey = ENTER_YOUR_API_KEY_HERE;
```

## Run
From the repository root:
```
./runme.sh
```

You should see output similar to:
```
Starting!
Received text: <transcribed text>
Done!
```

Alternative (since an executable is declared in `pubspec.yaml`):
```
dart run error
```
