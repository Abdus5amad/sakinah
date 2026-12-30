import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import '../widgets/sakinah_dialogs.dart';

class InfoSection {
  final String heading;
  final String body;

  const InfoSection({required this.heading, required this.body});
}

class InfoPageScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<InfoSection> sections;
  final String? externalUrl;
  final String? externalUrlLabel;

  const InfoPageScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.sections,
    this.externalUrl,
    this.externalUrlLabel,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          20,
          8,
          20,
          MediaQuery.paddingOf(context).bottom + 28,
        ),
        children: [
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 13,
              color: p.inkMuted,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          ...sections.map(
            (sec) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: p.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: p.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sec.heading,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: p.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SelectableText(
                      sec.body,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.65,
                        color: p.ink,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (externalUrl != null) ...[
            const SizedBox(height: 6),
            OutlinedButton.icon(
              onPressed: () => openExternalUrl(context, externalUrl!),
              icon: const Icon(Icons.open_in_new_rounded, size: 18),
              label: Text(externalUrlLabel ?? 'Open Online Page'),
              style: OutlinedButton.styleFrom(
                foregroundColor: p.primary,
                side: BorderSide(color: p.primary.withValues(alpha: 0.4)),
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ] else
            const SizedBox(height: 12),
          const SakinahBrandFooter(),
        ],
      ),
    );
  }
}

InfoPageScreen buildPrivacyPolicyPage() {
  return const InfoPageScreen(
    title: 'Privacy Policy',
    subtitle: 'Accurate summary of how Sakinah handles data · Effective Dec 2026',
    externalUrl: AppState.privacyPolicyUrl,
    externalUrlLabel: 'View Online Privacy Policy',
    sections: [
      InfoSection(
        heading: 'No Accounts & Privacy-First Design',
        body:
            'Sakinah does not require an account, does not include custom analytics servers, and does not sell or share your personal information. Optional free-tier rewarded ads and Pro purchases are detailed below.',
      ),
      InfoSection(
        heading: 'Local On-Device Storage',
        body:
            'Your preferences (language, theme, font size, selected Qari, Madhhab, bookmarks, Tasbeeh counts, and Salah/Wudu progress) are stored strictly on your device using Android SharedPreferences. Uninstalling the app or using Data & Privacy Controls removes this data.',
      ),
      InfoSection(
        heading: 'Optional Audio Streaming & Downloads',
        body:
            'When you press Play or Download on a Quranic Dua, your device connects directly via HTTPS to EveryAyah.com to fetch the MP3 recitation. Downloaded MP3 files are stored locally in the app\'s private documents folder so you can listen offline. Standard network requests expose your IP address to the audio host as part of normal internet communication.',
      ),
      InfoSection(
        heading: 'Google Fonts',
        body:
            'On first launch with an internet connection, typography assets (Amiri, Cormorant Garamond, Plus Jakarta Sans) may be downloaded by the google_fonts package.',
      ),
      InfoSection(
        heading: 'Optional Ads & Google Play Billing',
        body:
            'Free users may choose to watch user-initiated rewarded video ads served by Google AdMob to unlock 24 hours of ad-free access. AdMob may process your Advertising ID and consent preferences via Google\'s User Messaging Platform (UMP). Paid Pro plans (Monthly, Yearly, Lifetime) are processed securely by Google Play Billing; Sakinah never sees or stores your payment details.',
      ),
      InfoSection(
        heading: 'Location & Sensors',
        body:
            'Sakina does not request GPS/location, camera, microphone, contacts, or storage permissions. Prayer times on the Home screen are estimated offline using your device\'s local date and timezone offset.',
      ),
    ],
  );
}

InfoPageScreen buildTermsPage() {
  return const InfoPageScreen(
    title: 'Terms & Conditions',
    subtitle: 'Terms for using Sakina · Last updated Dec 2026',
    sections: [
      InfoSection(
        heading: 'Educational & Devotional Purpose',
        body:
            'Sakina is provided as a free companion for learning daily Duas, Quranic supplications, Wudu, Ghusl, and Salah. For specific religious rulings or personal circumstances, please consult a qualified Islamic scholar.',
      ),
      InfoSection(
        heading: 'Audio Recitations',
        body:
            'Quranic audio recitations are streamed directly from EveryAyah.com and belong to their respective reciters and publishers. Sakina does not redistribute modified audio or use synthetic AI voices for Arabic recitation.',
      ),
      InfoSection(
        heading: 'Estimated Prayer Times',
        body:
            'Offline prayer times shown on the Home screen are mathematical approximations derived from your device timezone. Always verify exact local congregation times with your nearest masjid.',
      ),
      InfoSection(
        heading: 'Availability & Changes',
        body:
            'Features may be updated over time to improve accuracy and reliability. The app is provided "as is" without warranties regarding uninterrupted third-party audio server availability.',
      ),
    ],
  );
}

InfoPageScreen buildAboutPage() {
  return const InfoPageScreen(
    title: 'About Sakina',
    subtitle: 'A calm, offline-first Islamic Dua, Namaz & Tasbeeh companion',
    sections: [
      InfoSection(
        heading: 'What Sakina Includes',
        body:
            '• 106+ authentic Duas across 15 categories (Morning, Evening, Sleep, Quranic, Eating, Study & Writing, Home, Masjid, Travel, Parents & Family, Forgiveness, Protection, Weather, Gratitude, and Illness & Funeral).\n'
            '• Complete 17-step Salah guide, 8-step Wudu guide, 5-step Ghusl guide, and 5 Daily Prayers Rak\'ah reference.\n'
            '• Digital Tasbeeh with presets, haptic feedback, targets (33, 99, 100, ∞), cycles, and daily total.\n'
            '• Real human Qari audio streaming & offline caching from EveryAyah.com.\n'
            '• English, Roman Urdu, Urdu (RTL), Hindi, and Arabic (RTL) support.\n'
            '• Native Android Home Screen Widget synced with the Dua of the Day.',
      ),
      InfoSection(
        heading: 'Purpose',
        body:
            'Sakina is designed to keep daily remembrance simple, calm, authentic, and accessible offline — free of ads and unnecessary clutter.',
      ),
    ],
  );
}

InfoPageScreen buildContactPage() {
  return const InfoPageScreen(
    title: 'Contact & Support',
    subtitle: 'Report a correction, audio issue, or suggestion',
    externalUrl: AppState.telegramSupportUrl,
    externalUrlLabel: 'Contact on Telegram (@Abdus70047)',
    sections: [
      InfoSection(
        heading: 'Accuracy First',
        body:
            'If you spot any typo in Arabic text, transliteration, translation, or Hadith reference, please note your app version (Sakinah v${AppState.appVersion}), Android version, and the exact Dua or Salah step so it can be verified and corrected.',
      ),
      InfoSection(
        heading: 'Telegram Support',
        body:
            'For direct support, feedback, or feature requests, reach out on Telegram at @Abdus70047 (https://t.me/Abdus70047).',
      ),
    ],
  );
}

InfoPageScreen buildPermissionsPage() {
  return const InfoPageScreen(
    title: 'App Permissions',
    subtitle: 'Exact permissions declared in AndroidManifest.xml',
    sections: [
      InfoSection(
        heading: 'Internet Access (INTERNET)',
        body:
            'Used when you stream or download authentic Qari recitations from EveryAyah.com, load Google Fonts on first launch, show optional rewarded ads on the free tier, or check for updates.',
      ),
      InfoSection(
        heading: 'Advertising ID (AD_ID)',
        body:
            'Declared for Google AdMob optional rewarded video ads on the free tier. Consent is requested via Google UMP where required by law. Pro users do not see ads.',
      ),
      InfoSection(
        heading: 'Permissions We Do NOT Request',
        body:
            '• No Location / GPS\n'
            '• No Camera or Microphone\n'
            '• No Contacts or Phone State\n'
            '• No Broad External Storage Access',
      ),
    ],
  );
}
