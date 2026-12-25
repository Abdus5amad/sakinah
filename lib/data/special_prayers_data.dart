import '../models/salah.dart';

/// Complete Friday (Jumu'ah) Prayer & Khutbah guide (Hanafi default with
/// clearly labeled Madhhab notes and verified Hadith/Quran references).
const List<GuideStep> kJumuahSteps = [
  GuideStep(
    id: 'jum_1',
    stepNumber: 1,
    title: 'Friday Sunnah Preparation',
    pose: SalahPose.wuduWash,
    ruling: RulingLevel.sunnah,
    explanation:
        'Perform Ghusl (bath), wear clean clothes, use miswak, apply non-alcoholic perfume (men), trim nails, and arrive early to the masjid calmly.',
    reference: 'Sahih al-Bukhari 880 · Sahih al-Bukhari 881',
    beginnerTip: 'Arriving early to Jumu\'ah brings immense reward.',
  ),
  GuideStep(
    id: 'jum_2',
    stepNumber: 2,
    title: 'Surah Al-Kahf & Abundant Durood',
    pose: SalahPose.preparation,
    ruling: RulingLevel.sunnah,
    explanation:
        'Recite Surah Al-Kahf on Friday (from Maghrib Thursday to Maghrib Friday) and send abundant Durood (blessings) upon Prophet Muhammad ﷺ.',
    arabic:
        'الْحَمْدُ لِلَّهِ الَّذِي أَنزَلَ عَلَىٰ عَبْدِهِ الْكِتَابَ وَلَمْ يَجْعَل لَّهُ عِوَجَا',
    transliteration:
        'Alhamdu lillahil-ladhi anzala ala abdihil-kitaba wa lam yaj-al lahu iwaja.',
    translation:
        'All praise is due to Allah, who has sent down upon His Servant the Book and has not made therein any deviance.',
    reference: 'Surah Al-Kahf 18:1 · Sunan Abi Dawud 1047',
    quranSurah: 18,
    quranAyah: 1,
  ),
  GuideStep(
    id: 'jum_3',
    stepNumber: 3,
    title: "Jumu'ah Rak'ah Structure",
    pose: SalahPose.qiyam,
    ruling: RulingLevel.fard,
    explanation:
        'Jumu\'ah replaces Dhuhr on Friday. In the Hanafi school: 4 Sunnah Mu\'akkadah before the Khutbah, 2 Fard in congregation, then 4 Sunnah Mu\'akkadah and 2 Sunnah after.',
    reference: 'Surah Al-Jumu\'ah 62:9',
    madhhabNotes: {
      Madhhab.hanafi:
          '4 Sunnah before, 2 Fard in congregation, then 4 Sunnah + 2 Sunnah after.',
      Madhhab.shafii:
          '2 (or 4) Sunnah before, 2 Fard in congregation, then 4 Sunnah after.',
      Madhhab.maliki: '2 Fard in congregation; optional prayers before/after.',
      Madhhab.hanbali: '2 Fard in congregation; 2 to 4 Sunnah after.',
    },
  ),
  GuideStep(
    id: 'jum_4',
    stepNumber: 4,
    title: 'Two Khutbahs & Listening Silently',
    pose: SalahPose.jalsah,
    ruling: RulingLevel.fard,
    explanation:
        'The Imam delivers two Khutbahs separated by a brief sitting. Listen attentively and remain completely silent during the Khutbah — even saying "be quiet" to someone is discouraged.',
    reference: 'Sahih al-Bukhari 928 · Sahih al-Bukhari 934',
    beginnerTip: 'Do not use your phone or talk once the Imam begins the Khutbah.',
  ),
  GuideStep(
    id: 'jum_5',
    stepNumber: 5,
    title: 'Authentic Khutbah Opening (Khutbatul Hajah)',
    pose: SalahPose.jalsah,
    ruling: RulingLevel.sunnah,
    explanation:
        'The Prophet ﷺ customarily began the Friday Khutbah by praising Allah, seeking His help and forgiveness, and testifying to Tawheed and his prophethood.',
    arabic:
        'إِنَّ الْحَمْدَ لِلَّهِ، نَحْمَدُهُ وَنَسْتَعِينُهُ وَنَسْتَغْفِرُهُ، وَنَعُوذُ بِاللَّهِ مِنْ شُرُورِ أَنْفُسِنَا وَمِنْ سَيِّئَاتِ أَعْمَالِنَا',
    transliteration:
        'Innal-hamda lillahi, nahmaduhu wa nasta-inuhu wa nastaghfiruhu, wa na-udhu billahi min shururi anfusina wa min sayyi-ati a-malina.',
    translation:
        'Indeed, all praise is due to Allah; we praise Him, seek His help, and ask His forgiveness. We seek refuge in Allah from the evils of ourselves and our bad deeds.',
    reference: 'Sahih Muslim 867 · Sunan Abi Dawud 2118',
  ),
  GuideStep(
    id: 'jum_6',
    stepNumber: 6,
    title: "2 Fard Rak'ahs in Congregation",
    pose: SalahPose.handsFolded,
    ruling: RulingLevel.fard,
    explanation:
        'After the second Khutbah and Iqamah, stand behind the Imam for 2 Fard Rak\'ahs recited aloud. Listen silently while the Imam recites Quran.',
    reference: 'Surah Al-Jumu\'ah 62:9',
  ),
  GuideStep(
    id: 'jum_7',
    stepNumber: 7,
    title: 'The Accepted Hour of Dua on Friday',
    pose: SalahPose.tashahhud,
    ruling: RulingLevel.optional,
    explanation:
        'There is an hour on Friday when Allah accepts a believer\'s dua. Many scholars identify it as the final hour before Maghrib or the time between the Imam sitting on the pulpit and the end of prayer.',
    reference: 'Sahih al-Bukhari 935 · Sunan Abi Dawud 1048',
  ),
];

/// Complete Eid-ul-Fitr & Eid-ul-Adha Salah guide (Hanafi default with
/// clearly labeled Shafi'i / Maliki / Hanbali differences).
const List<GuideStep> kEidSteps = [
  GuideStep(
    id: 'eid_1',
    stepNumber: 1,
    title: 'Eid Sunnah Preparations',
    pose: SalahPose.preparation,
    ruling: RulingLevel.sunnah,
    explanation:
        'Perform Ghusl, wear your best clean clothes, apply perfume (men), and recite Takbeer on the way. On Eid-ul-Fitr, eat an odd number of dates before leaving. On Eid-ul-Adha, delay eating until after prayer (ideally from your Qurbani).',
    arabic:
        'اللَّهُ أَكْبَرُ اللَّهُ أَكْبَرُ، لَا إِلَهَ إِلَّا اللَّهُ، وَاللَّهُ أَكْبَرُ اللَّهُ أَكْبَرُ، وَلِلَّهِ الْحَمْدُ',
    transliteration:
        'Allahu Akbar, Allahu Akbar, la ilaha illallah, wallahu Akbar, Allahu Akbar, wa lillahil-hamd.',
    translation:
        'Allah is the Greatest, Allah is the Greatest. There is no deity except Allah. Allah is the Greatest, Allah is the Greatest, and all praise belongs to Allah.',
    reference: 'Sahih al-Bukhari 953 · Musnad Ahmad (Takbeer Tashreeq)',
  ),
  GuideStep(
    id: 'eid_2',
    stepNumber: 2,
    title: 'Intention & Opening Takbeer',
    pose: SalahPose.takbeer,
    ruling: RulingLevel.wajib,
    explanation:
        'Eid Salah consists of 2 Rak\'ahs in congregation with NO Adhan and NO Iqamah. Make intention for 2 Rak\'ahs of Eid-ul-Fitr or Eid-ul-Adha with additional Takbeers, raise hands, say "Allahu Akbar", fold hands, and recite Sana.',
    reference: 'Sahih Muslim 885',
    madhhabNotes: {
      Madhhab.hanafi: 'Eid Salah is Wajib (necessary) for adult males.',
      Madhhab.shafii: 'Eid Salah is Sunnah Mu\'akkadah.',
      Madhhab.maliki: 'Eid Salah is Sunnah Mu\'akkadah.',
      Madhhab.hanbali: 'Eid Salah is Fard Kifayah (communal obligation).',
    },
  ),
  GuideStep(
    id: 'eid_3',
    stepNumber: 3,
    title: "1st Rak'ah: 3 Additional Takbeers",
    pose: SalahPose.takbeer,
    ruling: RulingLevel.wajib,
    explanation:
        'After Sana (in Hanafi), raise both hands to the ears and drop them to the sides for the 1st and 2nd extra Takbeers. On the 3rd extra Takbeer, raise hands and fold them again.',
    arabic: 'اللَّهُ أَكْبَرُ (×٣)',
    transliteration: 'Allahu Akbar (×3 additional)',
    translation: 'Allah is the Greatest.',
    madhhabNotes: {
      Madhhab.hanafi: '3 additional Takbeers after Sana in the 1st Rak\'ah.',
      Madhhab.shafii: '7 additional Takbeers after Sana before Al-Fatihah.',
      Madhhab.maliki: '6 additional Takbeers after opening Takbeer.',
      Madhhab.hanbali: '6 additional Takbeers after opening Takbeer.',
    },
  ),
  GuideStep(
    id: 'eid_4',
    stepNumber: 4,
    title: "1st Rak'ah: Recitation, Ruku & Sujood",
    pose: SalahPose.ruku,
    ruling: RulingLevel.fard,
    explanation:
        'Listen attentively as the Imam recites Surah Al-Fatihah and another Surah aloud (often Surah Al-A\'la). Then perform Ruku, Qawmah, and both Sujoods exactly like a normal prayer.',
    reference: 'Sahih Muslim 878',
  ),
  GuideStep(
    id: 'eid_5',
    stepNumber: 5,
    title: "2nd Rak'ah: 3 Additional Takbeers Before Ruku",
    pose: SalahPose.takbeer,
    ruling: RulingLevel.wajib,
    explanation:
        'In the Hanafi method, the Imam first recites Al-Fatihah and a Surah aloud (often Surah Al-Ghashiyah). Before bowing for Ruku, raise hands for 3 extra Takbeers (dropping hands each time), then say a 4th Takbeer to enter Ruku.',
    madhhabNotes: {
      Madhhab.hanafi: '3 extra Takbeers AFTER recitation, right before Ruku.',
      Madhhab.shafii: '5 extra Takbeers BEFORE recitation.',
      Madhhab.maliki: '5 extra Takbeers BEFORE recitation.',
      Madhhab.hanbali: '5 extra Takbeers BEFORE recitation.',
    },
  ),
  GuideStep(
    id: 'eid_6',
    stepNumber: 6,
    title: 'Complete Sujood, Tashahhud & Salam',
    pose: SalahPose.salam,
    ruling: RulingLevel.fard,
    explanation:
        'Perform Ruku, Qawmah, two Sujoods, sit for Tashahhud, Durood Ibrahim, Dua, and conclude with Salam to the right and left.',
    reference: 'Sahih Muslim 885',
  ),
  GuideStep(
    id: 'eid_7',
    stepNumber: 7,
    title: 'Listen to the Eid Khutbah',
    pose: SalahPose.jalsah,
    ruling: RulingLevel.sunnah,
    explanation:
        'Unlike Jumu\'ah, the Eid Khutbah is delivered AFTER the prayer. Stay and listen silently as the Imam delivers two brief Khutbahs.',
    reference: 'Sahih al-Bukhari 956',
  ),
];

/// Complete Salat al-Janazah (Funeral Prayer) guide — 4 Takbeers, no Ruku/Sujood.
const List<GuideStep> kJanazahSteps = [
  GuideStep(
    id: 'jan_1',
    stepNumber: 1,
    title: 'Conditions & Etiquette',
    pose: SalahPose.qiyam,
    ruling: RulingLevel.fard,
    explanation:
        'Salat al-Janazah is Fard Kifayah (communal obligation). It requires Wudu, clean body/clothes, facing Qiblah, and is prayed entirely standing — there is NO Ruku and NO Sujood.',
    reference: 'Sahih al-Bukhari 1320',
    beginnerTip: 'It is prayed in odd rows where possible, with the deceased placed in front of the Imam.',
  ),
  GuideStep(
    id: 'jan_2',
    stepNumber: 2,
    title: '1st Takbeer → Recite Sana',
    pose: SalahPose.handsFolded,
    ruling: RulingLevel.sunnah,
    explanation:
        'Say "Allahu Akbar" (raising hands on the 1st Takbeer only in Hanafi), fold hands, and recite Sana silently.',
    arabic:
        'سُبْحَانَكَ اللَّهُمَّ وَبِحَمْدِكَ، وَتَبَارَكَ اسْمُكَ، وَتَعَالَى جَدُّكَ، وَجَلَّ ثَنَاؤُكَ، وَلَا إِلَهَ غَيْرُكَ',
    transliteration:
        'Subhanakallahumma wa bihamdika, wa tabarakasmuka, wa ta-ala jadduka, wa jalla thana-uka, wa la ilaha ghayruk.',
    translation:
        'Glory be to You, O Allah, and praise be to You. Blessed is Your Name, exalted is Your Majesty, magnificent is Your praise, and there is no deity besides You.',
    madhhabNotes: {
      Madhhab.hanafi: 'Recite Sana (including "wa jalla thana-uka").',
      Madhhab.shafii: 'Recite Surah Al-Fatihah after the 1st Takbeer.',
      Madhhab.hanbali: 'Recite Surah Al-Fatihah after the 1st Takbeer.',
    },
  ),
  GuideStep(
    id: 'jan_3',
    stepNumber: 3,
    title: '2nd Takbeer → Durood Ibrahim',
    pose: SalahPose.handsFolded,
    ruling: RulingLevel.sunnah,
    explanation:
        'Say "Allahu Akbar" without raising hands (Hanafi) and silently recite Durood Ibrahim.',
    arabic:
        'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ، كَمَا صَلَّيْتَ عَلَى إِبْرَاهِيمَ وَعَلَى آلِ إِبْرَاهِيمَ، إِنَّكَ حَمِيدٌ مَجِيدٌ',
    transliteration:
        'Allahumma salli ala Muhammadin wa ala ali Muhammad, kama sallayta ala Ibrahima wa ala ali Ibrahim, innaka hamidun majid.',
    translation:
        'O Allah, send prayers upon Muhammad and the family of Muhammad, as You sent prayers upon Ibrahim and the family of Ibrahim.',
    reference: 'Sahih al-Bukhari 3370 · Al-Muwatta',
  ),
  GuideStep(
    id: 'jan_4',
    stepNumber: 4,
    title: '3rd Takbeer → Funeral Dua (Man / Woman)',
    pose: SalahPose.handsFolded,
    ruling: RulingLevel.fard,
    explanation:
        'Say "Allahu Akbar" and sincerely supplicate for the deceased. Use masculine wording (lahu / warhamhu) for a man, and feminine wording (laha / warhamha) for a woman. Full separate Man, Woman, Boy, and Girl duas are in the "Illness & Funeral" Dua category.',
    arabic:
        'اللَّهُمَّ اغْفِرْ لِحَيِّنَا وَمَيِّتِنَا، وَشَاهِدِنَا وَغَائِبِنَا، وَصَغِيرِنَا وَكَبِيرِنَا، وَذَكَرِنَا وَأُنْثَانَا',
    transliteration:
        'Allahummaghfir li-hayyina wa mayyitina, wa shahidina wa gha-ibina, wa saghirina wa kabirina, wa dhakarina wa unthana.',
    translation:
        'O Allah, forgive our living and our dead, those present and those absent, our young and our old, our males and our females.',
    reference: 'Sunan Abi Dawud 3201 · Sahih Muslim 963',
  ),
  GuideStep(
    id: 'jan_5',
    stepNumber: 5,
    title: '4th Takbeer → Final Salam',
    pose: SalahPose.salam,
    ruling: RulingLevel.fard,
    explanation:
        'Say the 4th "Allahu Akbar", pause briefly, then turn your head to the right and say "As-salamu alaykum wa rahmatullah", and repeat to the left.',
    arabic: 'السَّلَامُ عَلَيْكُمْ وَرَحْمَةُ اللَّهِ',
    transliteration: 'As-salamu alaykum wa rahmatullah',
    translation: 'Peace and mercy of Allah be upon you.',
    madhhabNotes: {
      Madhhab.hanafi: 'Two Salams (right and left).',
      Madhhab.shafii: 'One or two Salams.',
      Madhhab.maliki: 'One Salam to the right.',
      Madhhab.hanbali: 'One Salam to the right.',
    },
  ),
  GuideStep(
    id: 'jan_6',
    stepNumber: 6,
    title: 'Condolence (Ta\'ziyah) & Burial Etiquette',
    pose: SalahPose.preparation,
    ruling: RulingLevel.sunnah,
    explanation:
        'Walk quietly with the funeral procession, offer the prophetic condolence to the grieving family, and say "Bismillahi wa ala millati rasulillah" when placing the deceased in the grave.',
    arabic: 'إِنَّ لِلَّهِ مَا أَخَذَ وَلَهُ مَا أَعْطَى',
    transliteration: 'Inna lillahi ma akhadha wa lahu ma a-ta.',
    translation: 'Indeed, to Allah belongs what He took and to Him belongs what He gave.',
    reference: 'Sahih al-Bukhari 1284 · Sunan Abi Dawud 3213',
  ),
];
