enum Madhhab {
  hanafi,
  shafii,
  maliki,
  hanbali,
}

extension MadhhabMeta on Madhhab {
  String get id => name;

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
    }
  }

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
