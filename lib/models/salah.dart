enum Madhhab {
  hanafi,
  shafii,
  maliki,
  hanbali,
  salafi,
  jafari,
  other,
  notSure,
}

extension MadhhabMeta on Madhhab {
  String get id => name;

  bool get isClassicalSunni =>
      this == Madhhab.hanafi ||
      this == Madhhab.shafii ||
      this == Madhhab.maliki ||
      this == Madhhab.hanbali;

  String get displayName {
    switch (this) {
      case Madhhab.hanafi:
        return 'Hanafi';
      case Madhhab.shafii:
        return "Shafi'i";
      case Madhhab.maliki:
        return 'Maliki';
      case Madhhab.hanbali:
        return 'Hanbali';
      case Madhhab.salafi:
        return 'Salafi (Athari) Approach';
      case Madhhab.jafari:
        return "Ja'fari";
      case Madhhab.other:
        return 'Other / Follow a Scholar';
      case Madhhab.notSure:
        return 'Not Sure Yet';
    }
  }

  String get description {
    switch (this) {
      case Madhhab.hanafi:
        return 'Classical Sunni school founded by Imam Abu Hanifa.';
      case Madhhab.shafii:
        return 'Classical Sunni school founded by Imam al-Shafi\'i.';
      case Madhhab.maliki:
        return 'Classical Sunni school founded by Imam Malik.';
      case Madhhab.hanbali:
        return 'Classical Sunni school founded by Imam Ahmad ibn Hanbal.';
      case Madhhab.salafi:
        return 'Methodology emphasizing direct Quran and authentic Hadith evidence; not a fifth Sunni madhhab.';
      case Madhhab.jafari:
        return 'Distinct school of Islamic jurisprudence associated with Imam Ja\'far al-Sadiq.';
      case Madhhab.other:
        return 'Follow guidance from your trusted local scholar or religious authority.';
      case Madhhab.notSure:
        return 'General, balanced guidance without locking in a specific school.';
    }
  }

  static List<Madhhab> get classicalSunni => const [
        Madhhab.hanafi,
        Madhhab.shafii,
        Madhhab.maliki,
        Madhhab.hanbali,
      ];

  static List<Madhhab> get additionalApproaches => const [
        Madhhab.salafi,
        Madhhab.jafari,
        Madhhab.other,
        Madhhab.notSure,
      ];

  static Madhhab fromId(String? id) {
    for (final m in Madhhab.values) {
      if (m.id == id) return m;
    }
    return Madhhab.hanafi;
  }
}

enum RulingLevel {
  fard,
  wajib,
  sunnah,
  optional,
}

extension RulingLevelMeta on RulingLevel {
  String get label {
    switch (this) {
      case RulingLevel.fard:
        return 'Fard · Obligatory';
      case RulingLevel.wajib:
        return 'Wajib · Necessary';
      case RulingLevel.sunnah:
        return 'Sunnah';
      case RulingLevel.optional:
        return 'Recommended';
    }
  }
}

enum SalahPose {
  preparation,
  qiyam,
  takbeer,
  handsFolded,
  ruku,
  qawmah,
  sujood,
  jalsah,
  tashahhud,
  salam,
  wuduWash,
  ghuslBath,
}

class GuideStep {
  final String id;
  final int stepNumber;
  final String title;
  final SalahPose pose;
  final RulingLevel ruling;
  final String explanation;
  final String? arabic;
  final String? transliteration;
  final String? translation;
  final String? reference;
  final String? beginnerTip;
  final Map<Madhhab, String>? madhhabNotes;
  final int? quranSurah;
  final int? quranAyah;

  const GuideStep({
    required this.id,
    required this.stepNumber,
    required this.title,
    required this.pose,
    required this.ruling,
    required this.explanation,
    this.arabic,
    this.transliteration,
    this.translation,
    this.reference,
    this.beginnerTip,
    this.madhhabNotes,
    this.quranSurah,
    this.quranAyah,
  });

  bool get hasQuranAudio => quranSurah != null && quranAyah != null;
}

class RakahUnit {
  final String label;
  final int count;
  final RulingLevel ruling;
  final String note;

  const RakahUnit({
    required this.label,
    required this.count,
    required this.ruling,
    required this.note,
  });
}

class DailyPrayerInfo {
  final String id;
  final String name;
  final String arabicName;
  final String timeWindow;
  final int fardCount;
  final List<RakahUnit> units;
  final String sequenceNote;
  final String madhhabNote;

  const DailyPrayerInfo({
    required this.id,
    required this.name,
    required this.arabicName,
    required this.timeWindow,
    required this.fardCount,
    required this.units,
    required this.sequenceNote,
    required this.madhhabNote,
  });

  int get totalTypicalCount => units.fold(0, (sum, u) => sum + u.count);
}
