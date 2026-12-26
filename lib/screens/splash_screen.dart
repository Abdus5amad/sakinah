import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import '../widgets/sakina_logo.dart';
import 'main_shell.dart';

class SplashScreen extends StatefulWidget {
  final AppState appState;

  const SplashScreen({super.key, required this.appState});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeIn;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
    _prepareAndNavigate();
  }

  Future<void> _prepareAndNavigate() async {
    await Future.wait([
      widget.appState.load().timeout(
            const Duration(seconds: 2),
            onTimeout: () {},
          ),
      Future<void>.delayed(const Duration(milliseconds: 850)),
    ]);
    if (!mounted || _navigated) return;
    _navigated = true;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 280),
        pageBuilder: (_, __, ___) => MainShell(appState: widget.appState),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? SakinahColors.darkCanvas : SakinahColors.lightCanvas;
    final logoPrimary =
        isDark ? SakinahColors.darkGold : SakinahColors.lightPrimary;
    final logoAccent =
        isDark ? SakinahColors.darkInk : SakinahColors.lightGold;
    final wordColor =
        isDark ? SakinahColors.darkInk : SakinahColors.lightPrimary;

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarIconBrightness:
            isDark ? Brightness.light : Brightness.dark,
        systemNavigationBarContrastEnforced: false,
      ),
    );

    return Scaffold(
      backgroundColor: bg,
      body: Center(
        child: FadeTransition(
          opacity: _fadeIn,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SakinaLogoMark(
                size: 88,
                primaryColor: logoPrimary,
                accentColor: logoAccent,
              ),
              const SizedBox(height: 22),
              Text(
                'Sakinah',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: wordColor,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.4,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
