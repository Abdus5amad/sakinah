import 'package:flutter/material.dart';
import '../l10n/strings.dart';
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
  late final Animation<double> _scaleIn;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _scaleIn = Tween<double>(begin: 0.94, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    _controller.forward();
    _navigateNext();
  }

  Future<void> _navigateNext() async {
    await Future.wait([
      widget.appState.load(),
      Future.delayed(const Duration(milliseconds: 1700)),
    ]);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 450),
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
    final p = context.palette;
    final s = AppStrings(widget.appState.language);

    return Scaffold(
      backgroundColor: SakinahColors.lightPrimary,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: -90,
            right: -70,
            child: GeometricMotif(
              size: 260,
              color: SakinahColors.darkGold.withValues(alpha: 0.09),
              strokeWidth: 1.2,
            ),
          ),
          Positioned(
            bottom: -100,
            left: -80,
            child: GeometricMotif(
              size: 280,
              color: SakinahColors.darkGold.withValues(alpha: 0.07),
              strokeWidth: 1.2,
            ),
          ),
          FadeTransition(
            opacity: _fadeIn,
            child: ScaleTransition(
              scale: _scaleIn,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GeometricMotif(
                      size: 88,
                      color: SakinahColors.darkGold.withValues(alpha: 0.9),
                      strokeWidth: 1.4,
                    ),
                    const SizedBox(height: 28),
                    Text(
                      'سَكِينَة',
                      style: arabicTextStyle(
                        fontSize: 36,
                        color: SakinahColors.darkGold,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      s.appName,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            color: SakinahColors.lightSurface,
                            letterSpacing: 1.8,
                          ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      s.tagline,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color:
                                SakinahColors.lightSurface.withValues(alpha: 0.72),
                            letterSpacing: 0.3,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 42,
            child: Text(
              'DAILY DUAS · QURAN · TASBEEH',
              style: TextStyle(
                fontSize: 10.5,
                letterSpacing: 2.2,
                fontWeight: FontWeight.w500,
                color: p.surface.withValues(alpha: 0.45),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
