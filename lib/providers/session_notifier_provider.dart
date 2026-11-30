import 'dart:convert';
import 'dart:io';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_web_socket/shelf_web_socket.dart';
import 'package:talker/talker.dart';
import 'package:tiefprompt/providers/talker_provider.dart';
import 'package:tiefprompt_session_protocol/tiefprompt_session_protocol.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

part 'session_notifier_provider.g.dart';

@Riverpod(keepAlive: true)
class SessionContainer extends _$SessionContainer {
  @override
  SessionNotifier build() {
    return NullSessionNotifier();
  }

  Future<void> startNetworkSession(TiefPromptSessionUrl sessionUrl) async {
    final logger = ref.read(talkerProvider);
    final notifier = NetworkSessionNotifier(
      logger: logger,
      sessionUrl: sessionUrl,
    );
    await notifier.start();
    state = notifier;
  }

  Future<void> closeSession() async {
    await state.dispose();
    state = NullSessionNotifier();
  }

  Future<void> sendUpdate({
    required bool playing,
    required double speed,
    required double positionRatio,
  }) async {
    await state.sendUpdate(
      playing: playing,
      speed: speed,
      positionRatio: positionRatio,
    );
  }
}

abstract class SessionNotifier {
  final Talker? logger;

  SessionNotifier({required this.logger});

  Future<void> sendUpdate({
    required bool playing,
    required double speed,
    required double positionRatio,
  });

  Future<void> dispose() async {}
}

class NullSessionNotifier extends SessionNotifier {
  NullSessionNotifier() : super(logger: null);

  @override
  Future<void> sendUpdate({
    required bool playing,
    required double speed,
    required double positionRatio,
  }) async {
    // NOTE: This is a null implementation, so no action is taken.
  }

  @override
  Future<void> dispose() async {
    // NOTE: This is a null implementation, so no action is taken.
    await super.dispose();
  }
}

class NetworkSessionNotifier extends SessionNotifier {
  final TiefPromptSessionUrl sessionUrl;
  final Set<WebSocketChannel> _clients = {};
  HttpServer? _server;

  NetworkSessionNotifier({required super.logger, required this.sessionUrl});

  Future<void> start() async {
    final handler = webSocketHandler((WebSocketChannel webSocket, _) {
      _clients.add(webSocket);
      logger?.info("Remote client connected (${_clients.length} total)");

      webSocket.stream.listen(
        (message) {
          if (message is! String) {
            logger?.warning("Received non-text message from remote client");
            return;
          }

          Map<String, dynamic> decoded;
          try {
            decoded = jsonDecode(message) as Map<String, dynamic>;
          } catch (e) {
            logger?.warning(
              "Received malformed message from remote client: $message",
            );
            return;
          }

          final token = decoded['token'];
          if (token is! String || token.isEmpty) {
            logger?.warning("Received message without a token: $message");
            return;
          }

          if (token != sessionUrl.sessionId) {
            logger?.warning("Received message with invalid token: $message");
            return;
          }

          logger?.info("Received valid message from remote client: $message");
        },
        onDone: () {
          _clients.remove(webSocket);
          logger?.info("Remote client disconnected (${_clients.length} total)");
        },
      );
    });

    try {
      _server = await shelf_io.serve(
        handler,
        sessionUrl.userIp,
        sessionUrl.port,
      );
      logger?.info(
        "Session server listening on ${sessionUrl.userIp}:${sessionUrl.port}",
      );
    } catch (e) {
      logger?.error("Failed to start session server: $e");
    }
  }

  @override
  Future<void> sendUpdate({
    required bool playing,
    required double speed,
    required double positionRatio,
  }) async {
    final payload = jsonEncode({
      "playing": playing,
      "speed": speed,
      "positionRatio": positionRatio,
    });

    for (final client in _clients) {
      client.sink.add(payload);
    }
  }

  @override
  Future<void> dispose() async {
    for (final client in _clients) {
      await client.sink.close();
    }
    _clients.clear();
    await _server?.close(force: true);
    await super.dispose();
  }
}
