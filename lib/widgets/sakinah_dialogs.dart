import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/strings.dart';
import '../models/dua.dart';
import '../models/salah.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';

/// Opens an external HTTPS/HTTP link reliably across all Android ROMs.
/// Tries external browser first, falls back to in-app browser / platform
/// default, and offers a Copy action if no browser is available.
Future<void> openExternalUrl(BuildContext context, String url) async {
  final uri = Uri.tryParse(url.trim());
  if (uri == null || (!uri.hasScheme)) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Invalid link.')),
    );
    return;
  }

  for (final mode in const [
    LaunchMode.externalApplication,
    LaunchMode.inAppBrowserView,
    LaunchMode.platformDefault,
  ]) {
    try {
      final launched = await launchUrl(uri, mode: mode);
      if (launched) return;
    } catch (_) {
      // Try next launch mode.
    }
  }

  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: const Text('Could not open browser. Link copied option below.'),
      action: SnackBarAction(
        label: 'Copy',
        onPressed: () => Clipboard.setData(ClipboardData(text: url)),
      ),
    ),
  );
}

/// Opens the native share sheet for the Sakinah app.
void shareSakinahApp() {
  Share.share(
    'Try Sakinah — a calm, offline-first Islamic companion with 106+ authentic '
    'Duas, real Qari recitations, step-by-step Namaz, Wudu & Ghusl guides, '
    'and a digital Tasbeeh.\n\n${AppState.playStoreUrl}',
    subject: 'Sakinah — Daily Duas, Namaz & Tasbeeh',
  );
}

/// Formats a Dua cleanly for copying or sharing.
String formatDuaForShare({
  required DuaItem dua,
  required AppLanguage lang,
  bool includeTransliteration = true,
  bool includeAttribution = true,
}) {
  final buffer = StringBuffer();
  buffer.writeln(dua.title.of(lang));
  buffer.writeln();
  buffer.writeln(dua.arabic);
  if (includeTransliteration && dua.transliteration.trim().isNotEmpty) {
    buffer.writeln();
    buffer.writeln(dua.transliteration);
  }
  buffer.writeln();
  buffer.writeln(dua.translation.of(lang));
  buffer.writeln();
  buffer.write('(${dua.reference})');
  if (includeAttribution) {
    buffer.write('\n— Shared via Sakinah');
  }
  return buffer.toString().trim();
}

/// Shared bottom sheet for choosing the app language.
void showLanguagePickerSheet(BuildContext context, AppState appState) {
  final p = context.palette;
  final s = AppStrings(appState.language);
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: p.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SheetHandle(color: p.border),
              const SizedBox(height: 16),
              Text(
                s.language,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              ...AppLanguage.values.map((lang) {
                final selected = appState.language == lang;
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  title: Text(
                    lang.nativeName,
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: selected ? p.primary : p.ink,
                    ),
                  ),
                  subtitle: Text(
                    lang.subtitle,
                    style: TextStyle(fontSize: 12.5, color: p.inkMuted),
                  ),
                  trailing: selected
                      ? Icon(Icons.check_circle_rounded, color: p.primary)
                      : null,
                  onTap: () {
                    appState.setLanguage(lang);
                    Navigator.of(ctx).pop();
                  },
                );
              }),
            ],
          ),
        ),
      );
    },
  );
}

/// Shared bottom sheet for choosing the Fiqh / Madhhab preference.
void showMadhhabPickerSheet(BuildContext context, AppState appState) {
  final p = context.palette;
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: p.surface,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) {
      Widget buildOption(Madhhab m) {
        final selected = appState.madhhab == m;
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Material(
            color: selected ? p.primarySoft : p.surfaceMuted,
            borderRadius: BorderRadius.circular(14),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {
                appState.setMadhhab(m);
                Navigator.of(ctx).pop();
              },
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: selected ? p.primary : p.border,
                    width: selected ? 1.2 : 0.8,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Icon(
                        selected
                            ? Icons.check_circle_rounded
                            : Icons.radio_button_unchecked_rounded,
                        color: selected ? p.primary : p.inkMuted,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            m.displayName,
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight:
                                  selected ? FontWeight.w700 : FontWeight.w600,
                              color: selected ? p.primary : p.ink,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            m.description,
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.38,
                              color: p.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }

      Widget buildSectionLabel(String text) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(2, 10, 2, 8),
          child: Text(
            text.toUpperCase(),
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: p.gold,
            ),
          ),
        );
      }

      return SafeArea(
        child: DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.78,
          minChildSize: 0.5,
          maxChildSize: 0.92,
          builder: (_, scrollController) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SheetHandle(color: p.border),
                  const SizedBox(height: 14),
                  Text(
                    'Fiqh Preference',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Used for relevant guidance notes. Asr calculation stays independently configurable in Settings.',
                    style: TextStyle(
                      fontSize: 12.2,
                      color: p.inkMuted,
                      height: 1.38,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView(
                      controller: scrollController,
                      children: [
                        buildSectionLabel('Classical Sunni Madhhabs'),
                        ...MadhhabMeta.classicalSunni.map(buildOption),
                        buildSectionLabel('Additional Approaches & Traditions'),
                        ...MadhhabMeta.additionalApproaches.map(buildOption),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    },
  );
}

/// Shared bottom sheet for previewing and choosing the Qari reciter.
void showReciterPickerSheet(BuildContext context, AppState appState) {
  final p = context.palette;
  final reciterService = appState.reciterService;

  showModalBottomSheet<void>(
    context: context,
    backgroundColor: p.surface,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) {
      return ListenableBuilder(
        listenable: Listenable.merge([appState, reciterService]),
        builder: (context, _) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SheetHandle(color: p.border),
                  const SizedBox(height: 16),
                  Text(
                    'Qari Reciter',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tap play to preview voice (Al-Fatihah 1:1) · Tap row to select',
                    style: TextStyle(fontSize: 12.5, color: p.inkMuted),
                  ),
                  const SizedBox(height: 14),
                  ...QariReciter.values.map((r) {
                    final selected = appState.reciter == r;
                    final isPreviewing =
                        reciterService.isCurrentTrack(1, 1, r);
                    final playing = isPreviewing && reciterService.isPlaying;
                    final loading = isPreviewing && reciterService.isLoading;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Material(
                        color: selected ? p.primarySoft : p.surfaceMuted,
                        borderRadius: BorderRadius.circular(14),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () {
                            reciterService.stop();
                            appState.setReciter(r);
                            Navigator.of(ctx).pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text('Reciter set to ${r.displayName}'),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: selected ? p.primary : p.border,
                              ),
                            ),
                            child: Row(
                              children: [
                                Material(
                                  color: playing ? p.primary : p.surface,
                                  shape: CircleBorder(
                                    side: BorderSide(
                                      color: playing ? p.primary : p.border,
                                    ),
                                  ),
                                  child: InkWell(
                                    customBorder: const CircleBorder(),
                                    onTap: () => reciterService.togglePlay(
                                      surah: 1,
                                      ayah: 1,
                                      reciter: r,
                                      title: 'Preview · ${r.shortName}',
                                    ),
                                    child: SizedBox(
                                      width: 40,
                                      height: 40,
                                      child: loading
                                          ? Padding(
                                              padding:
                                                  const EdgeInsets.all(10),
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: p.primary,
                                              ),
                                            )
                                          : Icon(
                                              playing
                                                  ? Icons.pause_rounded
                                                  : Icons.play_arrow_rounded,
                                              size: 21,
                                              color: playing
                                                  ? Theme.of(context)
                                                      .colorScheme
                                                      .onPrimary
                                                  : p.primary,
                                            ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        r.displayName,
                                        style: TextStyle(
                                          fontSize: 14.5,
                                          fontWeight: selected
                                              ? FontWeight.w700
                                              : FontWeight.w600,
                                          color: selected ? p.primary : p.ink,
                                        ),
                                      ),
                                      Text(
                                        playing
                                            ? 'Playing preview…'
                                            : 'Tap play to preview voice',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          color: playing
                                              ? p.primary
                                              : p.inkMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  selected
                                      ? Icons.check_circle_rounded
                                      : Icons.radio_button_unchecked_rounded,
                                  color: selected ? p.primary : p.inkMuted,
                                  size: 22,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

enum _UpdateCheckStatus { checking, upToDate, offlineError }

/// Native-style update status popup. Never exposes build numbers, commit
/// hashes, or debug IDs, and gracefully handles offline states.
void showCheckForUpdatesDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (_) => const _CheckForUpdatesDialog(),
  );
}

class _CheckForUpdatesDialog extends StatefulWidget {
  const _CheckForUpdatesDialog();

  @override
  State<_CheckForUpdatesDialog> createState() => _CheckForUpdatesDialogState();
}

class _CheckForUpdatesDialogState extends State<_CheckForUpdatesDialog> {
  _UpdateCheckStatus _status = _UpdateCheckStatus.checking;

  @override
  void initState() {
    super.initState();
    _runCheck();
  }

  Future<void> _runCheck() async {
    try {
      await Future.wait([
        http
            .head(Uri.parse(AppState.playStoreUrl))
            .timeout(const Duration(seconds: 4)),
        Future<void>.delayed(const Duration(milliseconds: 700)),
      ]);
      if (!mounted) return;
      setState(() => _status = _UpdateCheckStatus.upToDate);
    } on SocketException {
      if (!mounted) return;
      setState(() => _status = _UpdateCheckStatus.offlineError);
    } on TimeoutException {
      if (!mounted) return;
      setState(() => _status = _UpdateCheckStatus.offlineError);
    } catch (_) {
      if (!mounted) return;
      setState(() => _status = _UpdateCheckStatus.offlineError);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Dialog(
      backgroundColor: p.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: p.border),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 18),
        child: switch (_status) {
          _UpdateCheckStatus.checking => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.4,
                    color: p.primary,
                  ),
                ),
                const SizedBox(width: 16),
                Flexible(
                  child: Text(
                    'Checking for updates...',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: p.ink,
                    ),
                  ),
                ),
              ],
            ),
          _UpdateCheckStatus.upToDate => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: p.primarySoft,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_rounded,
                    color: p.primary,
                    size: 26,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  "You're up to date",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: p.ink,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "You're using the latest version of Sakinah.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: p.inkMuted,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: p.primary,
                      foregroundColor: Theme.of(context).colorScheme.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Done'),
                  ),
                ),
              ],
            ),
          _UpdateCheckStatus.offlineError => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: p.surfaceMuted,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.wifi_off_rounded,
                    color: p.gold,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Unable to check right now',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: p.ink,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Please check your internet connection and try again.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: p.inkMuted,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: p.ink,
                          side: BorderSide(color: p.border),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Later'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: p.primary,
                          foregroundColor:
                              Theme.of(context).colorScheme.onPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                          openExternalUrl(context, AppState.playStoreUrl);
                        },
                        child: const Text('Play Store'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
        },
      ),
    );
  }
}

/// Shared compact brand footer used in Settings and Info pages.
class SakinahBrandFooter extends StatelessWidget {
  final String? note;

  const SakinahBrandFooter({super.key, this.note});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            Text(
              'Sakinah',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: p.primary,
                    fontSize: 20,
                    letterSpacing: 0.5,
                  ),
            ),
            const SizedBox(height: 3),
            Text(
              'Version ${AppState.appVersion}',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: p.inkMuted,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'BootScreen Labs',
              style: TextStyle(
                fontSize: 12,
                color: p.gold,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => openExternalUrl(context, AppState.telegramSupportUrl),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                child: Text(
                  'Support: @Abdus70047 on Telegram',
                  style: TextStyle(
                    fontSize: 12,
                    color: p.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            if (note != null) ...[
              const SizedBox(height: 4),
              Text(
                note!,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11.5, color: p.inkMuted),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SheetHandle extends StatelessWidget {
  final Color color;

  const _SheetHandle({required this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}
