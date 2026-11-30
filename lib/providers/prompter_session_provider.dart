import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:crypto/crypto.dart';

import 'dart:convert';

import 'package:tiefprompt/providers/talker_provider.dart';

part 'prompter_session_provider.g.dart';
part 'prompter_session_provider.freezed.dart';

@freezed
abstract class PrompterState with _$PrompterState {
  const factory PrompterState({
    @Default(false) bool playing,
    @Default(1.0) double speed,
    @Default(0) double positionRatio,
    String? sessionId,
    String? userIp,
  }) = _PrompterState;
}

@Riverpod(keepAlive: true)
class PrompterSession extends _$PrompterSession {
  @override
  PrompterState build() {
    return PrompterState();
  }

  Future<String> startSession() async {
    final ip = await NetworkInfo().getWifiIP();

    final sessionId = base64Url.encode(
      sha512.convert([
        DateTime.now().millisecondsSinceEpoch,
        ip?.hashCode ?? 0,
        Random().nextInt(1 << 32),
      ]).bytes,
    );

    ref
        .read(talkerProvider)
        .info("Session started with ID: $sessionId and IP: $ip");

    state = state.copyWith(sessionId: sessionId, userIp: ip);

    return sessionId;
  }

  void setSpeed(double speed) {
    state = state.copyWith(speed: speed);
  }

  void setPositionRatio(double positionRatio) {
    state = state.copyWith(positionRatio: positionRatio);
  }

  void setPlaying(bool playing) {
    state = state.copyWith(playing: playing);
  }

  void closeSession() {
    state = state.copyWith(sessionId: null, userIp: null);
  }
}
