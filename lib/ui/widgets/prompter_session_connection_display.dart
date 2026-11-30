import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:tiefprompt/core/tiefprompt_session_url.dart';
import 'package:tiefprompt/providers/prompter_session_provider.dart';

class PrompterSessionConnectionDisplay extends ConsumerWidget {
  const PrompterSessionConnectionDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (:sessionUrl) = ref.watch(
      prompterSessionProvider.select((s) => (sessionUrl: s.sessionUrl)),
    );

    if (sessionUrl != null) {
      final sessionConnectionUrl = sessionUrl;
      return Column(
        spacing: 16,
        children: [
          Text(
            context.tr(
              "PrompterSessionsConnectionDisplay.CurrentSession",
              args: [
                sessionConnectionUrl.sessionId,
                sessionConnectionUrl.userIp,
              ],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(
            width: min(MediaQuery.of(context).size.width, 256),
            child: PrettyQrView.data(
              data: sessionConnectionUrl.toString(),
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
                context.tr("PrompterSessionsConnectionDisplay.SessionUrl"),
              ),
            ),
            controller: TextEditingController(
              text: sessionConnectionUrl.toString(),
            ),
            onChanged: (value) {},
          ),
        ],
      );
    } else if (sessionUrl == null) {
      return Text(
        context.tr("PrompterSessionsConnectionDisplay.NoSession"),
        textAlign: TextAlign.center,
      );
    } else {
      return Text(
        context.tr("PrompterSessionsConnectionDisplay.NoUserIp"),
        textAlign: TextAlign.center,
      );
    }
  }
}
