import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'models/dua.dart';
import 'screens/splash_screen.dart';
import 'state/app_state.dart';
import 'theme/sakinah_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const SakinahApp());
}

class SakinahApp extends StatefulWidget {
  const SakinahApp({super.key});

  @override
  State<SakinahApp> createState() => _SakinahAppState();
}

class _SakinahAppState extends State<SakinahApp> {
  final AppState _appState = AppState();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _appState,
      builder: (context, _) {
        final lang = _appState.language;
        return MaterialApp(
          title: 'Sakinah',
          debugShowCheckedModeBanner: false,
          themeMode: _appState.themeMode,
          theme: buildSakinahTheme(Brightness.light),
          darkTheme: buildSakinahTheme(Brightness.dark),
          locale: lang.locale,
          supportedLocales: const [
            Locale('en'),
            Locale('ur'),
            Locale('hi'),
            Locale('ar'),
          ],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (context, child) {
            return Directionality(
              textDirection:
                  lang.isRtl ? TextDirection.rtl : TextDirection.ltr,
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: SplashScreen(appState: _appState),
        );
      },
    );
  }
}
