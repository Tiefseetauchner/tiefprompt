import 'dart:convert';
import 'dart:io';

import 'package:tiefprompt_session_protocol/tiefprompt_session_protocol.dart';

void printUsage() {
  stdout.writeln(
    'Usage: dart run tiefprompt_ws_cli --connection-string tiefprompt://{ip}:{port}/{token}',
  );
}

void main(List<String> arguments) async {
  final connectionStringIndex = arguments.indexOf('--connection-string');
  if (connectionStringIndex == -1 ||
      connectionStringIndex + 1 >= arguments.length) {
    printUsage();
    exitCode = 64;
    return;
  }

  final connectionString = arguments[connectionStringIndex + 1];
  final sessionUrl = TiefPromptSessionUrl.tryParse(connectionString);

  if (sessionUrl == null) {
    stderr.writeln('Invalid connection string: $connectionString');
    printUsage();
    exitCode = 64;
    return;
  }

  final websocketUri = Uri(
    scheme: 'ws',
    host: sessionUrl.userIp,
    port: sessionUrl.port,
  );

  try {
    final socket = await WebSocket.connect(websocketUri.toString());
    socket.add(
      JsonEncoder.withIndent('  ').convert({'token': sessionUrl.sessionId}),
    );

    socket.listen(
      (message) => stdout.writeln(message),
      onError: (Object error) => stderr.writeln('WebSocket error: $error'),
      onDone: () {
        exitCode = socket.closeCode ?? 0;
      },
    );
  } catch (error) {
    stderr.writeln('Could not connect to $websocketUri: $error');
    exitCode = 1;
  }
}
