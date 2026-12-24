import '../models/dua.dart';

/// Authentic Illness (Shifa), Death, Funeral (Janazah for man, woman, boy,
/// girl), Condolence (Ta'ziyah), Burial, and Graveyard supplications.
const List<DuaItem> kFuneralAndIllnessDuas = [
  DuaItem(
    id: 'fun_man',
    categoryId: 'funeral',
    title: LocalizedText(
      en: 'Janazah Dua — Deceased Muslim Man',
      romanUrdu: 'Namaz-e-Janazah (Baligh Mard ke liye)',
      ur: 'نمازِ جنازہ کی دعا (بالغ مرد کے لیے)',
      hi: 'नमाज़-ए-जनाज़ा दुआ (मर्द के लिए)',
      ar: 'دعاء الجنازة للرجل',
    ),
    arabic:
        'اللَّهُمَّ اغْفِرْ لَهُ وَارْحَمْهُ، وَعَافِهِ وَاعْفُ عَنْهُ، وَأَكْرِمْ نُزُلَهُ، وَوَسِّعْ مُدْخَلَهُ، وَاغْسِلْهُ بِالْمَاءِ وَالثَّلْجِ وَالْبَرَدِ، وَنَقِّهِ مِنَ الْخَطَايَا كَمَا نَقَّيْتَ الثَّوْبَ الْأَبْيَضَ مِنَ الدَّنَسِ، وَأَبْدِلْهُ دَارًا خَيْرًا مِنْ دَارِهِ، وَأَهْلًا خَيْرًا مِنْ أَهْلِهِ، وَزَوْجًا خَيْرًا مِنْ زَوْجِهِ، وَأَدْخِلْهُ الْجَنَّةَ، وَأَعِذْهُ مِنْ عَذَابِ الْقَبْرِ وَمِنْ عَذَابِ النَّارِ',
    transliteration:
        'Allahummaghfir lahu warhamhu, wa afihi wa-fu anhu, wa akrim nuzulahu, wa wassi mudkhalahu, waghsilhu bil-ma-i wath-thalji wal-barad, wa naqqihi minal-khataya kama naqqaytath-thawbal-abyada minad-danas, wa abdilhu daran khayram-min darihi, wa ahlan khayram-min ahlihi, wa zawjan khayram-min zawjihi, wa adkhilhul-jannah, wa a-idhhu min adhabil-qabri wa min adhabin-nar.',
    translation: LocalizedText(
      en: 'O Allah, forgive him and have mercy on him, keep him safe and pardon him. Honor his reception, widen his grave, and wash him with water, snow, and hail. Cleanse him of sins as a white garment is cleansed of dirt. Give him a home better than his home, a family better than his family, and a spouse better than his spouse. Admit him into Paradise and protect him from the torment of the grave and the Hellfire.',
      romanUrdu:
          'Aye Allah! Is (mard) ko baksh de aur is par raham farma, isse aafiyat de aur maaf kar de. Iski mehmaan-nawazi izzat wali kar, iski qabar ko wasee kar de, isse paani, barf aur olon se dho de aur gunahon se aise paak kar de jaise safed kapda mail se paak hota hai. Ise iske ghar se behtar ghar aur Jannat ata farma aur qabar o jahannum ke azaab se bacha.',
      ur: 'اے اللہ! اس (مرد) کی مغفرت فرما اور اس پر رحم فرما، اسے عافیت دے اور معاف فرما۔ اس کی مہمان نوازی عزت کے ساتھ فرما، اس کی قبر کو کشادہ فرما، اسے پانی، برف اور اولوں سے دھو دے اور اسے گناہوں سے ایسے پاک کر دے جیسے سفید کپڑا میل سے پاک کیا جاتا ہے۔ اسے اس کے گھر سے بہتر گھر عطا فرما، جنت میں داخل فرما اور قبر اور دوزخ کے عذاب سے پناہ عطا فرما۔',
      hi: 'ऐ अल्लाह! इस (मर्द) की मग़फ़िरत फ़रमा और इस पर रहम फ़रमा, इसे आफ़ियत दे और माफ़ कर दे। इसकी मेहमान-नवाज़ी इज़्ज़त से कर, इसकी क़ब्र को कुशादा कर दे, इसे पानी, बर्फ़ और ओलों से धो दे और गुनाहों से ऐसे साफ़ कर दे जैसे सफ़ेद कपड़ा मैल से साफ़ होता है। इसे जन्नत में दाख़िल कर और क़ब्र व जहन्नुम के अज़ाब से बचा।',
      ar: 'دعاء الجنازة المأثور للميت الرجل.',
    ),
    reference: 'Sahih Muslim 963',
  ),
  DuaItem(
    id: 'fun_woman',
    categoryId: 'funeral',
    title: LocalizedText(
      en: 'Janazah Dua — Deceased Muslim Woman',
      romanUrdu: 'Namaz-e-Janazah (Baligh Aurat ke liye)',
      ur: 'نمازِ جنازہ کی دعا (بالغ عورت کے لیے)',
      hi: 'नमाज़-ए-जनाज़ा दुआ (औरत के लिए)',
      ar: 'دعاء الجنازة للمرأة',
    ),
    arabic:
        'اللَّهُمَّ اغْفِرْ لَهَا وَارْحَمْهَا، وَعَافِهَا وَاعْفُ عَنْهَا، وَأَكْرِمْ نُزُلَهَا، وَوَسِّعْ مُدْخَلَهَا، وَاغْسِلْهَا بِالْمَاءِ وَالثَّلْجِ وَالْبَرَدِ، وَنَقِّهَا مِنَ الْخَطَايَا كَمَا نَقَّيْتَ الثَّوْبَ الْأَبْيَضَ مِنَ الدَّنَسِ، وَأَبْدِلْهَا دَارًا خَيْرًا مِنْ دَارِهَا، وَأَهْلًا خَيْرًا مِنْ أَهْلِهَا، وَزَوْجًا خَيْرًا مِنْ زَوْجِهَا، وَأَدْخِلْهَا الْجَنَّةَ، وَأَعِذْهَا مِنْ عَذَابِ الْقَبْرِ وَمِنْ عَذَابِ النَّارِ',
    transliteration:
        'Allahummaghfir laha warhamha, wa afiha wa-fu anha, wa akrim nuzulaha, wa wassi mudkhalaha, waghsilha bil-ma-i wath-thalji wal-barad, wa naqqiha minal-khataya kama naqqaytath-thawbal-abyada minad-danas, wa abdilha daran khayram-min dariha, wa ahlan khayram-min ahliha, wa zawjan khayram-min zawjiha, wa adkhilhal-jannah, wa a-idhha min adhabil-qabri wa min adhabin-nar.',
    translation: LocalizedText(
      en: 'O Allah, forgive her and have mercy on her, keep her safe and pardon her. Honor her reception, widen her grave, and wash her with water, snow, and hail. Cleanse her of sins as a white garment is cleansed of dirt. Give her a home better than her home, a family better than her family, and a spouse better than her spouse. Admit her into Paradise and protect her from the torment of the grave and the Hellfire.',
      romanUrdu:
          'Aye Allah! Is (aurat) ko baksh de aur is par raham farma, isse aafiyat de aur maaf kar de. Iski mehmaan-nawazi izzat wali kar, iski qabar ko wasee kar de, isse paani, barf aur olon se dho de aur gunahon se aise paak kar de jaise safed kapda mail se paak hota hai. Ise iske ghar se behtar ghar aur Jannat ata farma aur qabar o jahannum ke azaab se bacha.',
      ur: 'اے اللہ! اس (عورت) کی مغفرت فرما اور اس پر رحم فرما، اسے عافیت دے اور معاف فرما۔ اس کی مہمان نوازی عزت کے ساتھ فرما، اس کی قبر کو کشادہ فرما، اسے پانی، برف اور اولوں سے دھو دے اور اسے گناہوں سے ایسے پاک کر دے جیسے سفید کپڑا میل سے پاک کیا جاتا ہے۔ اسے اس کے گھر سے بہتر گھر عطا فرما، جنت میں داخل فرما اور قبر اور دوزخ کے عذاب سے پناہ عطا فرما۔',
      hi: 'ऐ अल्लाह! इस (औरत) की मग़फ़िरत फ़रमा और इस पर रहम फ़रमा, इसे आफ़ियत दे और माफ़ कर दे। इसकी मेहमान-नवाज़ी इज़्ज़त से कर, इसकी क़ब्र को कुशादा कर दे, इसे पानी, बर्फ़ और ओलों से धो दे और गुनाहों से ऐसे साफ़ कर दे जैसे सफ़ेद कपड़ा मैल से साफ़ होता है। इसे जन्नत में दाख़िल कर और क़ब्र व जहन्नुम के अज़ाब से बचा।',
      ar: 'دعاء الجنازة المأثور للميتة المرأة.',
    ),
    reference: 'Sahih Muslim 963 (feminine pronouns)',
  ),
  DuaItem(
    id: 'fun_boy',
    categoryId: 'funeral',
    title: LocalizedText(
      en: 'Janazah Dua — Deceased Boy',
      romanUrdu: 'Namaz-e-Janazah (Na-baligh Ladke ke liye)',
      ur: 'نمازِ جنازہ کی دعا (نابالغ لڑکے کے لیے)',
      hi: 'नमाज़-ए-जनाज़ा दुआ (बच्चे / लड़के के लिए)',
      ar: 'دعاء الجنازة للغلام',
    ),
    arabic:
        'اللَّهُمَّ اجْعَلْهُ لَنَا فَرَطًا، وَاجْعَلْهُ لَنَا أَجْرًا وَذُخْرًا، وَاجْعَلْهُ لَنَا شَافِعًا وَمُشَفَّعًا',
    transliteration:
        'Allahummaj-alhu lana farata, waj-alhu lana ajran wa dhukhra, waj-alhu lana shafi-an wa mushaffa-a.',
    translation: LocalizedText(
      en: 'O Allah, make him a forerunner for us (to Paradise), make him a reward and treasure for us, and make him an intercessor for us whose intercession is accepted.',
      romanUrdu:
          'Aye Allah! Is ladke ko hamare liye aage jaane wala, hamare liye ajar o zakheera aur qubool hone wala shifaat karne wala bana de.',
      ur: 'اے اللہ! اسے ہمارے لیے پیش رو، اجر و ذخیرہ اور ایسا شفاعت کرنے والا بنا دے جس کی شفاعت قبول ہو۔',
      hi: 'ऐ अल्लाह! इस बच्चे को हमारे लिए आगे जाने वाला, अज्र व ज़ख़ीरा और क़बूल होने वाला सिफ़ारिश करने वाला बना दे।',
      ar: 'اللهم اجعله فرطاً وذخراً وشافعاً مشفعاً لوالديه.',
    ),
    reference: 'Sunan Abi Dawud · Al-Adhkar (An-Nawawi)',
  ),
  DuaItem(
    id: 'fun_girl',
    categoryId: 'funeral',
    title: LocalizedText(
      en: 'Janazah Dua — Deceased Girl',
      romanUrdu: 'Namaz-e-Janazah (Na-baligh Ladki ke liye)',
      ur: 'نمازِ جنازہ کی دعا (نابالغ لڑکی کے لیے)',
      hi: 'नमाज़-ए-जनाज़ा दुआ (बच्ची / लड़की के लिए)',
      ar: 'دعاء الجنازة للجارية',
    ),
    arabic:
        'اللَّهُمَّ اجْعَلْهَا لَنَا فَرَطًا، وَاجْعَلْهَا لَنَا أَجْرًا وَذُخْرًا، وَاجْعَلْهَا لَنَا شَافِعَةً وَمُشَفَّعَةً',
    transliteration:
        'Allahummaj-alha lana farata, waj-alha lana ajran wa dhukhra, waj-alha lana shafi-atan wa mushaffa-ah.',
    translation: LocalizedText(
      en: 'O Allah, make her a forerunner for us (to Paradise), make her a reward and treasure for us, and make her an intercessor for us whose intercession is accepted.',
      romanUrdu:
          'Aye Allah! Is ladki ko hamare liye aage jaane wali, hamare liye ajar o zakheera aur qubool hone wali shifaat karne wali bana de.',
      ur: 'اے اللہ! اسے ہمارے لیے پیش رو، اجر و ذخیرہ اور ایسی شفاعت کرنے والی بنا دے جس کی شفاعت قبول ہو۔',
      hi: 'ऐ अल्लाह! इस बच्ची को हमारे लिए आगे जाने वाली, अज्र व ज़ख़ीरा और क़बूल होने वाली सिफ़ारिश करने वाली बना दे।',
      ar: 'اللهم اجعلها فرطاً وذخراً وشافعة مشفعة لوالديها.',
    ),
    reference: 'Sunan Abi Dawud · Al-Adhkar (feminine form)',
  ),
  DuaItem(
    id: 'fun_general',
    categoryId: 'funeral',
    title: LocalizedText(
      en: 'General Janazah Dua (All Believers)',
      romanUrdu: 'Tamam Zinda aur Murda Momineen ke liye',
      ur: 'تمام زندہ اور فوت شدہ مومنوں کے لیے دعا',
      hi: 'सभी ज़िंदा और फ़ौत हुए मोमिनों के लिए दुआ',
      ar: 'الدعاء العام في الجنازة',
    ),
    arabic:
        'اللَّهُمَّ اغْفِرْ لِحَيِّنَا وَمَيِّتِنَا، وَشَاهِدِنَا وَغَائِبِنَا، وَصَغِيرِنَا وَكَبِيرِنَا، وَذَكَرِنَا وَأُنْثَانَا',
    transliteration:
        'Allahummaghfir li-hayyina wa mayyitina, wa shahidina wa gha-ibina, wa saghirina wa kabirina, wa dhakarina wa unthana.',
    translation: LocalizedText(
      en: 'O Allah, forgive our living and our dead, those present and those absent, our young and our old, our males and our females.',
      romanUrdu:
          'Aye Allah! Hamare zinda aur murda, hazir aur ghayab, chhote aur bade, mard aur aurat sab ki maghfirat farma.',
      ur: 'اے اللہ! ہمارے زندہ اور فوت شدہ، حاضر اور غائب، چھوٹے اور بڑے، مرد اور عورت سب کی مغفرت فرما۔',
      hi: 'ऐ अल्लाह! हमारे ज़िंदा और मरे, हाज़िर और ग़ायब, छोटे और बड़े, मर्द और औरत सबकी मग़फ़िरत फ़रमा।',
      ar: 'دعاء شامل لجميع الأحياء والأموات من المسلمين.',
    ),
    reference: 'Sunan Abi Dawud 3201 · Jami at-Tirmidhi 1024',
  ),
  DuaItem(
    id: 'fun_condolence',
    categoryId: 'funeral',
    title: LocalizedText(
      en: 'Dua of Condolence (Ta\'ziyah)',
      romanUrdu: 'Ta\'ziyat (Afsoos) karne ki dua',
      ur: 'تعزیت کی دعا',
      hi: 'ताज़ियत (अफ़सोस) की दुआ',
      ar: 'دعاء التعزية',
    ),
    arabic:
        'إِنَّ لِلَّهِ مَا أَخَذَ، وَلَهُ مَا أَعْطَى، وَكُلُّ شَيْءٍ عِنْدَهُ بِأَجَلٍ مُسَمًّى، فَلْتَصْبِرْ وَلْتَحْتَسِبْ',
    transliteration:
        'Inna lillahi ma akhadha, wa lahu ma a-ta, wa kullu shay-in indahu bi-ajalin musamma, faltasbir waltahtasib.',
    translation: LocalizedText(
      en: 'Indeed, to Allah belongs what He took and to Him belongs what He gave, and everything with Him has an appointed time; so be patient and seek reward.',
      romanUrdu:
          'Beshak Allah hi ka hai jo usne liya aur usi ka hai jo usne diya, aur har cheez ka uske paas ek muqarrar waqt hai; pas sabr karein aur ajar ki ummeed rakhein.',
      ur: 'بے شک اللہ ہی کا ہے جو اس نے لیا اور اسی کا ہے جو اس نے دیا، اور ہر چیز اس کے نزدیک ایک مقرر وقت تک ہے، پس صبر کریں اور اجر کی امید رکھیں۔',
      hi: 'बेशक अल्लाह ही का है जो उसने लिया और उसी का है जो उसने दिया, हर चीज़ का एक मुक़र्रर वक़्त है; सब्र करें और अज्र की उम्मीद रखें।',
      ar: 'لفظ التعزية الثابت عن النبي ﷺ.',
    ),
    reference: 'Sahih al-Bukhari 1284',
  ),
  DuaItem(
    id: 'fun_graveyard',
    categoryId: 'funeral',
    title: LocalizedText(
      en: 'When Entering a Graveyard',
      romanUrdu: 'Qabristan mein dakhil hone ki dua',
      ur: 'قبرستان میں داخل ہونے کی دعا',
      hi: 'क़ब्रिस्तान में दाख़िल होने की दुआ',
      ar: 'دعاء زيارة القبور',
    ),
    arabic:
        'السَّلَامُ عَلَيْكُمْ أَهْلَ الدِّيَارِ مِنَ الْمُؤْمِنِينَ وَالْمُسْلِمِينَ، وَإِنَّا إِنْ شَاءَ اللَّهُ بِكُمْ لَاحِقُونَ، نَسْأَلُ اللَّهَ لَنَا وَلَكُمُ الْعَافِيَةَ',
    transliteration:
        'As-salamu alaykum ahlad-diyari minal-mu-minina wal-muslimin, wa inna in sha-Allahu bikum lahiqun, nas-alullaha lana wa lakumul-afiyah.',
    translation: LocalizedText(
      en: 'Peace be upon you, inhabitants of these dwellings, from among the believers and Muslims. Indeed, if Allah wills, we shall join you. We ask Allah for well-being for ourselves and for you.',
      romanUrdu:
          'Aye qabristan ke momin aur musalman rehne walon! Tum par salamti ho. InshaAllah hum bhi tum se milne wale hain. Hum Allah se apne aur tumhare liye aafiyat maangte hain.',
      ur: 'اے ان گھروں کے مومن اور مسلمان باسیو! تم پر سلامتی ہو۔ بے شک ہم بھی ان شاء اللہ تم سے ملنے والے ہیں۔ ہم اللہ سے اپنے اور تمہارے لیے عافیت کا سوال کرتے ہیں۔',
      hi: 'ऐ क़ब्रिस्तान के मोमिन और मुसलमान रहने वालो! तुम पर सलामती हो। इंशाअल्लाह हम भी तुमसे मिलने वाले हैं। हम अल्लाह से अपने और तुम्हारे लिए आफ़ियत माँगते हैं।',
      ar: 'السلام والدعاء لأهل القبور بالعافية.',
    ),
    reference: 'Sahih Muslim 975',
  ),
  DuaItem(
    id: 'fun_burial',
    categoryId: 'funeral',
    title: LocalizedText(
      en: 'When Placing the Deceased in the Grave',
      romanUrdu: 'Mayyit ko qabar mein utarne ki dua',
      ur: 'میت کو قبر میں اتارنے کی دعا',
      hi: 'मय्यित को क़ब्र में उतारने की दुआ',
      ar: 'عند وضع الميت في القبر',
    ),
    arabic: 'بِسْمِ اللَّهِ وَعَلَى مِلَّةِ رَسُولِ اللَّهِ',
    transliteration: 'Bismillahi wa ala millati rasulillah.',
    translation: LocalizedText(
      en: 'In the Name of Allah and upon the path (Sunnah) of the Messenger of Allah.',
      romanUrdu: 'Allah ke naam se aur Rasoolullah ﷺ ke tareeqe par.',
      ur: 'اللہ کے نام سے اور رسول اللہ ﷺ کے طریقے پر۔',
      hi: 'अल्लाह के नाम से और रसूलुल्लाह ﷺ के तरीक़े पर।',
      ar: 'بسم الله وعلى سنة رسول الله ﷺ.',
    ),
    reference: 'Sunan Abi Dawud 3213',
  ),
  DuaItem(
    id: 'fun_loss',
    categoryId: 'funeral',
    title: LocalizedText(
      en: 'When Hearing of a Death or Calamity',
      romanUrdu: 'Kisi ke inteqal ya musibat par',
      ur: 'کسی کے انتقال یا مصیبت کی خبر پر',
      hi: 'किसी के इंतेक़ाल या मुसीबत पर',
      ar: 'الاسترجاع عند المصيبة',
    ),
    arabic:
        'إِنَّا لِلَّهِ وَإِنَّا إِلَيْهِ رَاجِعُونَ',
    transliteration: 'Inna lillahi wa inna ilayhi raji-un.',
    translation: LocalizedText(
      en: 'Indeed, we belong to Allah, and indeed to Him we will return.',
      romanUrdu: 'Beshak hum Allah ke hain aur beshak hamein usi ki taraf laut kar jaana hai.',
      ur: 'بے شک ہم اللہ ہی کے ہیں اور ہم اسی کی طرف لوٹ کر جانے والے ہیں۔',
      hi: 'बेशक हम अल्लाह ही के हैं और उसी की तरफ़ लौट कर जाने वाले हैं।',
      ar: 'الاسترجاع عند نزول المصيبة.',
    ),
    reference: 'Surah Al-Baqarah 2:156',
    quranSurah: 2,
    quranAyah: 156,
  ),
  DuaItem(
    id: 'fun_shifa1',
    categoryId: 'funeral',
    title: LocalizedText(
      en: 'Dua for Healing the Sick (Shifa)',
      romanUrdu: 'Bimari door karne aur shifa ki dua',
      ur: 'شفا کی مسنون دعا',
      hi: 'बीमारी दूर करने और शिफ़ा की दुआ',
      ar: 'اللهم رب الناس أذهب البأس',
    ),
    arabic:
        'اللَّهُمَّ رَبَّ النَّاسِ، أَذْهِبِ الْبَأْسَ، اشْفِهِ وَأَنْتَ الشَّافِي، لَا شِفَاءَ إِلَّا شِفَاؤُكَ، شِفَاءً لَا يُغَادِرُ سَقَمًا',
    transliteration:
        'Allahumma rabban-nas, adh-hibil-ba-sa, ishfi wa antash-shafi, la shifa-a illa shifa-uka, shifa-an la yughadiru saqama.',
    translation: LocalizedText(
      en: 'O Allah, Lord of mankind, remove the illness and cure (him/her), for You are the Healer. There is no cure except Your cure — a cure that leaves no illness behind.',
      romanUrdu:
          'Aye Allah, logon ke Rabb! Takleef door kar de aur shifa ata farma, tu hi shifa dene wala hai. Teri shifa ke siwa koi shifa nahi, aisi shifa de jo koi bimari na chhode.',
      ur: 'اے اللہ! لوگوں کے رب، تکلیف دور فرما اور شفا عطا فرما، تو ہی شفا دینے والا ہے، تیری شفا کے سوا کوئی شفا نہیں، ایسی شفا دے جو کوئی بیماری باقی نہ چھوڑے۔',
      hi: 'ऐ अल्लाह, लोगों के रब! तकलीफ़ दूर कर और शिफ़ा अता फ़रमा, तू ही शिफ़ा देने वाला है, ऐसी शिफ़ा दे जो कोई बीमारी बाकी न छोड़े।',
      ar: 'دعاء طلب الشفاء التام للمريض.',
    ),
    reference: 'Sahih al-Bukhari 5743',
  ),
  DuaItem(
    id: 'fun_shifa2',
    categoryId: 'funeral',
    title: LocalizedText(
      en: 'Asking Allah 7× to Heal a Sick Person',
      romanUrdu: 'Bimar ki shifa ke liye (7 baar)',
      ur: 'مریض کی شفا کے لیے سات مرتبہ',
      hi: 'बीमार की शिफ़ा के लिए (7 बार)',
      ar: 'أسأل الله العظيم أن يشفيك',
    ),
    arabic:
        'أَسْأَلُ اللَّهَ الْعَظِيمَ رَبَّ الْعَرْشِ الْعَظِيمِ أَنْ يَشْفِيَكَ',
    transliteration:
        'As-alullahal-azima rabbal-arshil-azimi an yashfiyak.',
    translation: LocalizedText(
      en: 'I ask Allah the Almighty, Lord of the Mighty Throne, to heal you.',
      romanUrdu:
          'Main azmat wale Allah se, jo Arsh-e-Azeem ka Rabb hai, dua karta hoon ke woh tujhe shifa ata farmaye.',
      ur: 'میں عظمت والے اللہ سے، جو عرشِ عظیم کا رب ہے، دعا کرتا ہوں کہ وہ تمہیں شفا عطا فرمائے۔',
      hi: 'मैं अज़मत वाले अल्लाह से, जो अर्श-ए-अज़ीम का रब है, दुआ करता हूँ कि वह तुम्हें शिफ़ा दे।',
      ar: 'دعاء يُقال عند المريض سبع مرات.',
    ),
    reference: 'Sunan Abi Dawud 3106',
    repeatCount: 7,
  ),
  DuaItem(
    id: 'fun_pain',
    categoryId: 'funeral',
    title: LocalizedText(
      en: 'When Feeling Pain in the Body',
      romanUrdu: 'Jism mein dard ke waqt ki dua',
      ur: 'جسم میں درد کے وقت کی دعا',
      hi: 'बदन में दर्द होने पर दुआ',
      ar: 'دعاء وضع اليد على موضع الألم',
    ),
    arabic:
        'أَعُوذُ بِاللَّهِ وَقُدْرَتِهِ مِنْ شَرِّ مَا أَجِدُ وَأُحَاذِرُ',
    transliteration:
        'A-udhu billahi wa qudratihi min sharri ma ajidu wa uhadhir.',
    translation: LocalizedText(
      en: 'I seek refuge in Allah and His power from the evil of what I feel and fear.',
      romanUrdu:
          'Main Allah aur uski qudrat ki panah maangta hoon us takleef ke shar se jo main mehsoos karta hoon aur jis se darta hoon.',
      ur: 'میں اللہ اور اس کی قدرت کی پناہ مانگتا ہوں اس تکلیف کے شر سے جو میں محسوس کرتا ہوں اور جس سے اندیشہ ہے۔',
      hi: 'मैं अल्लाह और उसकी क़ुदरत की पनाह माँगता हूँ उस दर्द की बुराई से जो मैं महसूस करता हूँ और जिससे डरता हूँ।',
      ar: 'يُقال بسم الله ثلاثاً ثم هذا الدعاء سبع مرات.',
    ),
    reference: 'Sahih Muslim 2202',
    repeatCount: 7,
  ),
];
