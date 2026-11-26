import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:tiefprompt/providers/prompter_session_provider.dart';

class PrompterSessionConnectionDisplay extends ConsumerWidget {
  const PrompterSessionConnectionDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (:sessionId, :userIp) = ref.watch(
      prompterSessionProvider.select(
        (s) => (sessionId: s.sessionId, userIp: s.userIp),
      ),
    );

    print("Session ID: $sessionId, User IP: $userIp");

    if (sessionId != null && userIp != null) {
      var sessionConnectionUrl =
          "https://local.app.tiefprompt.com/$userIp/$sessionId";
      return Column(
        children: [
          Text(
            context.tr(
              "PrompterSessionsScreenDisplayOnly.CurrentSession",
              args: [sessionId, userIp],
            ),
          ),
          SizedBox(
            width: min(MediaQuery.of(context).size.width, 256),
            child: PrettyQrView.data(
              data: sessionConnectionUrl,
              decoration: const PrettyQrDecoration(
                image: PrettyQrDecorationImage(
                  image: AssetImage('assets/images/icon_bg_round.png'),
                ),
                quietZone: PrettyQrQuietZone.standard,
              ),
            ),
          ),
          TextField(
            readOnly: true,
            decoration: InputDecoration(
              label: Text(
                context.tr("PrompterSessionsScreenDisplayOnly.SessionUrl"),
              ),
            ),
            controller: TextEditingController(text: sessionConnectionUrl),
            onChanged: (value) {},
          ),
        ],
      );
    } else {
      return Text(context.tr("PrompterSessionsScreenDisplayOnly.NoSession"));
    }
  }
}
