import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import '../widgets/geometric_motif.dart';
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
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: SakinahColors.lightPrimary,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
    _prepareAndNavigate();
  }

  Future<void> _prepareAndNavigate() async {
    await Future.wait([
      widget.appState.load(),
      Future<void>.delayed(const Duration(milliseconds: 1100)),
    ]);
    if (!mounted || _navigated) return;
    _navigated = true;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 360),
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
    return Scaffold(
      backgroundColor: SakinahColors.lightPrimary,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: -90,
            right: -70,
            child: RepaintBoundary(
              child: GeometricMotif(
                size: 250,
                color: SakinahColors.darkGold.withValues(alpha: 0.08),
                strokeWidth: 1.2,
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            left: -80,
            child: RepaintBoundary(
              child: GeometricMotif(
                size: 270,
                color: SakinahColors.darkGold.withValues(alpha: 0.06),
                strokeWidth: 1.2,
              ),
            ),
          ),
          FadeTransition(
            opacity: _fadeIn,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GeometricMotif(
                    size: 82,
                    color: SakinahColors.darkGold,
                    strokeWidth: 1.4,
                  ),
                  SizedBox(height: 24),
                  Text(
                    'سَكِينَة',
                    style: TextStyle(
                      fontSize: 38,
                      color: SakinahColors.darkGold,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Sakinah',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: SakinahColors.lightSurface,
                      letterSpacing: 1.6,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Peace in daily remembrance',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xB8FFFDF8),
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Positioned(
            bottom: 42,
            child: Text(
              'DAILY DUAS · QURAN · TASBEEH',
              style: TextStyle(
                fontSize: 10.5,
                letterSpacing: 2.2,
                fontWeight: FontWeight.w500,
                color: Color(0x75FFFDF8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
