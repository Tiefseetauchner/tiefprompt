import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tiefprompt/ui/widgets/prompter_session_connection_display.dart';
import 'package:tiefprompt/ui/widgets/safe_scaffold.dart';

class PrompterSessionsScreenDisplayOnly extends ConsumerWidget {
  const PrompterSessionsScreenDisplayOnly({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeScaffold(
      appBar: AppBar(
        title: Text(
          context.tr("PrompterSessionsScreenDisplayOnly.Title"),
          textAlign: TextAlign.center,
        ),
      ),
      body: Center(
        child: Column(
          spacing: 16,
          children: [
            Text(
              context.tr("PrompterSessionsScreenDisplayOnly.Guide"),
              textAlign: TextAlign.center,
            ),
            Divider(),
            PrompterSessionConnectionDisplay(),
          ],
        ),
      ),
    );
  }
}
