import '../models/salah.dart';

/// Complete 17-step authentic Salah guide with obligation labels,
/// verified Quran/Hadith references, and recognized Madhhab notes.
const List<GuideStep> kSalahSteps = [
  GuideStep(
    id: 'salah_1',
    stepNumber: 1,
    title: 'Preparation & Intention (Niyyah)',
    pose: SalahPose.preparation,
    ruling: RulingLevel.fard,
    explanation:
        'Ensure you have Wudu, your body, clothes, and prayer place are clean, your awrah is covered, and face the Qiblah (direction of the Kaaba). Make a quiet intention (Niyyah) in your heart for which prayer you are about to perform.',
    arabic: 'إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ',
    transliteration: 'Innamal-a-malu bin-niyyat',
    translation: 'Actions are judged by intentions.',
    reference: 'Sahih al-Bukhari 1',
    beginnerTip: 'Niyyah is in the heart — you do not need to say it out loud.',
  ),
  GuideStep(
    id: 'salah_2',
    stepNumber: 2,
    title: 'Standing Position (Qiyam)',
    pose: SalahPose.qiyam,
    ruling: RulingLevel.fard,
    explanation:
        'Stand upright and calm facing the Qiblah. Keep your feet comfortably apart (about shoulder width or slightly less), toes pointing toward the Qiblah, and gaze down at the spot where your forehead will touch during Sujood.',
    reference: 'Sahih al-Bukhari 1117 (sit only if unable to stand)',
    beginnerTip:
        'Keep your gaze focused downward on the place of prostration to maintain khushu (focus).',
  ),
  GuideStep(
    id: 'salah_3',
    stepNumber: 3,
    title: 'Opening Takbeer (Allahu Akbar)',
    pose: SalahPose.takbeer,
    ruling: RulingLevel.fard,
    explanation:
        'Raise both hands with palms facing the Qiblah and say "Allahu Akbar". This marks the official start of your Salah (Takbeerat al-Ihram).',
    arabic: 'اللَّهُ أَكْبَرُ',
    transliteration: 'Allahu Akbar',
    translation: 'Allah is the Greatest.',
    reference: 'Sahih al-Bukhari 735',
    madhhabNotes: {
      Madhhab.hanafi:
          'Men raise hands up to the earlobes; women raise hands up to shoulder level.',
      Madhhab.shafii:
          'Raise hands up to the shoulders or top of the ears.',
      Madhhab.maliki:
          'Raise hands up to the shoulders (Maliki often keeps hands relaxed at the sides after Takbeer).',
      Madhhab.hanbali:
          'Raise hands up to the shoulders or earlobes.',
    },
  ),
  GuideStep(
    id: 'salah_4',
    stepNumber: 4,
    title: 'Opening Supplication (Sana)',
    pose: SalahPose.handsFolded,
    ruling: RulingLevel.sunnah,
    explanation:
        'Fold your right hand over your left and recite Sana quietly right after the opening Takbeer in the first Rak\'ah.',
    arabic:
        'سُبْحَانَكَ اللَّهُمَّ وَبِحَمْدِكَ، وَتَبَارَكَ اسْمُكَ، وَتَعَالَى جَدُّكَ، وَلَا إِلَهَ غَيْرُكَ',
    transliteration:
        'Subhanakallahumma wa bihamdika, wa tabarakasmuka, wa ta-ala jadduka, wa la ilaha ghayruk.',
    translation:
        'Glory be to You, O Allah, and praise be to You. Blessed is Your Name, exalted is Your Majesty, and there is no deity worthy of worship besides You.',
    reference: 'Sunan Abi Dawud 776 · Sahih Muslim 399',
    madhhabNotes: {
      Madhhab.hanafi: 'Men place hands below the navel; women on the chest.',
      Madhhab.shafii: 'Place hands on the upper abdomen / below the chest.',
      Madhhab.maliki: 'Many Maliki scholars prefer leaving hands at the sides (sadl).',
      Madhhab.hanbali: 'Place hands below the navel or on the chest.',
    },
  ),
  GuideStep(
    id: 'salah_5',
    stepNumber: 5,
    title: "Ta'awwudh & Tasmiyah",
    pose: SalahPose.handsFolded,
    ruling: RulingLevel.sunnah,
    explanation:
        'Before reciting Surah Al-Fatihah, quietly seek refuge in Allah from Shaytan and begin in the Name of Allah.',
    arabic:
        'أَعُوذُ بِاللَّهِ مِنَ الشَّيْطَانِ الرَّجِيمِ ۝ بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
    transliteration:
        'A-udhu billahi minash-shaytanir-rajim. Bismillahir-rahmanir-rahim.',
    translation:
        'I seek refuge in Allah from the accursed Satan. In the Name of Allah, the Most Gracious, the Most Merciful.',
    reference: 'Surah An-Nahl 16:98 · Surah Al-Fatihah 1:1',
    quranSurah: 1,
    quranAyah: 1,
  ),
  GuideStep(
    id: 'salah_6',
    stepNumber: 6,
    title: 'Surah Al-Fatihah',
    pose: SalahPose.handsFolded,
    ruling: RulingLevel.fard,
    explanation:
        'Recite Surah Al-Fatihah clearly in every Rak\'ah, then say "Ameen" at the end.',
    arabic:
        'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ ۝ الرَّحْمَٰنِ الرَّحِيمِ ۝ مَالِكِ يَوْمِ الدِّينِ ۝ إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ ۝ اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ ۝ صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ',
    transliteration:
        'Alhamdu lillahi rabbil-alamin. Ar-rahmanir-rahim. Maliki yawmid-din. Iyyaka na-budu wa iyyaka nasta-in. Ihdinas-siratal-mustaqim. Siratal-ladhina an-amta alayhim, ghayril-maghdubi alayhim wa lad-dallin.',
    translation:
        'All praise is due to Allah, Lord of the worlds. The Most Gracious, the Most Merciful. Master of the Day of Judgment. You alone we worship, and You alone we ask for help. Guide us to the straight path — the path of those upon whom You have bestowed favor, not of those who have earned anger or of those who are astray.',
    reference: 'Surah Al-Fatihah 1:1–7 · Sahih al-Bukhari 756',
    quranSurah: 1,
    quranAyah: 2,
    madhhabNotes: {
      Madhhab.hanafi: 'Say "Ameen" softly.',
      Madhhab.shafii: 'Say "Ameen" aloud in loud prayers.',
      Madhhab.maliki: 'Say "Ameen" softly.',
      Madhhab.hanbali: 'Say "Ameen" aloud in loud prayers.',
    },
  ),
  GuideStep(
    id: 'salah_7',
    stepNumber: 7,
    title: 'Recite Another Surah',
    pose: SalahPose.handsFolded,
    ruling: RulingLevel.wajib,
    explanation:
        'In the first two Rak\'ahs (and in Witr/Sunnah/Nafl), recite another short Surah or at least three short verses after Al-Fatihah. Surah Al-Ikhlas is an easy starting choice for beginners.',
    arabic:
        'قُلْ هُوَ اللَّهُ أَحَدٌ ۝ اللَّهُ الصَّمَدُ ۝ لَمْ يَلِدْ وَلَمْ يُولَدْ ۝ وَلَمْ يَكُن لَّهُ كُفُوًا أَحَدٌ',
    transliteration:
        'Qul huwallahu ahad. Allahus-samad. Lam yalid wa lam yulad. Wa lam yakul-lahu kufuwan ahad.',
    translation:
        'Say: He is Allah, the One. Allah, the Eternal Refuge. He neither begets nor is born, nor is there to Him any equivalent.',
    reference: 'Surah Al-Ikhlas 112:1–4',
    quranSurah: 112,
    quranAyah: 1,
    beginnerTip: 'In the 3rd & 4th Rak\'ah of Fard prayers, recite only Al-Fatihah.',
  ),
  GuideStep(
    id: 'salah_8',
    stepNumber: 8,
    title: 'Ruku (Bowing)',
    pose: SalahPose.ruku,
    ruling: RulingLevel.fard,
    explanation:
        'Say "Allahu Akbar" and bow until your back is flat and parallel to the floor. Hold your knees firmly with spread fingers, keep your head level with your back, and recite the glorification 3 times calmly.',
    arabic: 'سُبْحَانَ رَبِّيَ الْعَظِيمِ',
    transliteration: 'Subhana rabbiyal-azim (×3)',
    translation: 'Glory be to my Lord, the Most Great.',
    reference: 'Sunan Abi Dawud 870 · Sahih Muslim 772',
    beginnerTip: 'Pause briefly in Ruku — do not rush up before your joints settle.',
  ),
  GuideStep(
    id: 'salah_9',
    stepNumber: 9,
    title: 'Standing After Ruku (Qawmah)',
    pose: SalahPose.qawmah,
    ruling: RulingLevel.fard,
    explanation:
        'Rise smoothly back to a straight standing posture while saying "Sami\'Allahu liman hamidah". Once standing still, say "Rabbana wa lakal-hamd".',
    arabic: 'سَمِعَ اللَّهُ لِمَنْ حَمِدَهُ ۝ رَبَّنَا وَلَكَ الْحَمْدُ',
    transliteration: 'Sami-Allahu liman hamidah. Rabbana wa lakal-hamd.',
    translation:
        'Allah hears those who praise Him. Our Lord, to You belongs all praise.',
    reference: 'Sahih al-Bukhari 789',
    madhhabNotes: {
      Madhhab.hanafi: 'Hands remain relaxed at the sides during Qawmah.',
      Madhhab.shafii: 'Hands are raised when rising (Raf\' al-Yadayn), then lowered.',
      Madhhab.maliki: 'Hands remain at the sides.',
      Madhhab.hanbali: 'Hands are raised when rising from Ruku.',
    },
  ),
  GuideStep(
    id: 'salah_10',
    stepNumber: 10,
    title: 'First Sujood (Prostration)',
    pose: SalahPose.sujood,
    ruling: RulingLevel.fard,
    explanation:
        'Say "Allahu Akbar" and go down into prostration on seven bones: forehead (with nose), both palms, both knees, and the toes of both feet pointing toward the Qiblah. Keep elbows lifted off the floor.',
    arabic: 'سُبْحَانَ رَبِّيَ الْأَعْلَى',
    transliteration: 'Subhana rabbiyal-a-la (×3)',
    translation: 'Glory be to my Lord, the Most High.',
    reference: 'Sahih al-Bukhari 812 · Sunan Abi Dawud 870',
    beginnerTip: 'Sujood is the closest a servant is to Allah — keep it calm and steady.',
  ),
  GuideStep(
    id: 'salah_11',
    stepNumber: 11,
    title: 'Sitting Between Two Sujoods (Jalsah)',
    pose: SalahPose.jalsah,
    ruling: RulingLevel.fard,
    explanation:
        'Say "Allahu Akbar", sit upright calmly with hands resting on your thighs near the knees, and ask Allah for forgiveness before prostrating again.',
    arabic: 'رَبِّ اغْفِرْ لِي، رَبِّ اغْفِرْ لِي',
    transliteration: 'Rabbighfir li, rabbighfir li.',
    translation: 'My Lord, forgive me. My Lord, forgive me.',
    reference: 'Sunan Abi Dawud 874 · Jami at-Tirmidhi 284',
  ),
  GuideStep(
    id: 'salah_12',
    stepNumber: 12,
    title: 'Second Sujood (Prostration)',
    pose: SalahPose.sujood,
    ruling: RulingLevel.fard,
    explanation:
        'Say "Allahu Akbar" and perform the second prostration exactly like the first, reciting "Subhana rabbiyal-a\'la" 3 times. This completes one Rak\'ah.',
    arabic: 'سُبْحَانَ رَبِّيَ الْأَعْلَى',
    transliteration: 'Subhana rabbiyal-a-la (×3)',
    translation: 'Glory be to my Lord, the Most High.',
    reference: 'Sahih al-Bukhari 812',
  ),
  GuideStep(
    id: 'salah_13',
    stepNumber: 13,
    title: "Standing for the Next Rak'ah",
    pose: SalahPose.qiyam,
    ruling: RulingLevel.fard,
    explanation:
        'Say "Allahu Akbar" and rise back to standing position to begin the next Rak\'ah. Fold your hands and begin straight from Tasmiyah & Surah Al-Fatihah (no Sana needed again).',
    arabic: 'اللَّهُ أَكْبَرُ',
    transliteration: 'Allahu Akbar',
    translation: 'Allah is the Greatest.',
    reference: 'Sahih al-Bukhari 793',
    beginnerTip: 'Sana is only recited in the 1st Rak\'ah.',
  ),
  GuideStep(
    id: 'salah_14',
    stepNumber: 14,
    title: 'Tashahhud (Attahiyyat)',
    pose: SalahPose.tashahhud,
    ruling: RulingLevel.wajib,
    explanation:
        'At the end of every 2nd Rak\'ah and the final Rak\'ah, sit calmly and recite Tashahhud. Raise the right index finger briefly when saying "La ilaha illallah".',
    arabic:
        'التَّحِيَّاتُ لِلَّهِ وَالصَّلَوَاتُ وَالطَّيِّبَاتُ، السَّلَامُ عَلَيْكَ أَيُّهَا النَّبِيُّ وَرَحْمَةُ اللَّهِ وَبَرَكَاتُهُ، السَّلَامُ عَلَيْنَا وَعَلَى عِبَادِ اللَّهِ الصَّالِحِينَ، أَشْهَدُ أَنْ لَا إِلَهَ إِلَّا اللَّهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ',
    transliteration:
        'At-tahiyyatu lillahi was-salawatu wat-tayyibat. As-salamu alayka ayyuhan-nabiyyu wa rahmatullahi wa barakatuh. As-salamu alayna wa ala ibadillahis-salihin. Ash-hadu an la ilaha illallah, wa ash-hadu anna Muhammadan abduhu wa rasuluh.',
    translation:
        'All compliments, prayers, and pure words are due to Allah. Peace be upon you, O Prophet, and the mercy of Allah and His blessings. Peace be upon us and upon the righteous servants of Allah. I bear witness that none has the right to be worshipped except Allah, and I bear witness that Muhammad is His servant and Messenger.',
    reference: 'Sahih al-Bukhari 831 · Sahih Muslim 402',
    beginnerTip: 'In 3- or 4-Rak\'ah prayers, stand up after Tashahhud in the 2nd Rak\'ah.',
  ),
  GuideStep(
    id: 'salah_15',
    stepNumber: 15,
    title: 'Durood Ibrahim',
    pose: SalahPose.tashahhud,
    ruling: RulingLevel.sunnah,
    explanation:
        'In the final sitting (after Tashahhud), send blessings upon Prophet Muhammad ﷺ and Prophet Ibrahim ﷺ.',
    arabic:
        'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ، كَمَا صَلَّيْتَ عَلَى إِبْرَاهِيمَ وَعَلَى آلِ إِبْرَاهِيمَ، إِنَّكَ حَمِيدٌ مَجِيدٌ. اللَّهُمَّ بَارِكْ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ، كَمَا بَارَكْتَ عَلَى إِبْرَاهِيمَ وَعَلَى آلِ إِبْرَاهِيمَ، إِنَّكَ حَمِيدٌ مَجِيدٌ',
    transliteration:
        'Allahumma salli ala Muhammadin wa ala ali Muhammad, kama sallayta ala Ibrahima wa ala ali Ibrahim, innaka hamidun majid. Allahumma barik ala Muhammadin wa ala ali Muhammad, kama barakta ala Ibrahima wa ala ali Ibrahim, innaka hamidun majid.',
    translation:
        'O Allah, send prayers upon Muhammad and the family of Muhammad, as You sent prayers upon Ibrahim and the family of Ibrahim; You are Praiseworthy, Glorious. O Allah, bless Muhammad and the family of Muhammad, as You blessed Ibrahim and the family of Ibrahim; You are Praiseworthy, Glorious.',
    reference: 'Sahih al-Bukhari 3370',
  ),
  GuideStep(
    id: 'salah_16',
    stepNumber: 16,
    title: 'Dua After Durood (Before Salam)',
    pose: SalahPose.tashahhud,
    ruling: RulingLevel.sunnah,
    explanation:
        'Before turning your head for Salam, recite this comprehensive prophetic supplication (or any Quranic dua like Rabbana atina).',
    arabic:
        'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنْ عَذَابِ جَهَنَّمَ، وَمِنْ عَذَابِ الْقَبْرِ، وَمِنْ فِتْنَةِ الْمَحْيَا وَالْمَمَاتِ، وَمِنْ شَرِّ فِتْنَةِ الْمَسِيحِ الدَّجَّالِ',
    transliteration:
        'Allahumma inni a-udhu bika min adhabi jahannam, wa min adhabil-qabr, wa min fitnatil-mahya wal-mamat, wa min sharri fitnatil-masihid-dajjal.',
    translation:
        'O Allah, I seek refuge in You from the punishment of Hell, the punishment of the grave, the trials of life and death, and the evil trial of the Antichrist (Dajjal).',
    reference: 'Sahih Muslim 588',
  ),
  GuideStep(
    id: 'salah_17',
    stepNumber: 17,
    title: 'Final Salam',
    pose: SalahPose.salam,
    ruling: RulingLevel.fard,
    explanation:
        'End the prayer by turning your head smoothly to the right while saying "As-salamu alaykum wa rahmatullah", then turning your head to the left and repeating it.',
    arabic: 'السَّلَامُ عَلَيْكُمْ وَرَحْمَةُ اللَّهِ',
    transliteration: 'As-salamu alaykum wa rahmatullah',
    translation: 'Peace and mercy of Allah be upon you.',
    reference: 'Sahih Muslim 582',
    beginnerTip: 'After Salam, take a moment for Istighfar (×3) and Tasbeeh Fatimah (33-33-34).',
  ),
];

/// Complete 5 daily prayers with Rak'ah breakdowns.
const List<DailyPrayerInfo> kDailyPrayers = [
  DailyPrayerInfo(
    id: 'fajr',
    name: 'Fajr',
    arabicName: 'الفجر',
    timeWindow: 'Dawn until sunrise',
    fardCount: 2,
    units: [
      RakahUnit(
        label: 'Sunnah Mu\'akkadah',
        count: 2,
        ruling: RulingLevel.sunnah,
        note: 'Strongly emphasized before Fard',
      ),
      RakahUnit(
        label: 'Fard',
        count: 2,
        ruling: RulingLevel.fard,
        note: 'Recited aloud in congregation',
      ),
    ],
    sequenceNote:
        'First pray 2 Sunnah, then 2 Fard. In both Rak\'ahs, recite Al-Fatihah and another Surah.',
    madhhabNote:
        'All four Madhhabs agree on 2 Sunnah followed by 2 Fard for Fajr.',
  ),
  DailyPrayerInfo(
    id: 'dhuhr',
    name: 'Dhuhr',
    arabicName: 'الظهر',
    timeWindow: 'After solar noon until Asr',
    fardCount: 4,
    units: [
      RakahUnit(
        label: 'Sunnah before Fard',
        count: 4,
        ruling: RulingLevel.sunnah,
        note: 'Prayed as 4 (Hanafi) or 2+2',
      ),
      RakahUnit(
        label: 'Fard',
        count: 4,
        ruling: RulingLevel.fard,
        note: 'Recited silently; extra Surah only in Rak\'ahs 1 & 2',
      ),
      RakahUnit(
        label: 'Sunnah after Fard',
        count: 2,
        ruling: RulingLevel.sunnah,
        note: 'Emphasized Sunnah',
      ),
      RakahUnit(
        label: 'Nafl (Optional)',
        count: 2,
        ruling: RulingLevel.optional,
        note: 'Extra reward if prayed',
      ),
    ],
    sequenceNote:
        'In the 4 Fard Rak\'ahs: sit for Tashahhud only after Rak\'ah 2, then rise for Rak\'ahs 3 & 4 (Al-Fatihah only). Finish with full Tashahhud, Durood, Dua, and Salam.',
    madhhabNote:
        'Hanafi emphasizes 4 Sunnah before Fard in one set; Shafi\'i/Hanbali often pray 2+2.',
  ),
  DailyPrayerInfo(
    id: 'asr',
    name: 'Asr',
    arabicName: 'العصر',
    timeWindow: 'Mid-afternoon until sunset',
    fardCount: 4,
    units: [
      RakahUnit(
        label: 'Sunnah before Fard',
        count: 4,
        ruling: RulingLevel.optional,
        note: 'Ghair Mu\'akkadah (optional)',
      ),
      RakahUnit(
        label: 'Fard',
        count: 4,
        ruling: RulingLevel.fard,
        note: 'Recited silently',
      ),
    ],
    sequenceNote:
        '4 Fard Rak\'ahs recited silently — extra Surah only in Rak\'ahs 1 & 2. Sit after Rak\'ah 2 for Tashahhud, and end after Rak\'ah 4.',
    madhhabNote:
        'Start time differs slightly: Hanafi begins at 2× shadow length; Shafi\'i/Maliki/Hanbali at 1× shadow length.',
  ),
  DailyPrayerInfo(
    id: 'maghrib',
    name: 'Maghrib',
    arabicName: 'المغرب',
    timeWindow: 'Immediately after sunset until twilight ends',
    fardCount: 3,
    units: [
      RakahUnit(
        label: 'Fard',
        count: 3,
        ruling: RulingLevel.fard,
        note: 'Rak\'ahs 1 & 2 aloud; Rak\'ah 3 silent (Al-Fatihah only)',
      ),
      RakahUnit(
        label: 'Sunnah after Fard',
        count: 2,
        ruling: RulingLevel.sunnah,
        note: 'Emphasized Sunnah',
      ),
      RakahUnit(
        label: 'Nafl (Optional)',
        count: 2,
        ruling: RulingLevel.optional,
        note: 'Optional extra prayer',
      ),
    ],
    sequenceNote:
        'In the 3 Fard Rak\'ahs: recite Al-Fatihah + Surah in 1 & 2, sit for Tashahhud after 2, stand for 3 (Al-Fatihah only), then final sitting & Salam.',
    madhhabNote: 'All four Madhhabs agree on 3 Fard followed by 2 Sunnah.',
  ),
  DailyPrayerInfo(
    id: 'isha',
    name: 'Isha',
    arabicName: 'العشاء',
    timeWindow: 'Nightfall until Fajr (best before midnight)',
    fardCount: 4,
    units: [
      RakahUnit(
        label: 'Sunnah before Fard',
        count: 4,
        ruling: RulingLevel.optional,
        note: 'Optional (Ghair Mu\'akkadah)',
      ),
      RakahUnit(
        label: 'Fard',
        count: 4,
        ruling: RulingLevel.fard,
        note: 'Rak\'ahs 1 & 2 aloud; 3 & 4 silent',
      ),
      RakahUnit(
        label: 'Sunnah after Fard',
        count: 2,
        ruling: RulingLevel.sunnah,
        note: 'Emphasized Sunnah',
      ),
      RakahUnit(
        label: 'Witr',
        count: 3,
        ruling: RulingLevel.wajib,
        note: 'Wajib (Hanafi) · Sunnah Mu\'akkadah (Shafi\'i/Maliki/Hanbali)',
      ),
    ],
    sequenceNote:
        'After 4 Fard and 2 Sunnah, pray Witr (commonly 3 Rak\'ahs). Recite Dua Qunoot in the 3rd Rak\'ah of Witr.',
    madhhabNote:
        'Hanafi prays 3 Witr connected with one Salam (like Maghrib, Qunoot before Ruku). Shafi\'i/Hanbali commonly pray 2+1 with Qunoot after Ruku.',
  ),
];

/// Authentic Step-by-Step Wudu (Ablution) guide.
const List<GuideStep> kWuduSteps = [
  GuideStep(
    id: 'wudu_1',
    stepNumber: 1,
    title: 'Intention & Bismillah',
    pose: SalahPose.wuduWash,
    ruling: RulingLevel.sunnah,
    explanation:
        'Make intention in your heart to perform Wudu for purity and say "Bismillah".',
    arabic: 'بِسْمِ اللَّهِ',
    transliteration: 'Bismillah',
    translation: 'In the Name of Allah.',
    reference: 'Sunan Abi Dawud 101',
  ),
  GuideStep(
    id: 'wudu_2',
    stepNumber: 2,
    title: 'Wash Both Hands (×3)',
    pose: SalahPose.wuduWash,
    ruling: RulingLevel.sunnah,
    explanation:
        'Wash both hands thoroughly up to the wrists three times, rubbing between the fingers.',
    reference: 'Sahih al-Bukhari 159',
  ),
  GuideStep(
    id: 'wudu_3',
    stepNumber: 3,
    title: 'Rinse Mouth & Nose (×3)',
    pose: SalahPose.wuduWash,
    ruling: RulingLevel.sunnah,
    explanation:
        'Rinse your mouth thoroughly 3 times, then gently sniff water into the nostrils and blow it out with your left hand 3 times.',
    reference: 'Sahih al-Bukhari 159',
    madhhabNotes: {
      Madhhab.hanafi: 'Rinsing mouth & nose is Fard in Ghusl, Sunnah in Wudu.',
      Madhhab.hanbali: 'Rinsing mouth & nose is obligatory in Wudu.',
    },
  ),
  GuideStep(
    id: 'wudu_4',
    stepNumber: 4,
    title: 'Wash the Face (×3)',
    pose: SalahPose.wuduWash,
    ruling: RulingLevel.fard,
    explanation:
        'Wash your entire face from hairline to chin and from ear to ear three times.',
    reference: 'Surah Al-Maida 5:6',
  ),
  GuideStep(
    id: 'wudu_5',
    stepNumber: 5,
    title: 'Wash Both Arms to Elbows (×3)',
    pose: SalahPose.wuduWash,
    ruling: RulingLevel.fard,
    explanation:
        'Wash your right arm from fingertips up to and including the elbow 3 times, then repeat on the left arm.',
    reference: 'Surah Al-Maida 5:6',
  ),
  GuideStep(
    id: 'wudu_6',
    stepNumber: 6,
    title: 'Wipe the Head (Masah) & Ears',
    pose: SalahPose.wuduWash,
    ruling: RulingLevel.fard,
    explanation:
        'With wet hands, wipe gently across your head once from front to back and back to front, then wipe inside and behind both ears.',
    reference: 'Surah Al-Maida 5:6 · Sunan Abi Dawud 123',
  ),
  GuideStep(
    id: 'wudu_7',
    stepNumber: 7,
    title: 'Wash Both Feet to Ankles (×3)',
    pose: SalahPose.wuduWash,
    ruling: RulingLevel.fard,
    explanation:
        'Wash your right foot including the ankle and between the toes 3 times, then repeat for the left foot.',
    reference: 'Surah Al-Maida 5:6 · Sahih al-Bukhari 165',
  ),
  GuideStep(
    id: 'wudu_8',
    stepNumber: 8,
    title: 'Dua After Wudu',
    pose: SalahPose.preparation,
    ruling: RulingLevel.sunnah,
    explanation: 'After finishing Wudu, recite the Shahadah.',
    arabic:
        'أَشْهَدُ أَنْ لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ',
    transliteration:
        'Ash-hadu an la ilaha illallahu wahdahu la sharika lah, wa ash-hadu anna Muhammadan abduhu wa rasuluh.',
    translation:
        'I bear witness that none has the right to be worshipped except Allah alone, without partner, and I bear witness that Muhammad is His servant and Messenger.',
    reference: 'Sahih Muslim 234',
  ),
];

/// Complete Ghusl (Ritual Bath) guide.
const List<GuideStep> kGhuslSteps = [
  GuideStep(
    id: 'ghusl_1',
    stepNumber: 1,
    title: 'Intention & Bismillah',
    pose: SalahPose.ghuslBath,
    ruling: RulingLevel.sunnah,
    explanation:
        'Make intention (Niyyah) in your heart to perform Ghusl for purification and say "Bismillah".',
    arabic: 'بِسْمِ اللَّهِ',
    transliteration: 'Bismillah',
    translation: 'In the Name of Allah.',
    reference: 'Sahih al-Bukhari 248',
  ),
  GuideStep(
    id: 'ghusl_2',
    stepNumber: 2,
    title: 'Wash Hands & Private Parts',
    pose: SalahPose.ghuslBath,
    ruling: RulingLevel.sunnah,
    explanation:
        'Wash both hands thoroughly three times, then wash the private parts and any impurity on the body.',
    reference: 'Sahih al-Bukhari 248',
  ),
  GuideStep(
    id: 'ghusl_3',
    stepNumber: 3,
    title: 'Perform Complete Wudu',
    pose: SalahPose.wuduWash,
    ruling: RulingLevel.sunnah,
    explanation:
        'Perform a complete Wudu just as you do for prayer (feet can be washed at the end if water collects).',
    reference: 'Sahih al-Bukhari 248',
  ),
  GuideStep(
    id: 'ghusl_4',
    stepNumber: 4,
    title: 'Rinse Mouth & Nose (Fard in Hanafi)',
    pose: SalahPose.ghuslBath,
    ruling: RulingLevel.fard,
    explanation:
        'Ensure water reaches the entire inside of the mouth (gargle deeply if not fasting) and inside both nostrils.',
    reference: 'Sahih al-Bukhari 248',
    madhhabNotes: {
      Madhhab.hanafi: 'Both rinsing the mouth and nose are Fard (obligatory) in Ghusl.',
      Madhhab.shafii: 'Considered Sunnah (still strongly recommended).',
    },
  ),
  GuideStep(
    id: 'ghusl_5',
    stepNumber: 5,
    title: 'Pour Water Over Entire Body',
    pose: SalahPose.ghuslBath,
    ruling: RulingLevel.fard,
    explanation:
        'Pour water over your head three times so it reaches the roots of your hair, then wash your entire right side, then your entire left side — making sure no spot on the body stays dry.',
    reference: 'Sahih al-Bukhari 248 · Sahih Muslim 316',
    beginnerTip: 'Wash skin folds, ears, navel, and under jewelry so water reaches everywhere.',
  ),
];
