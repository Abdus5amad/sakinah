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
  late final ThemeData _lightTheme = buildSakinahTheme(Brightness.light);
  late final ThemeData _darkTheme = buildSakinahTheme(Brightness.dark);

  late AppLanguage _lastLang = _appState.language;
  late ThemeMode _lastThemeMode = _appState.themeMode;

  @override
  void initState() {
    super.initState();
    _appState.addListener(_onAppStateChanged);
  }

  void _onAppStateChanged() {
    // Only rebuild MaterialApp when language or themeMode actually changes.
    // Tasbeeh taps, bookmarks, and font sliders stay local and silky smooth.
    if (_appState.language != _lastLang ||
        _appState.themeMode != _lastThemeMode) {
      setState(() {
        _lastLang = _appState.language;
        _lastThemeMode = _appState.themeMode;
      });
    }
  }

  @override
  void dispose() {
    _appState.removeListener(_onAppStateChanged);
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sakinah',
      debugShowCheckedModeBanner: false,
      themeMode: _lastThemeMode,
      theme: _lightTheme,
      darkTheme: _darkTheme,
      locale: _lastLang.locale,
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
              _lastLang.isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: SplashScreen(appState: _appState),
    );
  }
}
