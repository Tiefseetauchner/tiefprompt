import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:crypto/crypto.dart';
import 'package:tiefprompt_session_protocol/tiefprompt_session_protocol.dart';
import 'package:tiefprompt/providers/session_notifier_provider.dart';

import 'dart:convert';

import 'package:tiefprompt/providers/talker_provider.dart';

part 'prompter_session_provider.g.dart';
part 'prompter_session_provider.freezed.dart';

@freezed
abstract class PrompterState with _$PrompterState {
  const factory PrompterState({TiefPromptSessionUrl? sessionUrl}) =
      _PrompterState;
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

    final sessionUrl = TiefPromptSessionUrl(sessionId, ip ?? "127.0.0.1");

    state = state.copyWith(sessionUrl: sessionUrl);

    await ref
        .read(sessionContainerProvider.notifier)
        .startNetworkSession(sessionUrl);

    return sessionId;
  }

  Future<void> closeSession() async {
    state = state.copyWith(sessionUrl: null);
    await ref.read(sessionContainerProvider.notifier).closeSession();
  }
}
