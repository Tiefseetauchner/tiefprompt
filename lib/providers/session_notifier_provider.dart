import 'dart:io';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:talker/talker.dart';
import 'package:tiefprompt/core/tiefprompt_session_url.dart';
import 'package:tiefprompt/providers/talker_provider.dart';

part 'session_notifier_provider.g.dart';

@Riverpod(keepAlive: true)
class SessionContainer extends _$SessionContainer {
  @override
  SessionNotifier build() {
    return NullSessionNotifier();
  }

  Future<void> connectToNetworkSession(TiefPromptSessionUrl sessionUrl) async {
    final logger = ref.read(talkerProvider);
    state = NetworkSessionNotifier(logger: logger, sessionUrl: sessionUrl);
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
    super.dispose();
  }
}

class NetworkSessionNotifier extends SessionNotifier {
  final TiefPromptSessionUrl sessionUrl;
  late final WebSocket socket;

  NetworkSessionNotifier({required super.logger, required this.sessionUrl}) {
    _connectToWebSocket();
  }

  Future<void> _connectToWebSocket() async {
    try {
      socket = await WebSocket.connect(sessionUrl.toString());
    } catch (e) {
      logger?.error("Failed to connect to WebSocket: $e");
    }
  }

  @override
  Future<void> sendUpdate({
    required bool playing,
    required double speed,
    required double positionRatio,
  }) async {
    // TODO: Implement the logic to send updates to the network session using the sessionUrl.
  }

  @override
  Future<void> dispose() async {
    socket.close();
    super.dispose();
  }
}
