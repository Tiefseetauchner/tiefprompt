import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tiefprompt/providers/prompter_session_provider.dart';
import 'package:tiefprompt/ui/widgets/prompter_session_connection_display.dart';
import 'package:tiefprompt/ui/widgets/safe_scaffold.dart';

class PrompterSessionsScreen extends ConsumerStatefulWidget {
  const PrompterSessionsScreen({super.key});

  @override
  ConsumerState<PrompterSessionsScreen> createState() =>
      _PrompterSessionsScreenState();
}

class _PrompterSessionsScreenState
    extends ConsumerState<PrompterSessionsScreen> {
  @override
  Widget build(BuildContext context) {
    final (:isSessionActive, :userIp) = ref.watch(
      prompterSessionProvider.select(
        (s) => (isSessionActive: s.sessionId != null, userIp: s.userIp),
      ),
    );

    return SafeScaffold(
      appBar: AppBar(title: Text(context.tr("PrompterSessionsScreen.Title"))),
      body: SingleChildScrollView(
        child: Column(
          spacing: 16,
          children: [
            Text(
              context.tr("PrompterSessionsScreen.Guide"),
              textAlign: TextAlign.center,
            ),
            Center(
              child: Row(
                spacing: 16,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: isSessionActive
                        ? null
                        : () => ref
                              .read(prompterSessionProvider.notifier)
                              .startSession(),
                    child: Text(
                      context.tr("PrompterSessionsScreen.NewSession"),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: isSessionActive
                        ? () => ref
                              .read(prompterSessionProvider.notifier)
                              .closeSession()
                        : null,
                    child: Text(
                      context.tr("PrompterSessionsScreen.CloseSession"),
                    ),
                  ),
                ],
              ),
            ),
            Divider(),
            PrompterSessionConnectionDisplay(),
          ],
        ),
      ),
    );
  }
}
