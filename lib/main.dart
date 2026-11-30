import 'package:fluent_ui/fluent_ui.dart';
import 'package:tagdoc/core/constants/app_constants.dart';
import 'package:tagdoc/core/theme/tagdoc_theme.dart';
import 'package:tagdoc/features/metadata_edit/presentation/pages/metadata_edit_page.dart';
import 'package:window_manager/window_manager.dart';

import 'package:tagdoc/features/movies_renamer/presentation/pages/movies_renamer_page.dart';
import 'package:tagdoc/init_dependencies.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:tagdoc/l10n/app_localizations.dart';
import 'package:tagdoc/core/config/settings_manager.dart';

void main() async {
  // make sure the Flutter engine is ready for any async setup
  WidgetsFlutterBinding.ensureInitialized();

  await windowManager.ensureInitialized();
  await windowManager.setMinimumSize(const Size(1200, 600));

  await initDependencies();

  // Load dynamic logic for tags (Qualities, Sources)
  SettingsManager.loadSettingsFromFile('settings.json');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FluentApp(
      title: 'TagDoc',
      theme: FluentThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: TagDocColors.surface,
        accentColor: Colors
            .blue, // Fluent UI requires a SystemAccentColor for some internal defaults
        navigationPaneTheme: NavigationPaneThemeData(
          backgroundColor: TagDocColors.surfaceContainerLowest,
          iconPadding: const EdgeInsets.symmetric(horizontal: 10.0),
          selectedIconColor: WidgetStateProperty.all(TagDocColors.primary),
          selectedTextStyle: WidgetStateProperty.all(
            const TextStyle(
              color: TagDocColors.primary,
              fontWeight: FontWeight.w600,
              fontFamily: 'Manrope',
            ),
          ),
          unselectedIconColor: WidgetStateProperty.resolveWith((states) {
            if (states.isHovered) return TagDocColors.primary;
            return TagDocColors.onSurfaceVariant;
          }),
          unselectedTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.isHovered) {
              return const TextStyle(
                color: TagDocColors.primary,
                fontFamily: 'Manrope',
              );
            }
            return const TextStyle(
              color: TagDocColors.onSurfaceVariant,
              fontFamily: 'Manrope',
            );
          }),
        ),
      ),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const MyHomePage(title: 'TagDoc'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int topIndex = 0;

  @override
  Widget build(BuildContext context) {
    debugPrint('main page built');
    return LayoutBuilder(
      builder: (context, constraints) {
        // Collapse to compact mode under 1200px (instead of the default 1008px)
        final PaneDisplayMode displayMode;
        if (constraints.maxWidth >= 1400) {
          displayMode = PaneDisplayMode.expanded;
        } else {
          displayMode = PaneDisplayMode.compact;
        }

        return NavigationView(
          titleBar: ColoredBox(
            color: TagDocColors.surfaceContainerLowest,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Image.asset(
                    'assets/branding/app-logo.png',
                    width: 44,
                    height: 44,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                    semanticLabel: 'TagDoc logo',
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.title,
                    style: const TextStyle(
                      color: TagDocColors.onSurface,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Manrope',
                    ),
                  ),
                ],
              ),
            ),
          ),
          pane: NavigationPane(
            selected: topIndex,
            onChanged: (index) => setState(() => topIndex = index),
            displayMode: displayMode,
            // Hide toggle button if expanded, show default toggle button otherwise
            toggleButton: displayMode == PaneDisplayMode.expanded
                ? null
                : const PaneToggleButton(),
            items: [
              PaneItem(
                icon: const Icon(FluentIcons.home),
                title: const Text(AppConstants.renamerPageTitle),
                body: MoviesRenamerPage(),
              ),
              PaneItem(
                icon: const Icon(FluentIcons.edit),
                title: const Text(AppConstants.metadataPageTitle),
                body: MetadataEditPage(),
              ),
            ],
            footerItems: [
              PaneItem(
                icon: const Icon(FluentIcons.settings),
                title: const Text(AppConstants.settingsPageTitle),
                body: const Center(child: Text('Settings Page')),
              ),
            ],
          ),
        );
      },
    );
  }
}
