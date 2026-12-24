import '../models/dua.dart';
import 'duas_extra_data.dart';
import 'funeral_duas_data.dart';
import 'quranic_duas_data.dart';

const List<DuaItem> _kCoreDailyDuas = [
  // ── MORNING ────────────────────────────────────────────────────────────────
  DuaItem(
    id: 'morning_1',
    categoryId: 'morning',
    title: LocalizedText(
      en: 'Entering the Morning',
      romanUrdu: 'Subah hone ki dua',
      ur: 'صبح کے وقت کی دعا',
      hi: 'सुबह होने की दुआ',
      ar: 'دعاء الإصباح',
    ),
    arabic:
        'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ',
    transliteration:
        'Asbahna wa asbahal-mulku lillah, walhamdu lillah, la ilaha illallahu wahdahu la sharika lah, lahul-mulku wa lahul-hamdu wa huwa ala kulli shay-in qadir.',
    translation: LocalizedText(
      en: 'We have reached the morning and at this very time all sovereignty belongs to Allah, and all praise is for Allah. None has the right to be worshipped except Allah alone, without partner; to Him belongs all sovereignty and praise, and He is over all things omnipotent.',
      romanUrdu:
          'Hum ne subah ki aur Allah ki saari badshahi ne bhi subah ki. Tamam tareefein Allah ke liye hain. Allah ke siwa koi ibadat ke laiq nahi, woh akela hai, uska koi shareek nahi; usi ke liye badshahi aur tareef hai aur woh har cheez par qudrat rakhta hai.',
      ur: 'ہم نے صبح کی اور اللہ کی بادشاہی نے صبح کی، اور تمام تعریفیں اللہ ہی کے لیے ہیں۔ اللہ کے سوا کوئی معبود نہیں، وہ اکیلا ہے، اس کا کوئی شریک نہیں، اسی کے لیے بادشاہی اور اسی کے لیے تعریف ہے اور وہ ہر چیز پر قادر ہے۔',
      hi: 'हमने सुबह की और अल्लाह की सारी बादशाही ने भी सुबह की। तमाम तारीफ़ें अल्लाह के लिए हैं। अल्लाह के सिवा कोई माबूद नहीं, वह अकेला है, उसका कोई शरीक नहीं; उसी के लिए बादशाही और तारीफ़ है और वह हर चीज़ पर क़ादिर है।',
      ar: 'أصبحنا وأصبح الملك لله وحده، والحمد له، لا إله إلا الله وحده لا شريك له، له الملك والحمد وهو على كل شيء قدير.',
    ),
    reference: 'Sahih Muslim 2723',
  ),
  DuaItem(
    id: 'morning_2',
    categoryId: 'morning',
    title: LocalizedText(
      en: 'Beneficial Knowledge & Provision',
      romanUrdu: 'Ilm, Rizq aur Amal ki dua',
      ur: 'علمِ نافع اور رزقِ حلال کی دعا',
      hi: 'इल्म, रिज़्क़ और अमल की दुआ',
      ar: 'سؤال العلم النافع والرزق الطيب',
    ),
    arabic:
        'اللَّهُمَّ إِنِّي أَسْأَلُكَ عِلْمًا نَافِعًا، وَرِزْقًا طَيِّبًا، وَعَمَلًا مُتَقَبَّلًا',
    transliteration:
        'Allahumma inni as-aluka ilman nafi-an, wa rizqan tayyiban, wa amalan mutaqabbalan.',
    translation: LocalizedText(
      en: 'O Allah, indeed I ask You for beneficial knowledge, goodly provision, and deeds that are accepted.',
      romanUrdu:
          'Aye Allah! Main tujh se faida mand ilm, paak rizq aur qubool hone wale amal ka sawal karta hoon.',
      ur: 'اے اللہ! بے شک میں تجھ سے نفع بخش علم، پاکیزہ رزق اور مقبول عمل کا سوال کرتا ہوں۔',
      hi: 'ऐ अल्लाह! मैं तुझसे फ़ायदेमंद इल्म, पाकीज़ा रिज़्क़ और क़बूल होने वाले अमल का सवाल करता हूँ।',
      ar: 'اللهم ارزقني علماً نافعاً، ورزقاً حلالاً طيباً، وعملاً صالحاً مقبولاً.',
    ),
    reference: 'Sunan Ibn Majah 925',
  ),
  DuaItem(
    id: 'morning_3',
    categoryId: 'morning',
    title: LocalizedText(
      en: 'Protection in the Name of Allah',
      romanUrdu: 'Har nuqsan se hifazat ki dua',
      ur: 'ہر نقصان سے حفاظت کی دعا',
      hi: 'हर नुक़सान से हिफ़ाज़त की दुआ',
      ar: 'بسم الله الذي لا يضر مع اسمه شيء',
    ),
    arabic:
        'بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ',
    transliteration:
        'Bismillahil-ladhi la yadurru ma-asmihi shay-un fil-ardi wa la fis-sama-i wa huwas-sami-ul-alim.',
    translation: LocalizedText(
      en: 'In the Name of Allah, with whose Name nothing can harm on earth or in heaven, and He is the All-Hearing, the All-Knowing.',
      romanUrdu:
          'Allah ke naam se jis ke naam ke saath zameen aur aasmaan ki koi cheez nuqsan nahi pahuncha sakti, aur woh khoob sunne wala, khoob jaanne wala hai.',
      ur: 'اللہ کے نام سے جس کے نام کی برکت سے زمین و آسمان کی کوئی چیز نقصان نہیں پہنچا سکتی، اور وہ خوب سننے والا، سب جاننے والا ہے۔',
      hi: 'अल्लाह के नाम से जिसके नाम के साथ ज़मीन और आसमान की कोई चीज़ नुक़सान नहीं पहुँचा सकती, और वह सुनने वाला, जानने वाला है।',
      ar: 'أتحصن باسم الله الذي لا يضر معه شيء في الأرض ولا في السماء.',
    ),
    reference: 'Sunan Abi Dawud 5088',
    repeatCount: 3,
  ),
  DuaItem(
    id: 'morning_4',
    categoryId: 'morning',
    title: LocalizedText(
      en: 'Seeking Ease & Well-Being',
      romanUrdu: 'Aafiyat ki dua',
      ur: 'عافیت اور سلامتی کی دعا',
      hi: 'आफ़ियत की दुआ',
      ar: 'دعاء العافية',
    ),
    arabic:
        'اللَّهُمَّ عَافِنِي فِي بَدَنِي، اللَّهُمَّ عَافِنِي فِي سَمْعِي، اللَّهُمَّ عَافِنِي فِي بَصَرِي، لَا إِلَهَ إِلَّا أَنْتَ',
    transliteration:
        'Allahumma afini fi badani, Allahumma afini fi sam-i, Allahumma afini fi basari, la ilaha illa ant.',
    translation: LocalizedText(
      en: 'O Allah, grant me well-being in my body, O Allah, grant me well-being in my hearing, O Allah, grant me well-being in my sight. There is no deity worthy of worship except You.',
      romanUrdu:
          'Aye Allah, mere jism ko aafiyat de, mere kaanon ko aafiyat de, meri aankhon ko aafiyat de. Tere siwa koi maabood nahi.',
      ur: 'اے اللہ! میرے بدن میں عافیت عطا فرما، میری سماعت میں عافیت عطا فرما، میری بصارت میں عافیت عطا فرما، تیرے سوا کوئی معبود نہیں۔',
      hi: 'ऐ अल्लाह! मेरे बदन, मेरे कानों और मेरी आँखों में आफ़ियत अता फ़रमा। तेरे सिवा कोई माबूद नहीं।',
      ar: 'اللهم امنحني العافية في جسدي وسمعي وبصري، لا إله إلا أنت.',
    ),
    reference: 'Sunan Abi Dawud 5090',
    repeatCount: 3,
  ),

  // ── EVENING ────────────────────────────────────────────────────────────────
  DuaItem(
    id: 'evening_1',
    categoryId: 'evening',
    title: LocalizedText(
      en: 'Entering the Evening',
      romanUrdu: 'Shaam hone ki dua',
      ur: 'شام کے وقت کی دعا',
      hi: 'शाम होने की दुआ',
      ar: 'دعاء الإمساء',
    ),
    arabic:
        'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ',
    transliteration:
        'Amsayna wa amsal-mulku lillah, walhamdu lillah, la ilaha illallahu wahdahu la sharika lah, lahul-mulku wa lahul-hamdu wa huwa ala kulli shay-in qadir.',
    translation: LocalizedText(
      en: 'We have reached the evening and at this very time all sovereignty belongs to Allah, and all praise is for Allah. None has the right to be worshipped except Allah alone, without partner; to Him belongs all sovereignty and praise, and He is over all things omnipotent.',
      romanUrdu:
          'Hum ne shaam ki aur Allah ki saari badshahi ne bhi shaam ki. Tamam tareefein Allah ke liye hain. Uske siwa koi ibadat ke laiq nahi, woh akela hai, usi ki badshahi aur tareef hai.',
      ur: 'ہم نے شام کی اور اللہ کی بادشاہی نے شام کی، اور تمام تعریفیں اللہ ہی کے لیے ہیں۔ اللہ کے سوا کوئی معبود نہیں، وہ اکیلا ہے، اسی کی بادشاہی اور تعریف ہے اور وہ ہر چیز پر قادر ہے۔',
      hi: 'हमने शाम की और अल्लाह की सारी बादशाही ने भी शाम की। तमाम तारीफ़ें अल्लाह के लिए हैं। उसके सिवा कोई माबूद नहीं, वह अकेला है और हर चीज़ पर क़ादिर है।',
      ar: 'أمسينا وأمسى الملك لله وحده، والحمد له، لا إله إلا الله وحده لا شريك له.',
    ),
    reference: 'Sahih Muslim 2723',
  ),
  DuaItem(
    id: 'evening_2',
    categoryId: 'evening',
    title: LocalizedText(
      en: 'Contentment with Islam',
      romanUrdu: 'Allah aur Islam par raazi rehne ki dua',
      ur: 'رضیت باللہ رباً',
      hi: 'इस्लाम पर राज़ी रहने की दुआ',
      ar: 'الرضا بالله رباً',
    ),
    arabic:
        'رَضِيتُ بِاللَّهِ رَبًّا، وَبِالْإِسْلَامِ دِينًا، وَبِمُحَمَّدٍ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ نَبِيًّا',
    transliteration:
        'Raditu billahi rabban, wa bil-islami dinan, wa bi-Muhammadin sallallahu alayhi wa sallama nabiyyan.',
    translation: LocalizedText(
      en: 'I am pleased with Allah as my Lord, with Islam as my religion, and with Muhammad (peace be upon him) as my Prophet.',
      romanUrdu:
          'Main Allah ke Rabb hone par, Islam ke deen hone par, aur Muhammad ﷺ ke Nabi hone par raazi hoon.',
      ur: 'میں اللہ کے رب ہونے، اسلام کے دین ہونے اور محمد ﷺ کے نبی ہونے پر راضی ہوں۔',
      hi: 'मैं अल्लाह के रब होने, इस्लाम के दीन होने और मुहम्मद ﷺ के नबी होने पर राज़ी हूँ।',
      ar: 'رضيت بالله رباً وبالإسلام ديناً وبمحمد ﷺ نبياً ورسولاً.',
    ),
    reference: 'Sunan Abi Dawud 5072',
    repeatCount: 3,
  ),
  DuaItem(
    id: 'evening_3',
    categoryId: 'evening',
    quranSurah: 9,
    quranAyah: 129,
    title: LocalizedText(
      en: 'Sufficiency in Allah',
      romanUrdu: 'Hasbiyallahu la ilaha illa huwa',
      ur: 'حسبی اللہ لا إله إلا هو',
      hi: 'अल्लाह काफ़ी है की दुआ',
      ar: 'حسبي الله لا إله إلا هو',
    ),
    arabic:
        'حَسْبِيَ اللَّهُ لَا إِلَهَ إِلَّا هُوَ عَلَيْهِ تَوَكَّلْتُ وَهُوَ رَبُّ الْعَرْشِ الْعَظِيمِ',
    transliteration:
        'Hasbiyallahu la ilaha illa huwa alayhi tawakkaltu wa huwa rabbul-arshil-azim.',
    translation: LocalizedText(
      en: 'Allah is sufficient for me; there is no deity except Him. Upon Him I have relied, and He is the Lord of the Great Throne.',
      romanUrdu:
          'Mere liye Allah kaafi hai, uske siwa koi maabood nahi, usi par maine bharosa kiya aur woh Arsh-e-Azeem ka Rabb hai.',
      ur: 'میرے لیے اللہ کافی ہے، اس کے سوا کوئی معبود نہیں، اسی پر میں نے بھروسہ کیا اور وہ عرشِ عظیم کا رب ہے۔',
      hi: 'मेरे लिए अल्लाह काफ़ी है, उसके सिवा कोई माबूद नहीं, उसी पर मैंने भरोसा किया और वह अर्श-ए-अज़ीम का रब है।',
      ar: 'يكفيني الله، لا معبود بحق إلا هو، عليه توكلت وهو رب العرش العظيم.',
    ),
    reference: 'Surah At-Tawbah 9:129 · Sunan Abi Dawud 5081',
    repeatCount: 7,
  ),

  // ── NIGHT & SLEEP ──────────────────────────────────────────────────────────
  DuaItem(
    id: 'sleep_1',
    categoryId: 'sleep',
    title: LocalizedText(
      en: 'Before Sleeping',
      romanUrdu: 'Sone ki dua',
      ur: 'سونے سے پہلے کی دعا',
      hi: 'सोने से पहले की दुआ',
      ar: 'دعاء قبل النوم',
    ),
    arabic: 'اللَّهُمَّ بِاسْمِكَ أَمُوتُ وَأَحْيَا',
    transliteration: 'Allahumma bismika amutu wa ahya.',
    translation: LocalizedText(
      en: 'O Allah, in Your Name I die and I live.',
      romanUrdu: 'Aye Allah, tere hi naam ke saath main marta (sota) hoon aur jeeta (jaagta) hoon.',
      ur: 'اے اللہ! تیرے ہی نام کے ساتھ میں مرتا اور جیتا ہوں۔',
      hi: 'ऐ अल्लाह! तेरे ही नाम के साथ मैं मरता (सोता) हूँ और जीता (जागता) हूँ।',
      ar: 'اللهم باسمك أنام وأستيقظ.',
    ),
    reference: 'Sahih al-Bukhari 6324',
  ),
  DuaItem(
    id: 'sleep_2',
    categoryId: 'sleep',
    title: LocalizedText(
      en: 'Upon Waking Up',
      romanUrdu: 'Neend se jaagne ki dua',
      ur: 'بیدار ہونے کی دعا',
      hi: 'नींद से जागने की दुआ',
      ar: 'دعاء الاستيقاظ',
    ),
    arabic:
        'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ',
    transliteration:
        'Alhamdulillahil-ladhi ahyana ba-da ma amatana wa ilayhin-nushur.',
    translation: LocalizedText(
      en: 'All praise is for Allah who gave us life after having taken it from us, and unto Him is the resurrection.',
      romanUrdu:
          'Tamam tareefein us Allah ke liye hain jisne hamein marne (sone) ke baad zinda kiya aur usi ki taraf lautna hai.',
      ur: 'تمام تعریفیں اللہ کے لیے ہیں جس نے ہمیں موت دینے کے بعد زندگی بخشی اور اسی کی طرف لوٹ کر جانا ہے۔',
      hi: 'तमाम तारीफ़ें अल्लाह के लिए हैं जिसने हमें सोने के बाद फिर से ज़िंदा किया और उसी की तरफ़ लौटना है।',
      ar: 'الحمد لله الذي أحيانا بعد نومنا وإليه البعث والنشور.',
    ),
    reference: 'Sahih al-Bukhari 6324',
  ),
  DuaItem(
    id: 'sleep_3',
    categoryId: 'sleep',
    title: LocalizedText(
      en: 'Protection Through the Night',
      romanUrdu: 'Raat ko hifazat ki dua',
      ur: 'سوتے وقت حفاظت کی دعا',
      hi: 'सोते वक़्त हिफ़ाज़त की दुआ',
      ar: 'باسمك ربي وضعت جنبي',
    ),
    arabic:
        'بِاسْمِكَ رَبِّي وَضَعْتُ جَنْبِي، وَبِكَ أَرْفَعُهُ، فَإِنْ أَمْسَكْتَ نَفْسِي فَارْحَمْهَا، وَإِنْ أَرْسَلْتَهَا فَاحْفَظْهَا بِمَا تَحْفَظُ بِهِ عِبَادَكَ الصَّالِحِينَ',
    transliteration:
        'Bismika rabbi wada-tu janbi, wa bika arfa-uhu, fa in amsakta nafsi farhamha, wa in arsaltaha fahfazha bima tahfazu bihi ibadakas-salihin.',
    translation: LocalizedText(
      en: 'In Your Name, my Lord, I lie down, and in Your Name I rise. If You hold my soul, have mercy upon it; and if You release it, protect it as You protect Your righteous servants.',
      romanUrdu:
          'Aye mere Rabb, tere naam se maine apna pehlu rakha aur tere hi naam se uthaunga. Agar meri jaan rok le to us par raham farma, aur agar chhod de to uski hifazat farma jaise tu apne nek bandon ki karta hai.',
      ur: 'تیرے نام کے ساتھ اے میرے رب! میں نے اپنا پہلو رکھا اور تیرے ہی نام سے اسے اٹھاؤں گا۔ پس اگر تو میری روح کو روک لے تو اس پر رحم فرما، اور اگر اسے چھوڑ دے تو اس کی ویسی ہی حفاظت فرما جیسے اپنے نیک بندوں کی کرتا ہے۔',
      hi: 'तेरे नाम से ऐ मेरे रब मैंने अपना पहलू रखा और तेरे ही नाम से उठाऊँगा। अगर तू मेरी रूह रोक ले तो उस पर रहम फ़रमा, और अगर छोड़ दे तो उसकी हिफ़ाज़त फ़रमा।',
      ar: 'باسمك ربي أنام وبك أستيقظ، فارحم نفسي إن قبضتها واحفظها إن أرسلتها.',
    ),
    reference: 'Sahih al-Bukhari 6320',
  ),

  // ── QURANIC DUAS ───────────────────────────────────────────────────────────
  DuaItem(
    id: 'quran_1',
    categoryId: 'quranic',
    title: LocalizedText(
      en: 'Good in Both Worlds',
      romanUrdu: 'Rabbana atina fid-dunya hasanah',
      ur: 'ربنا آتنا فی الدنیا حسنۃ',
      hi: 'दुनिया और आख़िरत की भलाई',
      ar: 'ربنا آتنا في الدنيا حسنة',
    ),
    arabic:
        'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ',
    transliteration:
        'Rabbana atina fid-dunya hasanatan wa fil-akhirati hasanatan wa qina adhaban-nar.',
    translation: LocalizedText(
      en: 'Our Lord, give us in this world that which is good, and in the Hereafter that which is good, and protect us from the punishment of the Fire.',
      romanUrdu:
          'Aye hamare Rabb! Hamein duniya mein bhalai de aur aakhirat mein bhi bhalai de, aur hamein aag ke azaab se bacha le.',
      ur: 'اے ہمارے رب! ہمیں دنیا میں بھی بھلائی عطا فرما اور آخرت میں بھی بھلائی عطا فرما، اور ہمیں دوزخ کے عذاب سے بچا لے۔',
      hi: 'ऐ हमारे रब! हमें दुनिया में भी भलाई दे और आख़िरत में भी भलाई दे, और हमें आग के अज़ाब से बचा ले।',
      ar: 'اللهم هب لنا خير الدنيا والآخرة وأجرنا من عذاب النار.',
    ),
    reference: 'Surah Al-Baqarah 2:201',
  ),
  DuaItem(
    id: 'quran_2',
    categoryId: 'quranic',
    title: LocalizedText(
      en: 'Steadfastness of the Heart',
      romanUrdu: 'Hidayat par qayam rehne ki dua',
      ur: 'دلوں کی ثابت قدمی کی دعا',
      hi: 'दिल की मजबूती की दुआ',
      ar: 'ربنا لا تزغ قلوبنا',
    ),
    arabic:
        'رَبَّنَا لَا تُزِغْ قُلُوبَنَا بَعْدَ إِذْ هَدَيْتَنَا وَهَبْ لَنَا مِن لَّدُنكَ رَحْمَةً ۚ إِنَّكَ أَنتَ الْوَهَّابُ',
    transliteration:
        'Rabbana la tuzigh qulubana ba-da idh hadaytana wa hab lana mil-ladunka rahmah, innaka antal-wahhab.',
    translation: LocalizedText(
      en: 'Our Lord, let not our hearts deviate after You have guided us, and grant us from Yourself mercy. Indeed, You are the Bestower.',
      romanUrdu:
          'Aye hamare Rabb! Jab tu hamein hidayat de chuka hai to hamare dilon ko tedha na karna aur apne paas se hamein rahmat ata farma. Beshak tu bahut dene wala hai.',
      ur: 'اے ہمارے رب! اس کے بعد کہ تو نے ہمیں ہدایت دی ہمارے دلوں کو ٹیڑھا نہ کر، اور ہمیں اپنے پاس سے رحمت عطا فرما، بے شک تو بہت عطا کرنے والا ہے۔',
      hi: 'ऐ हमारे रब! हिदायत देने के बाद हमारे दिलों को टेढ़ा न करना, और हमें अपने पास से रहमत अता फ़रमा। बेशक तू बहुत देने वाला है।',
      ar: 'ربنا ثبت قلوبنا على الهداية وارزقنا رحمة من عندك يا وهاب.',
    ),
    reference: 'Surah Ali Imran 3:8',
  ),
  DuaItem(
    id: 'quran_3',
    categoryId: 'quranic',
    title: LocalizedText(
      en: 'Forgiveness & Mercy',
      romanUrdu: 'Maafi aur Rahmat ki dua',
      ur: 'مغفرت اور رحمت کی دعا',
      hi: 'माफ़ी और रहमत की दुआ',
      ar: 'ربنا اغفر لنا ذنوبنا',
    ),
    arabic:
        'رَبَّنَا إِنَّنَا آمَنَّا فَاغْفِرْ لَنَا ذُنُوبَنَا وَقِنَا عَذَابَ النَّارِ',
    transliteration:
        'Rabbana innana amanna faghfir lana dhunubana wa qina adhaban-nar.',
    translation: LocalizedText(
      en: 'Our Lord, indeed we have believed, so forgive us our sins and protect us from the punishment of the Fire.',
      romanUrdu:
          'Aye hamare Rabb! Hum imaan laaye hain, pas hamare gunah maaf farma aur hamein aag ke azaab se bacha le.',
      ur: 'اے ہمارے رب! ہم ایمان لے آئے، پس ہمارے گناہ بخش دے اور ہمیں آگ کے عذاب سے بچا لے۔',
      hi: 'ऐ हमारे रब! हम ईमान लाए, हमारे गुनाह माफ़ फ़रमा और हमें आग के अज़ाब से बचा ले।',
      ar: 'ربنا آمنا بك فاغفر لنا ذنوبنا وجنبنا عذاب النار.',
    ),
    reference: 'Surah Ali Imran 3:16',
  ),
  DuaItem(
    id: 'quran_4',
    categoryId: 'quranic',
    title: LocalizedText(
      en: 'Ease & No Burden Beyond Capacity',
      romanUrdu: 'Aasani aur taqat se zyada bojh na hone ki dua',
      ur: 'آسانی اور استطاعت کی دعا',
      hi: 'आसानी की क़ुरआनी दुआ',
      ar: 'ربنا لا تؤاخذنا إن نسينا أو أخطأنا',
    ),
    arabic:
        'رَبَّنَا لَا تُؤَاخِذْنَا إِن نَّسِينَا أَوْ أَخْطَأْنَا ۚ رَبَّنَا وَلَا تَحْمِلْ عَلَيْنَا إِصْرًا كَمَا حَمَلْتَهُ عَلَى الَّذِينَ مِن قَبْلِنَا',
    transliteration:
        'Rabbana la tu-akhidhna in nasina aw akhta-na, rabbana wa la tahmil alayna isran kama hamaltahu alal-ladhina min qablina.',
    translation: LocalizedText(
      en: 'Our Lord, do not impose blame upon us if we have forgotten or erred. Our Lord, and lay not upon us a burden like that which You laid upon those before us.',
      romanUrdu:
          'Aye hamare Rabb! Agar hum bhool jaayein ya ghalti karein to hamari pakad na farmana. Aye hamare Rabb! Hum par aisa bojh na daalna jaisa tu ne hum se pehle logon par daala tha.',
      ur: 'اے ہمارے رب! اگر ہم بھول جائیں یا خطا کر بیٹھیں تو ہماری گرفت نہ فرما۔ اے ہمارے رب! ہم پر وہ بوجھ نہ ڈال جو تو نے ہم سے پہلے لوگوں پر ڈالا تھا۔',
      hi: 'ऐ हमारे रब! अगर हम भूल जाएँ या ग़लती कर दें तो हमारी पकड़ न फ़रमाना, और हम पर भारी बोझ न डालना।',
      ar: 'ربنا اعف عنا في النسيان والخطأ ولا تثقل علينا بما لا نطيق.',
    ),
    reference: 'Surah Al-Baqarah 2:286',
  ),
  DuaItem(
    id: 'quran_5',
    categoryId: 'quranic',
    title: LocalizedText(
      en: 'Patience & Victory',
      romanUrdu: 'Sabr aur sabit qadmi ki dua',
      ur: 'صبر اور ثابت قدمی کی دعا',
      hi: 'सब्र और मज़बूती की दुआ',
      ar: 'ربنا أفرغ علينا صبراً',
    ),
    arabic:
        'رَبَّنَا أَفْرِغْ عَلَيْنَا صَبْرًا وَثَبِّتْ أَقْدَامَنَا وَانصُرْنَا عَلَى الْقَوْمِ الْكَافِرِينَ',
    transliteration:
        'Rabbana afrigh alayna sabran wa thabbit aqdamana wansurna alal-qawmil-kafirin.',
    translation: LocalizedText(
      en: 'Our Lord, pour upon us patience, plant firmly our feet, and give us victory over the disbelieving people.',
      romanUrdu:
          'Aye hamare Rabb! Hum par sabr undel de, hamare qadam jama de aur hamein kamyabi ata farma.',
      ur: 'اے ہمارے رب! ہم پر صبر نازل فرما، ہمارے قدم جما دے اور ہمیں فتح عطا فرما۔',
      hi: 'ऐ हमारे रब! हम पर सब्र नाज़िल फ़रमा, हमारे क़दम जमा दे और हमें कामयाबी अता फ़रमा।',
      ar: 'ربنا ارزقنا صبراً عظيماً وثبتنا وانصرنا.',
    ),
    reference: 'Surah Al-Baqarah 2:250',
  ),
  DuaItem(
    id: 'quran_6',
    categoryId: 'quranic',
    title: LocalizedText(
      en: 'Dua of Adam & Hawwa (AS)',
      romanUrdu: 'Nafs par zulm ki maafi ki dua',
      ur: 'توبہ و استغفار کی قرآنی دعا',
      hi: 'माफ़ी और रहम की क़ुरआनी दुआ',
      ar: 'ربنا ظلمنا أنفسنا',
    ),
    arabic:
        'رَبَّنَا ظَلَمْنَا أَنفُسَنَا وَإِن لَّمْ تَغْفِرْ لَنَا وَتَرْحَمْنَا لَنَكُونَنَّ مِنَ الْخَاسِرِينَ',
    transliteration:
        'Rabbana zalamna anfusana wa in lam taghfir lana wa tarhamna lanakunanna minal-khasirin.',
    translation: LocalizedText(
      en: 'Our Lord, we have wronged ourselves, and if You do not forgive us and have mercy upon us, we will surely be among the losers.',
      romanUrdu:
          'Aye hamare Rabb! Hum ne apni jaanon par zulm kiya, aur agar tu ne hamein maaf na kiya aur hum par raham na farmaya to hum zaroor nuqsan uthane walon mein se ho jaayenge.',
      ur: 'اے ہمارے رب! ہم نے اپنی جانوں پر ظلم کیا اور اگر تو ہمیں نہ بخشے اور ہم پر رحم نہ فرمائے تو ہم ضرور نقصان اٹھانے والوں میں سے ہو جائیں گے۔',
      hi: 'ऐ हमारे रब! हमने अपने ऊपर ज़ुल्म किया, अगर तूने हमें माफ़ न किया और रहम न फ़रमाया तो हम नुक़सान उठाने वालों में हो जाएँगे।',
      ar: 'ربنا أخطأنا بحق أنفسنا فاغفر لنا وارحمنا كي لا نخسر.',
    ),
    reference: 'Surah Al-Araf 7:23',
  ),
  DuaItem(
    id: 'quran_7',
    categoryId: 'quranic',
    title: LocalizedText(
      en: 'Dua of Prophet Ibrahim (AS)',
      romanUrdu: 'Namaz ki pabandi ki dua',
      ur: 'نماز کی پابندی کی دعا',
      hi: 'नमाज़ की पाबंदी की दुआ',
      ar: 'رب اجعلني مقيم الصلاة',
    ),
    arabic:
        'رَبِّ اجْعَلْنِي مُقِيمَ الصَّلَاةِ وَمِن ذُرِّيَّتِي ۚ رَبَّنَا وَتَقَبَّلْ دُعَاءِ',
    transliteration:
        'Rabbij-alni muqimas-salati wa min dhurriyyati, rabbana wa taqabbal du-a.',
    translation: LocalizedText(
      en: 'My Lord, make me an establisher of prayer, and from my descendants. Our Lord, and accept my supplication.',
      romanUrdu:
          'Aye mere Rabb! Mujhe aur meri aulaad ko namaz qayam karne wala bana. Aye hamare Rabb, meri dua qubool farma.',
      ur: 'اے میرے رب! مجھے اور میری اولاد کو نماز قائم کرنے والا بنا۔ اے ہمارے رب! میری دعا قبول فرما۔',
      hi: 'ऐ मेरे रब! मुझे और मेरी औलाद को नमाज़ क़ायम करने वाला बना। ऐ हमारे रब, मेरी दुआ क़बूल फ़रमा।',
      ar: 'رب اجعلني وذريتي محافظين على الصلاة وتقبل دعاءنا.',
    ),
    reference: 'Surah Ibrahim 14:40',
  ),
  DuaItem(
    id: 'quran_8',
    categoryId: 'quranic',
    title: LocalizedText(
      en: 'Dua of the Youth of the Cave',
      romanUrdu: 'Rahmat aur sahi raah ki dua',
      ur: 'رحمت اور درست رہنمائی کی دعا',
      hi: 'रहमत और सही राह की दुआ',
      ar: 'ربنا آتنا من لدنك رحمة',
    ),
    arabic:
        'رَبَّنَا آتِنَا مِن لَّدُنكَ رَحْمَةً وَهَيِّئْ لَنَا مِنْ أَمْرِنَا رَشَدًا',
    transliteration:
        'Rabbana atina mil-ladunka rahmatan wa hayyi lana min amrina rashada.',
    translation: LocalizedText(
      en: 'Our Lord, grant us from Yourself mercy and prepare for us from our affair right guidance.',
      romanUrdu:
          'Aye hamare Rabb! Hamein apne paas se rahmat ata farma aur hamare kaam mein hamare liye seedhi raah aasaan kar de.',
      ur: 'اے ہمارے رب! ہمیں اپنے پاس سے رحمت عطا فرما اور ہمارے معاملے میں بھلائی اور ہدایت کے اسباب پیدا فرما۔',
      hi: 'ऐ हमारे रब! हमें अपने पास से रहमत अता फ़रमा और हमारे काम में सही राह तैयार कर दे।',
      ar: 'ربنا هب لنا منك رحمة وسدد خطانا إلى الصواب.',
    ),
    reference: 'Surah Al-Kahf 18:10',
  ),
  DuaItem(
    id: 'quran_9',
    categoryId: 'quranic',
    title: LocalizedText(
      en: 'Dua of Prophet Musa (AS) for Need',
      romanUrdu: 'Kisi bhi zarurat ke waqt ki dua',
      ur: 'ہر حاجت کے وقت کی دعا',
      hi: 'ज़रूरत के वक़्त की दुआ',
      ar: 'رب إني لما أنزلت إلي من خير فقير',
    ),
    arabic:
        'رَبِّ إِنِّي لِمَا أَنزَلْتَ إِلَيَّ مِنْ خَيْرٍ فَقِيرٌ',
    transliteration: 'Rabbi inni lima anzalta ilayya min khayrin faqir.',
    translation: LocalizedText(
      en: 'My Lord, indeed I am in need of whatever good You would send down to me.',
      romanUrdu:
          'Aye mere Rabb! Tu jo bhi khair aur bhalai meri taraf bheje, main uska mohtaj hoon.',
      ur: 'اے میرے رب! تو جو بھی خیر میری طرف نازل فرمائے میں اس کا محتاج ہوں۔',
      hi: 'ऐ मेरे रब! तू जो भी भलाई मेरी तरफ़ भेजे, मैं उसका मोहताज हूँ।',
      ar: 'رب أنا مفتقر إلى كل خير تنزله علي.',
    ),
    reference: 'Surah Al-Qasas 28:24',
  ),

  // ── EATING & DRINKING ──────────────────────────────────────────────────────
  DuaItem(
    id: 'eating_1',
    categoryId: 'eating',
    title: LocalizedText(
      en: 'Before Eating',
      romanUrdu: 'Khana khane se pehle ki dua',
      ur: 'کھانے سے پہلے کی دعا',
      hi: 'खाना खाने से पहले की दुआ',
      ar: 'قبل الطعام',
    ),
    arabic: 'بِسْمِ اللَّهِ وَعَلَى بَرَكَةِ اللَّهِ',
    transliteration: 'Bismillahi wa ala barakatillah.',
    translation: LocalizedText(
      en: 'In the Name of Allah and with the blessings of Allah.',
      romanUrdu: 'Allah ke naam se aur Allah ki barkat par.',
      ur: 'اللہ کے نام سے اور اللہ کی برکت سے۔',
      hi: 'अल्लाह के नाम से और अल्लाह की बरकत से।',
      ar: 'أبدأ الطعام باسم الله وطلب بركته.',
    ),
    reference: 'Mustadrak · Sahih al-Bukhari 5376 (Bismillah)',
  ),
  DuaItem(
    id: 'eating_2',
    categoryId: 'eating',
    title: LocalizedText(
      en: 'If You Forget Before Eating',
      romanUrdu: 'Khana shuru karte waqt Bismillah bhool jayein',
      ur: 'اگر کھانے سے پہلے بسم اللہ بھول جائے',
      hi: 'खाना शुरू करते वक़्त बिस्मिल्लाह भूल जाएँ',
      ar: 'إذا نسي التسمية',
    ),
    arabic: 'بِسْمِ اللَّهِ أَوَّلَهُ وَآخِرَهُ',
    transliteration: 'Bismillahi awwalahu wa akhirahu.',
    translation: LocalizedText(
      en: 'In the Name of Allah at its beginning and its end.',
      romanUrdu: 'Allah ke naam se iske shuru mein bhi aur iske aakhir mein bhi.',
      ur: 'اللہ کے نام سے اس کے شروع میں اور اس کے آخر میں۔',
      hi: 'अल्लाह के नाम से इसके शुरू में भी और इसके आख़िर में भी।',
      ar: 'بسم الله في أول الطعام وآخره.',
    ),
    reference: 'Sunan Abi Dawud 3767',
  ),
  DuaItem(
    id: 'eating_3',
    categoryId: 'eating',
    title: LocalizedText(
      en: 'After Eating',
      romanUrdu: 'Khana khane ke baad ki dua',
      ur: 'کھانے کے بعد کی دعا',
      hi: 'खाना खाने के बाद की दुआ',
      ar: 'بعد الطعام',
    ),
    arabic:
        'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مُسْلِمِينَ',
    transliteration:
        'Alhamdulillahil-ladhi at-amana wa saqana wa ja-alana muslimin.',
    translation: LocalizedText(
      en: 'All praise is for Allah who fed us, gave us drink, and made us Muslims.',
      romanUrdu:
          'Tamam tareefein us Allah ke liye hain jisne hamein khilaya, pilaya aur hamein Musalman banaya.',
      ur: 'تمام تعریفیں اس اللہ کے لیے ہیں جس نے ہمیں کھلایا اور پلایا اور ہمیں مسلمان بنایا۔',
      hi: 'तमाम तारीफ़ें उस अल्लाह के लिए हैं जिसने हमें खिलाया, पिलाया और हमें मुसलमान बनाया।',
      ar: 'الحمد لله على نعمة الطعام والشراب والإسلام.',
    ),
    reference: 'Sunan Abi Dawud 3850',
  ),
  DuaItem(
    id: 'eating_4',
    categoryId: 'eating',
    title: LocalizedText(
      en: 'After Drinking Milk',
      romanUrdu: 'Doodh peene ki dua',
      ur: 'دودھ پینے کی دعا',
      hi: 'दूध पीने की दुआ',
      ar: 'عند شرب اللبن',
    ),
    arabic: 'اللَّهُمَّ بَارِكْ لَنَا فِيهِ وَزِدْنَا مِنْهُ',
    transliteration: 'Allahumma barik lana fihi wa zidna minhu.',
    translation: LocalizedText(
      en: 'O Allah, bless it for us and give us more of it.',
      romanUrdu: 'Aye Allah! Hamein ismein barkat de aur hamein isse zyada ata farma.',
      ur: 'اے اللہ! ہمارے لیے اس میں برکت عطا فرما اور ہمیں اس سے زیادہ عطا فرما۔',
      hi: 'ऐ अल्लाह! हमें इसमें बरकत दे और इससे ज़्यादा अता फ़रमा।',
      ar: 'اللهم بارك لنا في هذا اللبن وزدنا منه.',
    ),
    reference: 'Jami at-Tirmidhi 3455',
  ),
  DuaItem(
    id: 'eating_5',
    categoryId: 'eating',
    title: LocalizedText(
      en: 'For the Host Who Fed You',
      romanUrdu: 'Dawat dene wale ke liye dua',
      ur: 'میزبان کے لیے دعا',
      hi: 'मेज़बान के लिए दुआ',
      ar: 'الدعاء للمضيف',
    ),
    arabic:
        'اللَّهُمَّ بَارِكْ لَهُمْ فِيمَا رَزَقْتَهُمْ، وَاغْفِرْ لَهُمْ وَارْحَمْهُمْ',
    transliteration:
        'Allahumma barik lahum fima razaqtahum, waghfir lahum warhamhum.',
    translation: LocalizedText(
      en: 'O Allah, bless them in what You have provided for them, forgive them, and have mercy upon them.',
      romanUrdu:
          'Aye Allah! Jo kuch tu ne inhein diya hai usmein barkat de, inki maghfirat farma aur in par raham farma.',
      ur: 'اے اللہ! تو نے انہیں جو رزق دیا ہے اس میں برکت عطا فرما، انہیں بخش دے اور ان پر رحم فرما۔',
      hi: 'ऐ अल्लाह! तूने इन्हें जो रिज़्क़ दिया है उसमें बरकत दे, इन्हें माफ़ फ़रमा और रहम फ़रमा।',
      ar: 'اللهم بارك لهم في رزقهم واغفر لهم وارحمهم.',
    ),
    reference: 'Sahih Muslim 2042',
  ),

  // ── STUDY, WRITING & KNOWLEDGE ─────────────────────────────────────────────
  DuaItem(
    id: 'study_1',
    categoryId: 'study',
    quranSurah: 20,
    quranAyah: 114,
    title: LocalizedText(
      en: 'Before Studying or Writing',
      romanUrdu: 'Padhne aur likhne ki dua',
      ur: 'پڑھنے اور لکھنے کی دعا',
      hi: 'पढ़ने और लिखने की दुआ',
      ar: 'طلب زيادة العلم',
    ),
    arabic: 'رَّبِّ زِدْنِي عِلْمًا',
    transliteration: 'Rabbi zidni ilma.',
    translation: LocalizedText(
      en: 'My Lord, increase me in knowledge.',
      romanUrdu: 'Aye mere Rabb! Mere ilm mein izafa farma.',
      ur: 'اے میرے رب! میرے علم میں اضافہ فرما۔',
      hi: 'ऐ मेरे रब! मेरे इल्म में इज़ाफ़ा फ़रमा।',
      ar: 'يا رب زدني علماً نافعاً.',
    ),
    reference: 'Surah Ta-Ha 20:114',
  ),
  DuaItem(
    id: 'study_2',
    categoryId: 'study',
    quranSurah: 20,
    quranAyah: 25,
    title: LocalizedText(
      en: 'Confidence & Clarity (Dua of Musa AS)',
      romanUrdu: 'Seena khulne aur kaam aasaan hone ki dua',
      ur: 'شرحِ صدر اور آسانی کی دعا',
      hi: 'दिल खुलने और आसानी की दुआ',
      ar: 'رب اشرح لي صدري',
    ),
    arabic:
        'رَبِّ اشْرَحْ لِي صَدْرِي وَيَسِّرْ لِي أَمْرِي وَاحْلُلْ عُقْدَةً مِّن لِّسَانِي يَفْقَهُوا قَوْلِي',
    transliteration:
        'Rabbish-rah li sadri wa yassir li amri wahlul uqdatam-mil-lisani yafqahu qawli.',
    translation: LocalizedText(
      en: 'My Lord, expand for me my chest, ease for me my task, and untie the knot from my tongue that they may understand my speech.',
      romanUrdu:
          'Aye mere Rabb! Mera seena khol de, mera kaam aasaan kar de aur meri zaban ki girah khol de taake log meri baat samajh sakein.',
      ur: 'اے میرے رب! میرا سینہ کھول دے، میرا کام آسان کر دے اور میری زبان کی گرہ کھول دے تاکہ لوگ میری بات سمجھ سکیں۔',
      hi: 'ऐ मेरे रब! मेरा सीना खोल दे, मेरा काम आसान कर दे और मेरी ज़बान की गिरह खोल दे ताकि लोग मेरी बात समझ सकें।',
      ar: 'رب اشرح صدري ويسر أمري وأطلق لساني بالبيان.',
    ),
    reference: 'Surah Ta-Ha 20:25–28',
  ),
  DuaItem(
    id: 'study_3',
    categoryId: 'study',
    title: LocalizedText(
      en: 'Ease in Any Difficult Task or Exam',
      romanUrdu: 'Mushkil kaam aur imtihan aasaan hone ki dua',
      ur: 'مشکل کام اور امتحان میں آسانی کی دعا',
      hi: 'मुश्किल काम और इम्तिहान में आसानी',
      ar: 'اللهم لا سهل إلا ما جعلته سهلاً',
    ),
    arabic:
        'اللَّهُمَّ لَا سَهْلَ إِلَّا مَا جَعَلْتَهُ سَهْلًا، وَأَنْتَ تَجْعَلُ الْحَزْنَ إِذَا شِئْتَ سَهْلًا',
    transliteration:
        'Allahumma la sahla illa ma ja-altahu sahla, wa anta taj-alul-hazna idha shi-ta sahla.',
    translation: LocalizedText(
      en: 'O Allah, there is no ease except in that which You have made easy, and You make the difficulty easy if You will.',
      romanUrdu:
          'Aye Allah! Koi kaam aasaan nahi magar jise tu aasaan kar de, aur tu mushkil ko bhi jab chahe aasaan kar deta hai.',
      ur: 'اے اللہ! کوئی کام آسان نہیں مگر جسے تو آسان بنا دے، اور تو جب چاہے مشکل کو آسان بنا دیتا ہے۔',
      hi: 'ऐ अल्लाह! कोई काम आसान नहीं मगर जिसे तू आसान कर दे, और तू चाहे तो मुश्किल को आसान कर देता है।',
      ar: 'اللهم يسر كل عسير فالأمر كله بيدك.',
    ),
    reference: 'Sahih Ibn Hibban 974',
  ),
  DuaItem(
    id: 'study_4',
    categoryId: 'study',
    title: LocalizedText(
      en: 'Seeking Refuge from Useless Knowledge',
      romanUrdu: 'Be-faida ilm se panah ki dua',
      ur: 'بے فائدہ علم سے پناہ کی دعا',
      hi: 'बे-फ़ायदा इल्म से पनाह की दुआ',
      ar: 'الاستعاذة من علم لا ينفع',
    ),
    arabic:
        'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنْ عِلْمٍ لَا يَنْفَعُ، وَمِنْ قَلْبٍ لَا يَخْشَعُ، وَمِنْ نَفْسٍ لَا تَشْبَعُ، وَمِنْ دَعْوَةٍ لَا يُسْتَجَابُ لَهَا',
    transliteration:
        'Allahumma inni a-udhu bika min ilmin la yanfa, wa min qalbin la yakhsha, wa min nafsin la tashba, wa min da-watin la yustajabu laha.',
    translation: LocalizedText(
      en: 'O Allah, I seek refuge in You from knowledge that does not benefit, from a heart that is not humble, from a soul that is not satisfied, and from a supplication that is not answered.',
      romanUrdu:
          'Aye Allah! Main teri panah maangta hoon aise ilm se jo faida na de, aise dil se jismein khushu na ho, aise nafs se jo sair na ho, aur aisi dua se jo qubool na ho.',
      ur: 'اے اللہ! میں تیری پناہ مانگتا ہوں ایسے علم سے جو نفع نہ دے، ایسے دل سے جس میں خشوع نہ ہو، ایسے نفس سے جو سیر نہ ہو اور ایسی دعا سے جو قبول نہ ہو۔',
      hi: 'ऐ अल्लाह! मैं तेरी पनाह माँगता हूँ बे-फ़ायदा इल्म, बे-ख़ुशू दिल, ना-संतुष्ट नफ़्स और अनसुनी दुआ से।',
      ar: 'أعوذ بالله من علم لا نفع فيه وقلب قاسٍ ونفس غير قانعة ودعاء غير مستجاب.',
    ),
    reference: 'Sahih Muslim 2722',
  ),

  // ── HOME & DAILY ROUTINE ───────────────────────────────────────────────────
  DuaItem(
    id: 'home_1',
    categoryId: 'home',
    title: LocalizedText(
      en: 'Leaving the Home',
      romanUrdu: 'Ghar se nikalte waqt ki dua',
      ur: 'گھر سے نکلتے وقت کی دعا',
      hi: 'घर से निकलते वक़्त की दुआ',
      ar: 'عند الخروج من المنزل',
    ),
    arabic:
        'بِسْمِ اللَّهِ، تَوَكَّلْتُ عَلَى اللَّهِ، وَلَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ',
    transliteration:
        'Bismillahi, tawakkaltu alallah, wa la hawla wa la quwwata illa billah.',
    translation: LocalizedText(
      en: 'In the Name of Allah, I place my trust in Allah; there is no might nor power except with Allah.',
      romanUrdu:
          'Allah ke naam se, maine Allah par bharosa kiya, aur koi taqat ya quwwat nahi magar Allah ki madad se.',
      ur: 'اللہ کے نام سے، میں نے اللہ پر بھروسہ کیا، اور کوئی طاقت و قوت نہیں مگر اللہ کے ساتھ۔',
      hi: 'अल्लाह के नाम से, मैंने अल्लाह पर भरोसा किया, और कोई ताक़त नहीं मगर अल्लाह की तरफ़ से।',
      ar: 'أخرج من بيتي باسم الله متوكلاً عليه وحده.',
    ),
    reference: 'Sunan Abi Dawud 5095',
  ),
  DuaItem(
    id: 'home_2',
    categoryId: 'home',
    title: LocalizedText(
      en: 'Entering the Washroom',
      romanUrdu: 'Baitul khala mein dakhil hone ki dua',
      ur: 'بیت الخلا میں داخل ہونے کی دعا',
      hi: 'बैतुल ख़ला में जाने की दुआ',
      ar: 'دخول الخلاء',
    ),
    arabic:
        'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْخُبُثِ وَالْخَبَائِثِ',
    transliteration:
        'Allahumma inni a-udhu bika minal-khubuthi wal-khaba-ith.',
    translation: LocalizedText(
      en: 'O Allah, I seek refuge in You from male and female evil spirits.',
      romanUrdu: 'Aye Allah! Main khabees jinnaat (mard aur aurat) se teri panah maangta hoon.',
      ur: 'اے اللہ! میں ناپاک جنوں اور جنیات سے تیری پناہ مانگتا ہوں۔',
      hi: 'ऐ अल्लाह! मैं नापाक बुरी आत्माओं से तेरी पनाह माँगता हूँ।',
      ar: 'اللهم أعيذ نفسي بك من الشرور والخبائث.',
    ),
    reference: 'Sahih al-Bukhari 142',
  ),
  DuaItem(
    id: 'home_3',
    categoryId: 'home',
    title: LocalizedText(
      en: 'Leaving the Washroom',
      romanUrdu: 'Baitul khala se nikalne ki dua',
      ur: 'بیت الخلا سے نکلنے کی دعا',
      hi: 'बैतुल ख़ला से निकलने की दुआ',
      ar: 'الخروج من الخلاء',
    ),
    arabic: 'غُفْرَانَكَ',
    transliteration: 'Ghufranaka.',
    translation: LocalizedText(
      en: 'I seek Your forgiveness.',
      romanUrdu: 'Aye Allah, main tujh se maafi chahta hoon.',
      ur: 'اے اللہ! میں تجھ سے معافی چاہتا ہوں۔',
      hi: 'ऐ अल्लाह! मैं तुझसे माफ़ी चाहता हूँ।',
      ar: 'أطلب مغفرتك يا الله.',
    ),
    reference: 'Sunan Abi Dawud 30',
  ),
  DuaItem(
    id: 'home_4',
    categoryId: 'home',
    title: LocalizedText(
      en: 'Wearing New Clothes',
      romanUrdu: 'Naye kapde pehanne ki dua',
      ur: 'نیا لباس پہننے کی دعا',
      hi: 'नए कपड़े पहनने की दुआ',
      ar: 'لبس الثوب الجديد',
    ),
    arabic:
        'الْحَمْدُ لِلَّهِ الَّذِي كَسَانِي هَذَا وَرَزَقَنِيهِ مِنْ غَيْرِ حَوْلٍ مِنِّي وَلَا قُوَّةٍ',
    transliteration:
        'Alhamdulillahil-ladhi kasani hadha wa razaqanihi min ghayri hawlin minni wa la quwwah.',
    translation: LocalizedText(
      en: 'All praise is for Allah who clothed me with this and provided it for me without any might or power from myself.',
      romanUrdu:
          'Tamam tareefein us Allah ke liye hain jisne mujhe yeh kapda pehnaya aur baghair meri kisi taqat aur quwwat ke mujhe ata farmaya.',
      ur: 'تمام تعریفیں اللہ کے لیے ہیں جس نے مجھے یہ لباس پہنایا اور میری کسی طاقت اور قوت کے بغیر مجھے عطا فرمایا۔',
      hi: 'तमाम तारीफ़ें अल्लाह के लिए हैं जिसने मुझे यह लिबास पहनाया और मेरी किसी ताक़त के बग़ैर अता फ़रमाया।',
      ar: 'الحمد لله الذي رزقني هذا اللباس بفضله لا بقوتي.',
    ),
    reference: 'Sunan Abi Dawud 4023',
  ),

  // ── MASJID & PRAYER ────────────────────────────────────────────────────────
  DuaItem(
    id: 'masjid_1',
    categoryId: 'masjid',
    title: LocalizedText(
      en: 'Entering the Masjid',
      romanUrdu: 'Masjid mein dakhil hone ki dua',
      ur: 'مسجد میں داخل ہونے کی دعا',
      hi: 'मस्जिद में दाख़िल होने की दुआ',
      ar: 'دخول المسجد',
    ),
    arabic: 'اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ',
    transliteration: 'Allahummaf-tah li abwaba rahmatik.',
    translation: LocalizedText(
      en: 'O Allah, open for me the doors of Your mercy.',
      romanUrdu: 'Aye Allah! Mere liye apni rahmat ke darwaze khol de.',
      ur: 'اے اللہ! میرے لیے اپنی رحمت کے دروازے کھول دے۔',
      hi: 'ऐ अल्लाह! मेरे लिए अपनी रहमत के दरवाज़े खोल दे।',
      ar: 'اللهم افتح لي أبواب رحمتك وفضلك.',
    ),
    reference: 'Sahih Muslim 713',
  ),
  DuaItem(
    id: 'masjid_2',
    categoryId: 'masjid',
    title: LocalizedText(
      en: 'Leaving the Masjid',
      romanUrdu: 'Masjid se nikalne ki dua',
      ur: 'مسجد سے نکلنے کی دعا',
      hi: 'मस्जिद से निकलने की दुआ',
      ar: 'الخروج من المسجد',
    ),
    arabic: 'اللَّهُمَّ إِنِّي أَسْأَلُكَ مِنْ فَضْلِكَ',
    transliteration: 'Allahumma inni as-aluka min fadlik.',
    translation: LocalizedText(
      en: 'O Allah, I ask You from Your bounty.',
      romanUrdu: 'Aye Allah! Main tujh se tere fazl ka sawal karta hoon.',
      ur: 'اے اللہ! میں تجھ سے تیرے فضل کا سوال کرتا ہوں۔',
      hi: 'ऐ अल्लाह! मैं तुझसे तेरे फ़ज़्ल का सवाल करता हूँ।',
      ar: 'اللهم ارزقني من فضلك الواسع.',
    ),
    reference: 'Sahih Muslim 713',
  ),
  DuaItem(
    id: 'masjid_3',
    categoryId: 'masjid',
    title: LocalizedText(
      en: 'After Completing Wudu',
      romanUrdu: 'Wudu ke baad ki dua',
      ur: 'وضو کے بعد کی دعا',
      hi: 'वुज़ू के बाद की दुआ',
      ar: 'بعد الوضوء',
    ),
    arabic:
        'أَشْهَدُ أَنْ لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ',
    transliteration:
        'Ash-hadu an la ilaha illallahu wahdahu la sharika lah, wa ash-hadu anna Muhammadan abduhu wa rasuluh.',
    translation: LocalizedText(
      en: 'I bear witness that none has the right to be worshipped except Allah alone, without partner, and I bear witness that Muhammad is His servant and Messenger.',
      romanUrdu:
          'Main gawahi deta hoon ke Allah ke siwa koi ibadat ke laiq nahi, woh akela hai, uska koi shareek nahi, aur main gawahi deta hoon ke Muhammad ﷺ uske bande aur Rasool hain.',
      ur: 'میں گواہی دیتا ہوں کہ اللہ کے سوا کوئی معبود نہیں، وہ اکیلا ہے، اس کا کوئی شریک نہیں، اور میں گواہی دیتا ہوں کہ محمد ﷺ اس کے بندے اور رسول ہیں۔',
      hi: 'मैं गवाही देता हूँ कि अल्लाह के सिवा कोई माबूद नहीं, वह अकेला है, और मुहम्मद ﷺ उसके बंदे और रसूल हैं।',
      ar: 'أشهد بتوحيد الله وبرسالة نبينا محمد ﷺ.',
    ),
    reference: 'Sahih Muslim 234',
  ),

  // ── TRAVEL ─────────────────────────────────────────────────────────────────
  DuaItem(
    id: 'travel_1',
    categoryId: 'travel',
    quranSurah: 43,
    quranAyah: 13,
    title: LocalizedText(
      en: 'Boarding a Vehicle / Starting a Journey',
      romanUrdu: 'Safar aur sawari ki dua',
      ur: 'سفر اور سواری کی دعا',
      hi: 'सफ़र और सवारी की दुआ',
      ar: 'دعاء الركوب والسفر',
    ),
    arabic:
        'سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ وَإِنَّا إِلَى رَبِّنَا لَمُنقَلِبُونَ',
    transliteration:
        'Subhanal-ladhi sakhkhara lana hadha wa ma kunna lahu muqrinin, wa inna ila rabbina lamunqalibun.',
    translation: LocalizedText(
      en: 'Glory to Him who has subjected this to us, and we could never have done so ourselves. And indeed, to our Lord we will return.',
      romanUrdu:
          'Paak hai woh zaat jisne is sawari ko hamare qaabu mein kar diya, warna hum isse qaabu karne wale na the. Aur beshak hamein apne Rabb ki taraf laut kar jaana hai.',
      ur: 'پاک ہے وہ ذات جس نے اس کو ہمارے قابو میں کر دیا اور ہم اسے قابو میں لانے والے نہ تھے، اور بے شک ہم اپنے رب کی طرف لوٹ کر جانے والے ہیں۔',
      hi: 'पाक है वह ज़ात जिसने इसे हमारे क़ाबू में किया, और बेशक हमें अपने रब की तरफ़ लौट कर जाना है।',
      ar: 'تنزيه الله الذي ذلل لنا هذا المركب وإليه مرجعنا.',
    ),
    reference: 'Surah Az-Zukhruf 43:13–14 · Sahih Muslim 1342',
  ),

  // ── PARENTS & FAMILY ───────────────────────────────────────────────────────
  DuaItem(
    id: 'family_1',
    categoryId: 'family',
    quranSurah: 17,
    quranAyah: 24,
    title: LocalizedText(
      en: 'Mercy for Parents',
      romanUrdu: 'Walidain (maa baap) ke liye dua',
      ur: 'والدین کے لیے دعا',
      hi: 'माँ-बाप के लिए दुआ',
      ar: 'الدعاء للوالدين',
    ),
    arabic:
        'رَّبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا',
    transliteration: 'Rabbir-hamhuma kama rabbayani saghira.',
    translation: LocalizedText(
      en: 'My Lord, have mercy upon them as they brought me up when I was small.',
      romanUrdu:
          'Aye mere Rabb! In dono par raham farma jaise inhone mujhe bachpan mein paala.',
      ur: 'اے میرے رب! ان دونوں پر رحم فرما جیسا کہ انہوں نے مجھے بچپن میں پالا۔',
      hi: 'ऐ मेरे रब! इन दोनों पर रहम फ़रमा जैसे इन्होंने मुझे बचपन में पाला।',
      ar: 'رب ارحم والديّ كما أحسنا تربيتي في صغري.',
    ),
    reference: 'Surah Al-Isra 17:24',
  ),
  DuaItem(
    id: 'family_2',
    categoryId: 'family',
    quranSurah: 25,
    quranAyah: 74,
    title: LocalizedText(
      en: 'Righteous Spouse & Children',
      romanUrdu: 'Nek biwi bachon ke liye dua',
      ur: 'نیک شریکِ حیات اور اولاد کی دعا',
      hi: 'नेक जीवनसाथी और बच्चों की दुआ',
      ar: 'ربنا هب لنا من أزواجنا وذرياتنا قرة أعين',
    ),
    arabic:
        'رَبَّنَا هَبْ لَنَا مِنْ أَزْوَاجِنَا وَذُرِّيَّاتِنَا قُرَّةَ أَعْيُنٍ وَاجْعَلْنَا لِلْمُتَّقِينَ إِمَامًا',
    transliteration:
        'Rabbana hab lana min azwajina wa dhurriyyatina qurrata a-yunin waj-alna lil-muttaqina imama.',
    translation: LocalizedText(
      en: 'Our Lord, grant us from among our spouses and offspring comfort to our eyes, and make us an example for the righteous.',
      romanUrdu:
          'Aye hamare Rabb! Hamein hamare jodon aur aulaad se aankhon ki thandak ata farma aur hamein parhezgaaron ka imam bana de.',
      ur: 'اے ہمارے رب! ہمیں ہمارے ازواج اور اولاد سے آنکھوں کی ٹھنڈک عطا فرما اور ہمیں پرہیزگاروں کا امام بنا دے۔',
      hi: 'ऐ हमारे रब! हमें अपने जीवनसाथी और बच्चों से आँखों की ठंडक दे और हमें नेक लोगों का अगुवा बना।',
      ar: 'ربنا ارزقنا أسرة صالحة تقر بها أعيننا.',
    ),
    reference: 'Surah Al-Furqan 25:74',
  ),
  DuaItem(
    id: 'family_3',
    categoryId: 'family',
    title: LocalizedText(
      en: 'Visiting the Sick',
      romanUrdu: 'Bimar ki shifa ki dua',
      ur: 'مریض کی شفا کی دعا',
      hi: 'बीमार की शिफ़ा की दुआ',
      ar: 'الدعاء للمريض',
    ),
    arabic: 'لَا بَأْسَ طَهُورٌ إِنْ شَاءَ اللَّهُ',
    transliteration: 'La ba-sa tahurun in sha-Allah.',
    translation: LocalizedText(
      en: 'No harm; it is a purification, if Allah wills.',
      romanUrdu: 'Koi harj nahi, InshaAllah yeh (bimari) gunahon se paak karne wali hai.',
      ur: 'کوئی حرج نہیں، ان شاء اللہ یہ بیماری گناہوں سے پاکیزگی کا سبب ہے۔',
      hi: 'कोई हर्ज नहीं, इंशाअल्लाह यह बीमारी गुनाहों से पाकी का जरिया है।',
      ar: 'لا بأس عليك، كفارة وطهارة بإذن الله.',
    ),
    reference: 'Sahih al-Bukhari 3616',
  ),

  // ── FORGIVENESS ────────────────────────────────────────────────────────────
  DuaItem(
    id: 'forgiveness_1',
    categoryId: 'forgiveness',
    title: LocalizedText(
      en: 'Sayyidul Istighfar (Master Supplication)',
      romanUrdu: 'Sayyidul Istighfar',
      ur: 'سید الاستغفار',
      hi: 'सैयिदुल इस्तिग़फ़ार',
      ar: 'سيد الاستغفار',
    ),
    arabic:
        'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ، أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ، أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ وَأَبُوءُ بِذَنْبِي، فَاغْفِرْ لِي فَإِنَّهُ لَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ',
    transliteration:
        'Allahumma anta rabbi la ilaha illa ant, khalaqtani wa ana abduk, wa ana ala ahdika wa wa-dika mastata-t, a-udhu bika min sharri ma sana-t, abu-u laka bi-ni-matika alayya wa abu-u bi-dhanbi, faghfir li fa-innahu la yaghfirudh-dhunuba illa ant.',
    translation: LocalizedText(
      en: 'O Allah, You are my Lord, none has the right to be worshipped except You. You created me and I am Your servant, and I abide by Your covenant and promise as best I can. I seek refuge in You from the evil of what I have done. I acknowledge Your favor upon me and I acknowledge my sin, so forgive me, for none forgives sins except You.',
      romanUrdu:
          'Aye Allah! Tu mera Rabb hai, tere siwa koi maabood nahi. Tu ne mujhe paida kiya aur main tera banda hoon. Main apni taqat ke mutabiq tere ahad aur waade par qayam hoon. Main apne kiye hue ki burai se teri panah maangta hoon. Main teri neymath aur apne gunah ka iqrar karta hoon, pas mujhe maaf kar de kyunke tere siwa koi gunah maaf nahi karta.',
      ur: 'اے اللہ! تو میرا رب ہے، تیرے سوا کوئی معبود نہیں۔ تو نے مجھے پیدا کیا اور میں تیرا بندہ ہوں اور اپنی طاقت کے مطابق تیرے عہد اور وعدے پر قائم ہوں۔ میں اپنے کیے کی برائی سے تیری پناہ مانگتا ہوں، تیری نعمت اور اپنے گناہ کا اقرار کرتا ہوں، پس مجھے بخش دے کہ تیرے سوا کوئی گناہ معاف نہیں کرتا۔',
      hi: 'ऐ अल्लाह! तू मेरा रब है, तेरे सिवा कोई माबूद नहीं। तूने मुझे पैदा किया और मैं तेरा बंदा हूँ। मैं तेरी नेअमत और अपने गुनाह का इक़रार करता हूँ, मुझे माफ़ फ़रमा क्योंकि तेरे सिवा कोई गुनाह माफ़ नहीं करता।',
      ar: 'أفضل صيغ الاستغفار، يتضمن الإقرار بالربوبية والنعمة والذنب وطلب المغفرة.',
    ),
    reference: 'Sahih al-Bukhari 6306',
  ),
  DuaItem(
    id: 'forgiveness_2',
    categoryId: 'forgiveness',
    quranSurah: 21,
    quranAyah: 87,
    title: LocalizedText(
      en: 'Dua of Prophet Yunus (AS)',
      romanUrdu: 'Aayat-e-Kareema (Mushkil aur maafi)',
      ur: 'دعائے یونس علیہ السلام',
      hi: 'दुआ-ए-यूनुस (अलै.)',
      ar: 'لا إله إلا أنت سبحانك إني كنت من الظالمين',
    ),
    arabic:
        'لَّا إِلَهَ إِلَّا أَنتَ سُبْحَانَكَ إِنِّي كُنتُ مِنَ الظَّالِمِينَ',
    transliteration: 'La ilaha illa anta subhanaka inni kuntu minaz-zalimin.',
    translation: LocalizedText(
      en: 'There is no deity except You; exalted are You. Indeed, I have been of the wrongdoers.',
      romanUrdu:
          'Tere siwa koi maabood nahi, tu paak hai, beshak main hi zulm karne walon mein se tha.',
      ur: 'تیرے سوا کوئی معبود نہیں، تو پاک ہے، بے شک میں ہی زیادتی کرنے والوں میں سے تھا۔',
      hi: 'तेरे सिवा कोई माबूद नहीं, तू पाक है, बेशक मैं ही ज़ुल्म करने वालों में से था।',
      ar: 'لا معبود بحق سواك يا الله، أنزهك وأعترف بتقصيري.',
    ),
    reference: 'Surah Al-Anbiya 21:87',
  ),

  // ── PROTECTION & ANXIETY ───────────────────────────────────────────────────
  DuaItem(
    id: 'protection_1',
    categoryId: 'protection',
    title: LocalizedText(
      en: 'For Anxiety, Grief & Debt',
      romanUrdu: 'Pareshani, gham aur qarz se nijat ki dua',
      ur: 'غم، پریشانی اور قرض سے نجات کی دعا',
      hi: 'परेशानी, ग़म और क़र्ज़ से निजात',
      ar: 'دعاء الهم والحزن والدين',
    ),
    arabic:
        'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ وَالْحَزَنِ، وَالْعَجْزِ وَالْكَسَلِ، وَالْبُخْلِ وَالْجُبْنِ، وَضَلَعِ الدَّيْنِ وَغَلَبَةِ الرِّجَالِ',
    transliteration:
        'Allahumma inni a-udhu bika minal-hammi wal-hazan, wal-ajzi wal-kasal, wal-bukhli wal-jubn, wa dala-id-dayni wa ghalabatir-rijal.',
    translation: LocalizedText(
      en: 'O Allah, I seek refuge in You from anxiety and sorrow, weakness and laziness, miserliness and cowardice, the burden of debt, and being overpowered by people.',
      romanUrdu:
          'Aye Allah! Main pareshani aur gham, kamzori aur susti, kanjoosi aur buzdili, qarz ke bojh aur logon ke dabao se teri panah maangta hoon.',
      ur: 'اے اللہ! میں غم اور پریشانی، عاجزی اور سستی، بخل اور بزدلی، قرض کے بوجھ اور لوگوں کے غلبے سے تیری پناہ مانگتا ہوں۔',
      hi: 'ऐ अल्लाह! मैं ग़म, परेशानी, कमज़ोरी, सुस्ती, कंजूसी, बुज़दिली, क़र्ज़ के बोझ और लोगों के दबाव से तेरी पनाह माँगता हूँ।',
      ar: 'أعوذ بالله من الهم والحزن والعجز والكسل وثقل الدين.',
    ),
    reference: 'Sahih al-Bukhari 6369',
  ),
  DuaItem(
    id: 'protection_2',
    categoryId: 'protection',
    title: LocalizedText(
      en: 'Seeking Refuge with Perfect Words',
      romanUrdu: 'Kisi bhi burai se hifazat ki dua',
      ur: 'ہر شر سے پناہ کی دعا',
      hi: 'हर बुराई से हिफ़ाज़त की दुआ',
      ar: 'أعوذ بكلمات الله التامات',
    ),
    arabic:
        'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ',
    transliteration: 'A-udhu bi-kalimatillahit-tammati min sharri ma khalaq.',
    translation: LocalizedText(
      en: 'I seek refuge in the perfect words of Allah from the evil of what He has created.',
      romanUrdu: 'Main Allah ke poore kalimaat ki panah maangta hoon har us cheez ke shar se jo usne paida ki.',
      ur: 'میں اللہ کے کامل کلمات کی پناہ مانگتا ہوں ہر اس چیز کے شر سے جو اس نے پیدا کی۔',
      hi: 'मैं अल्लाह के पूरे कलिमात की पनाह माँगता हूँ हर उस चीज़ के शर से जो उसने पैदा की।',
      ar: 'أتحصن بكلمات الله الكاملة من كل شر مخلوق.',
    ),
    reference: 'Sahih Muslim 2708',
    repeatCount: 3,
  ),

  // ── WEATHER & NATURE ───────────────────────────────────────────────────────
  DuaItem(
    id: 'weather_1',
    categoryId: 'weather',
    title: LocalizedText(
      en: 'When It Rains',
      romanUrdu: 'Baarish hone ki dua',
      ur: 'بارش کے وقت کی دعا',
      hi: 'बारिश होने की दुआ',
      ar: 'عند نزول المطر',
    ),
    arabic: 'اللَّهُمَّ صَيِّبًا نَافِعًا',
    transliteration: 'Allahumma sayyiban nafi-a.',
    translation: LocalizedText(
      en: 'O Allah, let it be a beneficial rain.',
      romanUrdu: 'Aye Allah! Is baarish ko faida dene wali bana de.',
      ur: 'اے اللہ! اسے نفع بخش بارش بنا دے۔',
      hi: 'ऐ अल्लाह! इसे फ़ायदेमंद बारिश बना दे।',
      ar: 'اللهم اجعل هذا المطر خيراً ونفعاً.',
    ),
    reference: 'Sahih al-Bukhari 1032',
  ),
  DuaItem(
    id: 'weather_2',
    categoryId: 'weather',
    title: LocalizedText(
      en: 'Sighting the New Moon',
      romanUrdu: 'Naya chand dekhne ki dua',
      ur: 'نیا چاند دیکھنے کی دعا',
      hi: 'नया चाँद देखने की दुआ',
      ar: 'رؤية الهلال',
    ),
    arabic:
        'اللَّهُمَّ أَهِلَّهُ عَلَيْنَا بِالْيُمْنِ وَالْإِيمَانِ وَالسَّلَامَةِ وَالْإِسْلَامِ، رَبِّي وَرَبُّكَ اللَّهُ',
    transliteration:
        'Allahumma ahillahu alayna bil-yumni wal-imani was-salamati wal-islam, rabbi wa rabbukallah.',
    translation: LocalizedText(
      en: 'O Allah, bring it over us with blessing, faith, safety, and Islam. My Lord and your Lord is Allah.',
      romanUrdu:
          'Aye Allah! Is chand ko hum par barkat, imaan, salamati aur Islam ke saath nikal. (Aye chand) mera aur tera Rabb Allah hai.',
      ur: 'اے اللہ! اس چاند کو ہم پر برکت، ایمان، سلامتی اور اسلام کے ساتھ طلوع فرما۔ میرا اور تیرا رب اللہ ہے۔',
      hi: 'ऐ अल्लाह! इस चाँद को हम पर बरकत, ईमान, सलामती और इस्लाम के साथ निकाल। मेरा और तेरा रब अल्लाह है।',
      ar: 'اللهم اجعل هذا الهلال هلال خير وإيمان وسلامة، ربي وربك الله.',
    ),
    reference: 'Jami at-Tirmidhi 3451',
  ),

  // ── GRATITUDE & MANNERS ────────────────────────────────────────────────────
  DuaItem(
    id: 'gratitude_1',
    categoryId: 'gratitude',
    title: LocalizedText(
      en: 'Upon Receiving Good News',
      romanUrdu: 'Khushi aur shukr ki dua',
      ur: 'خوشی اور شکر کی دعا',
      hi: 'ख़ुशी और शुक्र की दुआ',
      ar: 'الحمد لله الذي بنعمته تتم الصالحات',
    ),
    arabic:
        'الْحَمْدُ لِلَّهِ الَّذِي بِنِعْمَتِهِ تَتِمُّ الصَّالِحَاتُ',
    transliteration:
        'Alhamdulillahil-ladhi bi-ni-matihi tatimmus-salihat.',
    translation: LocalizedText(
      en: 'All praise is for Allah, by whose favor good deeds are accomplished.',
      romanUrdu:
          'Tamam tareefein us Allah ke liye hain jis ki neymath se acche kaam poore hote hain.',
      ur: 'تمام تعریفیں اللہ کے لیے ہیں جس کی نعمت سے اچھے کام پورے ہوتے ہیں۔',
      hi: 'तमाम तारीफ़ें अल्लाह के लिए हैं जिसकी नेअमत से अच्छे काम पूरे होते हैं।',
      ar: 'الحمد لله على تمام النعم والأعمال الصالحة.',
    ),
    reference: 'Sunan Ibn Majah 3803',
  ),
  DuaItem(
    id: 'gratitude_2',
    categoryId: 'gratitude',
    title: LocalizedText(
      en: 'When Sneezing',
      romanUrdu: 'Chheenk aane ki dua',
      ur: 'چھینک آنے کی دعا',
      hi: 'छींक आने की दुआ',
      ar: 'عند العطاس',
    ),
    arabic: 'الْحَمْدُ لِلَّهِ',
    transliteration: 'Alhamdulillah. (Reply: Yarhamukallah → Yahdikumullahu wa yuslihu balakum)',
    translation: LocalizedText(
      en: 'All praise is for Allah. (One who hears replies: May Allah have mercy upon you. The sneezer replies: May Allah guide you and set your affairs right.)',
      romanUrdu:
          'Tamam tareefein Allah ke liye hain. (Sunne wala kahe: Yarhamukallah — Allah tum par raham kare. Jawab: Yahdikumullahu wa yuslihu balakum.)',
      ur: 'تمام تعریفیں اللہ کے لیے ہیں۔ (سننے والا کہے: یرحمک اللہ، جواب: یہدیکم اللہ ویصلح بالکم۔)',
      hi: 'तमाम तारीफ़ें अल्लाह के लिए हैं। (सुनने वाला कहे: यरहमकल्लाह, जवाब: यहदीकुमुल्लाहु व युस्लिहु बालकुम।)',
      ar: 'الحمد لله عند العطاس، ثم يُشمَّت العاطس بقول يرحمك الله.',
    ),
    reference: 'Sahih al-Bukhari 6224',
  ),
];

/// Complete merged library of 105+ authentic daily, Hadith, Funeral, and Quranic duas.
final List<DuaItem> kAllDuas = [
  ..._kCoreDailyDuas.where((d) => d.categoryId != 'quranic'),
  ...kExtraDailyDuas,
  ...kFuneralAndIllnessDuas,
  ...kQuranicDuas,
];
