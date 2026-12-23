import 'package:flutter/material.dart';

enum AppLanguage {
  en,
  romanUrdu,
  ur,
  hi,
  ar,
}

extension AppLanguageMeta on AppLanguage {
  String get code {
    switch (this) {
      case AppLanguage.en:
        return 'en';
      case AppLanguage.romanUrdu:
        return 'ur_latn';
      case AppLanguage.ur:
        return 'ur';
      case AppLanguage.hi:
        return 'hi';
      case AppLanguage.ar:
        return 'ar';
    }
  }

  String get nativeName {
    switch (this) {
      case AppLanguage.en:
        return 'English';
      case AppLanguage.romanUrdu:
        return 'Roman Urdu';
      case AppLanguage.ur:
        return 'اردو';
      case AppLanguage.hi:
        return 'हिन्दी';
      case AppLanguage.ar:
        return 'العربية';
    }
  }

  String get subtitle {
    switch (this) {
      case AppLanguage.en:
        return 'English translations & UI';
      case AppLanguage.romanUrdu:
        return 'Hinglish / Roman Urdu meanings';
      case AppLanguage.ur:
        return 'اردو ترجمہ اور انٹرفیس';
      case AppLanguage.hi:
        return 'हिन्दी अनुवाद और इंटरफ़ेस';
      case AppLanguage.ar:
        return 'الواجهة العربية مع معاني الأدعية';
    }
  }

  bool get isRtl => this == AppLanguage.ur || this == AppLanguage.ar;

  Locale get locale {
    switch (this) {
      case AppLanguage.en:
      case AppLanguage.romanUrdu:
        return const Locale('en');
      case AppLanguage.ur:
        return const Locale('ur');
      case AppLanguage.hi:
        return const Locale('hi');
      case AppLanguage.ar:
        return const Locale('ar');
    }
  }

  static AppLanguage fromCode(String? code) {
    for (final lang in AppLanguage.values) {
      if (lang.code == code) return lang;
    }
    return AppLanguage.en;
  }
}

enum QariReciter {
  alafasy,
  sudais,
  muaiqly,
}

extension QariReciterMeta on QariReciter {
  String get id {
    switch (this) {
      case QariReciter.alafasy:
        return 'alafasy';
      case QariReciter.sudais:
        return 'sudais';
      case QariReciter.muaiqly:
        return 'muaiqly';
    }
  }

  String get displayName {
    switch (this) {
      case QariReciter.alafasy:
        return 'Mishary Rashid Alafasy';
      case QariReciter.sudais:
        return 'Abdur-Rahman as-Sudais';
      case QariReciter.muaiqly:
        return 'Maher Al-Muaiqly';
    }
  }

  String get shortName {
    switch (this) {
      case QariReciter.alafasy:
        return 'Alafasy';
      case QariReciter.sudais:
        return 'As-Sudais';
      case QariReciter.muaiqly:
        return 'Al-Muaiqly';
    }
  }

  String get everyAyahFolder {
    switch (this) {
      case QariReciter.alafasy:
        return 'Alafasy_128kbps';
      case QariReciter.sudais:
        return 'Abdurrahmaan_As-Sudais_192kbps';
      case QariReciter.muaiqly:
        return 'MaherAlMuaiqly128kbps';
    }
  }

  static QariReciter fromId(String? id) {
    for (final r in QariReciter.values) {
      if (r.id == id) return r;
    }
    return QariReciter.alafasy;
  }
}

class LocalizedText {
  final String en;
  final String romanUrdu;
  final String ur;
  final String hi;
  final String ar;

  const LocalizedText({
    required this.en,
    required this.romanUrdu,
    required this.ur,
    required this.hi,
    required this.ar,
  });

  String of(AppLanguage language) {
    switch (language) {
      case AppLanguage.en:
        return en;
      case AppLanguage.romanUrdu:
        return romanUrdu;
      case AppLanguage.ur:
        return ur;
      case AppLanguage.hi:
        return hi;
      case AppLanguage.ar:
        return ar;
    }
  }
}

class DuaCategory {
  final String id;
  final IconData icon;
  final LocalizedText name;
  final LocalizedText description;
  final bool isFeatured;

  const DuaCategory({
    required this.id,
    required this.icon,
    required this.name,
    required this.description,
    this.isFeatured = false,
  });
}

class DuaItem {
  final String id;
  final String categoryId;
  final LocalizedText title;
  final String arabic;
  final String transliteration;
  final LocalizedText translation;
  final String reference;
  final int repeatCount;
  final LocalizedText? virtue;
  final int? quranSurah;
  final int? quranAyah;

  const DuaItem({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.arabic,
    required this.transliteration,
    required this.translation,
    required this.reference,
    this.repeatCount = 1,
    this.virtue,
    this.quranSurah,
    this.quranAyah,
  });

  bool get hasHumanRecitation => quranSurah != null && quranAyah != null;

  String? audioUrlFor(QariReciter reciter) {
    if (quranSurah == null || quranAyah == null) return null;
    final s = quranSurah!.toString().padLeft(3, '0');
    final a = quranAyah!.toString().padLeft(3, '0');
    return 'https://everyayah.com/data/${reciter.everyAyahFolder}/$s$a.mp3';
  }
}

class TasbeehPreset {
  final String id;
  final String arabic;
  final String transliteration;
  final LocalizedText meaning;
  final int defaultTarget;

  const TasbeehPreset({
    required this.id,
    required this.arabic,
    required this.transliteration,
    required this.meaning,
    this.defaultTarget = 33,
  });
}
