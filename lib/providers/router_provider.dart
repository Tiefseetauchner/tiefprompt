import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tiefprompt/core/disabled_feature_screen_state.dart';
import 'package:tiefprompt/providers/feature_provider.dart';
import 'package:tiefprompt/providers/theme_provider.dart';
import 'package:tiefprompt/ui/screens/help_request_screen.dart';
import 'package:tiefprompt/ui/screens/home_screen.dart';
import 'package:tiefprompt/ui/screens/open_file_screen.dart';
import 'package:tiefprompt/ui/screens/prompter_screen.dart';
import 'package:tiefprompt/ui/screens/log_viewer_screen.dart';
import 'package:tiefprompt/ui/screens/prompter_sessions_screen.dart';
import 'package:tiefprompt/ui/screens/prompter_sessions_screen_display_only.dart';
import 'package:tiefprompt/ui/screens/settings/display_settings_screen.dart';
import 'package:tiefprompt/ui/screens/settings/font_settings_screen.dart';
import 'package:tiefprompt/ui/screens/settings/keybindings_settings_screen.dart';
import 'package:tiefprompt/ui/screens/settings/scroll_settings_screen.dart';
import 'package:tiefprompt/ui/screens/settings/settings_restore_screen.dart';
import 'package:tiefprompt/ui/screens/settings/settings_screen.dart';
import 'package:tiefprompt/ui/screens/settings/text_settings_screen.dart';
import 'package:tiefprompt/ui/widgets/prompter_theme_scope.dart';

part 'router_provider.g.dart';

@Riverpod(keepAlive: true, dependencies: [Themes])
class TiefPromptRouter extends _$TiefPromptRouter {
  @override
  GoRouter build() {
    return GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
        GoRoute(
          path: '/teleprompter',
          builder: (context, state) =>
              const PrompterThemeScope(child: PrompterScreen()),
          routes: [
            GoRoute(
              path: 'sessions',
              builder: (context, state) =>
                  const PrompterSessionsScreenDisplayOnly(),
            ),
          ],
        ),
        GoRoute(
          path: '/open_file',
          builder: (context, state) => const OpenFileScreen(),
        ),
        GoRoute(
          path: '/disabledfeature',
          builder: (context, state) => ref
              .read(featuresProvider.notifier)
              .getPurchaseScreen(
                state.extra as DisabledFeatureScreenRouterExtra?,
              ),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
          routes: [
            GoRoute(
              path: 'display',
              builder: (context, state) => const DisplaySettingsScreen(),
            ),
            GoRoute(
              path: 'scroll',
              builder: (context, state) => const ScrollSettingsScreen(),
            ),
            GoRoute(
              path: 'text',
              builder: (context, state) => const TextSettingsScreen(),
              routes: [
                GoRoute(
                  path: 'fonts',
                  builder: (context, state) => const FontSettingsScreen(),
                ),
              ],
            ),
            GoRoute(
              path: 'keybindings',
              builder: (context, state) => const KeybindingsSettingsScreen(),
            ),
            GoRoute(
              path: 'settingsrestore',
              builder: (context, state) => const SettingsRestoreScreen(),
            ),
            GoRoute(
              path: 'logs',
              builder: (context, state) => const LogViewerScreen(),
            ),
          ],
        ),
        GoRoute(
          path: '/sessions',
          builder: (context, state) => const PrompterSessionsScreen(),
        ),
        GoRoute(
          path: '/helprequest',
          builder: (context, state) => const HelpRequestScreen(),
        ),
      ],
    );
  }
}
