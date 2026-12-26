import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/dua.dart';
import '../theme/sakinah_theme.dart';

class _PrayerEntry {
  final String key;
  final LocalizedText name;
  final DateTime time;

  const _PrayerEntry({
    required this.key,
    required this.name,
    required this.time,
  });
}

/// Compact, 100% offline Prayer Times card using local solar geometry derived
/// from the device's date & timezone offset (no GPS permission required).
class HomePrayerCard extends StatefulWidget {
  final AppLanguage language;
  final bool asrHanafi;
  final bool use24HourClock;

  const HomePrayerCard({
    super.key,
    required this.language,
    this.asrHanafi = true,
    this.use24HourClock = false,
  });

  @override
  State<HomePrayerCard> createState() => _HomePrayerCardState();
}

class _HomePrayerCardState extends State<HomePrayerCard> {
  Timer? _timer;
  late DateTime _now;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  List<_PrayerEntry> _computePrayers(DateTime date) {
    final dayOfYear = date.difference(DateTime(date.year, 1, 1)).inDays + 1;
    // Approximate solar declination (degrees)
    final decl = -23.44 * math.cos(2 * math.pi * (dayOfYear + 10) / 365.0);
    // Use mid-latitude default appropriate for South Asia / general hemisphere
    final tzHours = date.timeZoneOffset.inMinutes / 60.0;
    final lat = (tzHours >= 4.5 && tzHours <= 6.5) ? 23.0 : 28.0;

    final latRad = lat * math.pi / 180.0;
    final declRad = decl * math.pi / 180.0;

    double hourAngle(double angleDeg) {
      final aRad = angleDeg * math.pi / 180.0;
      final cosH = (math.sin(aRad) - math.sin(latRad) * math.sin(declRad)) /
          (math.cos(latRad) * math.cos(declRad));
      final clamped = cosH.clamp(-0.99, 0.99);
      return math.acos(clamped) * 180.0 / math.pi / 15.0;
    }

    // Equation of time (minutes)
    final b = 2 * math.pi * (dayOfYear - 81) / 365.0;
    final eotMin = 9.87 * math.sin(2 * b) - 7.53 * math.cos(b) - 1.5 * math.sin(b);
    final solarNoon = 12.0 - eotMin / 60.0;

    final fajrH = solarNoon - hourAngle(-18.0);
    final dhuhrH = solarNoon + 0.05;
    final asrFactor = widget.asrHanafi ? 2.0 : 1.0;
    final asrAngle = math.atan(
          1.0 / (asrFactor + math.tan((latRad - declRad).abs())),
        ) *
        180.0 /
        math.pi;
    final asrH = solarNoon + hourAngle(asrAngle);
    final maghribH = solarNoon + hourAngle(-0.833);
    final ishaH = solarNoon + hourAngle(-17.0);

    DateTime toTime(double hours) {
      final totalMins = (hours * 60).round().clamp(0, 1439);
      return DateTime(date.year, date.month, date.day, totalMins ~/ 60, totalMins % 60);
    }

    return [
      _PrayerEntry(
        key: 'fajr',
        name: const LocalizedText(
          en: 'Fajr',
          romanUrdu: 'Fajr',
          ur: 'فجر',
          hi: 'फ़ज्र',
          ar: 'الفجر',
        ),
        time: toTime(fajrH),
      ),
      _PrayerEntry(
        key: 'dhuhr',
        name: const LocalizedText(
          en: 'Dhuhr',
          romanUrdu: 'Zuhr',
          ur: 'ظہر',
          hi: 'ज़ुहर',
          ar: 'الظهر',
        ),
        time: toTime(dhuhrH),
      ),
      _PrayerEntry(
        key: 'asr',
        name: const LocalizedText(
          en: 'Asr',
          romanUrdu: 'Asr',
          ur: 'عصر',
          hi: 'अस्र',
          ar: 'العصر',
        ),
        time: toTime(asrH),
      ),
      _PrayerEntry(
        key: 'maghrib',
        name: const LocalizedText(
          en: 'Maghrib',
          romanUrdu: 'Maghrib',
          ur: 'مغرب',
          hi: 'मग़रिब',
          ar: 'المغرب',
        ),
        time: toTime(maghribH),
      ),
      _PrayerEntry(
        key: 'isha',
        name: const LocalizedText(
          en: 'Isha',
          romanUrdu: 'Isha',
          ur: 'عشاء',
          hi: 'इशा',
          ar: 'العشاء',
        ),
        time: toTime(ishaH),
      ),
    ];
  }

  String _formatClock(DateTime t) {
    final m = t.minute.toString().padLeft(2, '0');
    if (widget.use24HourClock) {
      return '${t.hour.toString().padLeft(2, '0')}:$m';
    }
    final h = t.hour == 0 ? 12 : (t.hour > 12 ? t.hour - 12 : t.hour);
    final suffix = t.hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $suffix';
  }

  String _formatCountdown(Duration d) {
    final hours = d.inHours;
    final mins = d.inMinutes.remainder(60);
    if (hours > 0) return '${hours}h ${mins}m';
    return '${mins}m';
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final lang = widget.language;
    final prayers = _computePrayers(_now);

    int nextIdx = prayers.indexWhere((e) => e.time.isAfter(_now));
    Duration remaining;
    if (nextIdx == -1) {
      nextIdx = 0;
      final tomorrowFajr = prayers.first.time.add(const Duration(days: 1));
      remaining = tomorrowFajr.difference(_now);
    } else {
      remaining = prayers[nextIdx].time.difference(_now);
    }
    final nextPrayer = prayers[nextIdx];

    final headerLabel = switch (lang) {
      AppLanguage.ur => 'نماز کے اوقات',
      AppLanguage.hi => 'नमाज़ के वक़्त',
      AppLanguage.ar => 'أوقات الصلاة',
      _ => 'PRAYER TIMES',
    };
    final nextInLabel = switch (lang) {
      AppLanguage.ur => 'اگلی نماز',
      AppLanguage.hi => 'अगली नमाज़',
      AppLanguage.ar => 'الصلاة القادمة',
      _ => 'Next',
    };
    final approxNote = switch (lang) {
      AppLanguage.ur => 'آف لائن مقامی وقت کا تخمینہ',
      AppLanguage.hi => 'ऑफ़लाइन स्थानीय समय अनुमान',
      AppLanguage.ar => 'توقيت تقريبي دون إنترنت',
      _ => 'Estimated local time (offline)',
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                headerLabel,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.3,
                  color: p.gold,
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: p.primarySoft,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$nextInLabel: ${nextPrayer.name.of(lang)} · ${_formatCountdown(remaining)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: p.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: prayers.asMap().entries.map((entry) {
              final isNext = entry.key == nextIdx;
              final item = entry.value;
              return Expanded(
                child: Container(
                  margin: EdgeInsets.only(right: entry.key == 4 ? 0 : 5),
                  padding:
                      const EdgeInsets.symmetric(vertical: 9, horizontal: 2),
                  decoration: BoxDecoration(
                    color: isNext ? p.primary : p.surfaceMuted,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Column(
                    children: [
                      Text(
                        item.name.of(lang),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isNext
                              ? Theme.of(context).colorScheme.onPrimary
                              : p.inkMuted,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatClock(item.time).replaceAll(' ', '\n'),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10.5,
                          height: 1.15,
                          fontWeight: FontWeight.w700,
                          color: isNext
                              ? Theme.of(context).colorScheme.onPrimary
                              : p.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
          Text(
            approxNote,
            style: TextStyle(fontSize: 10.5, color: p.inkMuted),
          ),
        ],
      ),
    );
  }
}
