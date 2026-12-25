import '../models/dua.dart';

/// Additional authentic daily-life & Hadith duas so the library reaches ~95–100 duas.
const List<DuaItem> kExtraDailyDuas = [
  // Morning & Evening extras
  DuaItem(
    id: 'extra_m1',
    categoryId: 'morning',
    title: LocalizedText(
      en: 'By Allah We Enter the Morning',
      romanUrdu: 'Subah ke waqt Allah ka zikr',
      ur: 'صبح کا ذکر',
      hi: 'सुबह का ज़िक्र',
      ar: 'اللهم بك أصبحنا',
    ),
    arabic:
        'اللَّهُمَّ بِكَ أَصْبَحْنَا، وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ وَإِلَيْكَ النُّشُورُ',
    transliteration:
        'Allahumma bika asbahna, wa bika amsayna, wa bika nahya, wa bika namutu wa ilaykan-nushur.',
    translation: LocalizedText(
      en: 'O Allah, by You we enter the morning, by You we enter the evening, by You we live, by You we die, and to You is the resurrection.',
      romanUrdu: 'Aye Allah! Teri hi madad se hum ne subah ki, shaam ki, zinda rehte hain, marte hain aur teri hi taraf uthaya jaana hai.',
      ur: 'اے اللہ! تیرے ہی ساتھ ہم نے صبح کی، شام کی، ہم جیتے ہیں، مرتے ہیں اور تیری ہی طرف لوٹنا ہے۔',
      hi: 'ऐ अल्लाह! तेरी ही मदद से हमने सुबह की, शाम की, जीते और मरते हैं और तेरी तरफ़ लौटना है।',
      ar: 'اللهم بك نحيا ونموت وإليك البعث والنشور.',
    ),
    reference: 'Jami at-Tirmidhi 3391',
  ),
  DuaItem(
    id: 'extra_e1',
    categoryId: 'evening',
    title: LocalizedText(
      en: 'By Allah We Enter the Evening',
      romanUrdu: 'Shaam ke waqt Allah ka zikr',
      ur: 'شام کا ذکر',
      hi: 'शाम का ज़िक्र',
      ar: 'اللهم بك أمسينا',
    ),
    arabic:
        'اللَّهُمَّ بِكَ أَمْسَيْنَا، وَبِكَ أَصْبَحْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ وَإِلَيْكَ الْمَصِيرُ',
    transliteration:
        'Allahumma bika amsayna, wa bika asbahna, wa bika nahya, wa bika namutu wa ilaykal-masir.',
    translation: LocalizedText(
      en: 'O Allah, by You we enter the evening, by You we enter the morning, by You we live, by You we die, and to You is the return.',
      romanUrdu: 'Aye Allah! Teri hi madad se hum ne shaam ki, subah ki, zinda rehte hain, marte hain aur teri hi taraf wapsi hai.',
      ur: 'اے اللہ! تیرے ہی ساتھ ہم نے شام کی، صبح کی، جیتے اور مرتے ہیں اور تیری طرف لوٹنا ہے۔',
      hi: 'ऐ अल्लाह! तेरी ही मदद से हमने शाम की, सुबह की और तेरी तरफ़ वापसी है।',
      ar: 'اللهم بك أمسينا وأصبحنا وإليك المصير.',
    ),
    reference: 'Jami at-Tirmidhi 3391',
  ),
  DuaItem(
    id: 'extra_m2',
    categoryId: 'morning',
    title: LocalizedText(
      en: 'Praise for Every Blessing This Morning',
      romanUrdu: 'Har neymath ke shukr ki dua',
      ur: 'صبح کی نعمتوں کا شکر',
      hi: 'सुबह की नेअमतों का शुक्र',
      ar: 'اللهم ما أصبح بي من نعمة',
    ),
    arabic:
        'اللَّهُمَّ مَا أَصْبَحَ بِي مِنْ نِعْمَةٍ أَوْ بِأَحَدٍ مِنْ خَلْقِكَ فَمِنْكَ وَحْدَكَ لَا شَرِيكَ لَكَ، فَلَكَ الْحَمْدُ وَلَكَ الشُّكْرُ',
    transliteration:
        'Allahumma ma asbaha bi min ni-matin aw bi-ahadin min khalqika faminka wahdaka la sharika lak, falakal-hamdu wa lakash-shukr.',
    translation: LocalizedText(
      en: 'O Allah, whatever blessing I or any of Your creation has risen with is from You alone, without partner; so all praise and thanks are due to You.',
      romanUrdu: 'Aye Allah! Subah ke waqt jo bhi neymath mujh par ya teri kisi makhlooq par hai woh sirf teri taraf se hai.',
      ur: 'اے اللہ! جو بھی نعمت مجھ پر یا تیری کسی مخلوق پر ہے وہ صرف تیری طرف سے ہے، تیرا ہی شکر ہے۔',
      hi: 'ऐ अल्लाह! जो भी नेअमत मुझ पर है वह सिर्फ़ तेरी तरफ़ से है, तेरा ही शुक्र है।',
      ar: 'اللهم كل نعمة في هذا الصباح منك وحدك لك الحمد والشكر.',
    ),
    reference: 'Sunan Abi Dawud 5073',
  ),
  DuaItem(
    id: 'extra_m3',
    categoryId: 'morning',
    title: LocalizedText(
      en: 'O Ever-Living, O Sustainer',
      romanUrdu: 'Ya Hayyu Ya Qayyum',
      ur: 'یا حی یا قیوم',
      hi: 'या हय्यु या क़य्यूम',
      ar: 'يا حي يا قيوم برحمتك أستغيث',
    ),
    arabic:
        'يَا حَيُّ يَا قَيُّومُ بِرَحْمَتِكَ أَسْتَغِيثُ أَصْلِحْ لِي شَأْنِي كُلَّهُ وَلَا تَكِلْنِي إِلَى نَفْسِي طَرْفَةَ عَيْنٍ',
    transliteration:
        'Ya hayyu ya qayyumu bi-rahmatika astaghith, aslih li sha-ni kullahu wa la takilni ila nafsi tarfata ayn.',
    translation: LocalizedText(
      en: 'O Ever-Living, O Sustainer, in Your mercy I seek relief. Set right all my affairs and do not leave me to myself for the blink of an eye.',
      romanUrdu: 'Aye hamesha zinda aur sab ko qaayam rakhne wale! Teri rahmat se madad maangta hoon, mere saare kaam durust farma de.',
      ur: 'اے ہمیشہ زندہ اور قائم رکھنے والے! تیری رحمت سے مدد مانگتا ہوں، میرے سب کام درست فرما دے۔',
      hi: 'ऐ हमेशा ज़िंदा, तेरी रहमत से मदद माँगता हूँ, मेरे सारे काम ठीक कर दे।',
      ar: 'يا حي يا قيوم أصلح لي شأني كله ولا تكلني لنفسي.',
    ),
    reference: 'Sunan al-Kubra an-Nasa-i 10405',
  ),

  // Sleep & Night extras
  DuaItem(
    id: 'extra_sl1',
    categoryId: 'sleep',
    title: LocalizedText(
      en: 'Waking Up During the Night',
      romanUrdu: 'Raat mein aankh khulne par zikr',
      ur: 'رات کو بیدار ہونے کا ذکر',
      hi: 'रात में आँख खुलने पर ज़िक्र',
      ar: 'التعار من الليل',
    ),
    arabic:
        'لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ، وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ',
    transliteration:
        'La ilaha illallahu wahdahu la sharika lah, lahul-mulku wa lahul-hamdu wa huwa ala kulli shay-in qadir.',
    translation: LocalizedText(
      en: 'None has the right to be worshipped except Allah alone, without partner. To Him belongs all sovereignty and praise, and He is over all things omnipotent.',
      romanUrdu: 'Allah ke siwa koi maabood nahi, woh akela hai, usi ki badshahi aur tareef hai aur woh har cheez par qadir hai.',
      ur: 'اللہ کے سوا کوئی معبود نہیں، وہ اکیلا ہے، اسی کی بادشاہی اور تعریف ہے اور وہ ہر چیز پر قادر ہے۔',
      hi: 'अल्लाह के सिवा कोई माबूद नहीं, वह अकेला है और हर चीज़ पर क़ादिर है।',
      ar: 'لا إله إلا الله وحده لا شريك له له الملك والحمد.',
    ),
    reference: 'Sahih al-Bukhari 1154',
  ),
  DuaItem(
    id: 'extra_sl2',
    categoryId: 'sleep',
    title: LocalizedText(
      en: 'When Restless or Unable to Sleep',
      romanUrdu: 'Neend na aane par dua',
      ur: 'نیند نہ آنے کی دعا',
      hi: 'नींद न आने पर दुआ',
      ar: 'عند الأرق والقلق',
    ),
    arabic:
        'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ غَضَبِهِ وَعِقَابِهِ وَشَرِّ عِبَادِهِ وَمِنْ هَمَزَاتِ الشَّيَاطِينِ',
    transliteration:
        'A-udhu bi-kalimatillahit-tammati min ghadabihi wa iqabihi wa sharri ibadihi wa min hamazatish-shayatin.',
    translation: LocalizedText(
      en: 'I seek refuge in the perfect words of Allah from His anger and punishment, from the evil of His servants, and from the incitements of the devils.',
      romanUrdu: 'Main Allah ke poore kalimaat ki panah maangta hoon uske ghusse, saza, bandon ke shar aur shaitani waswason se.',
      ur: 'میں اللہ کے کامل کلمات کی پناہ مانگتا ہوں اس کے غصے اور شیطانوں کے وسوسوں سے۔',
      hi: 'मैं अल्लाह के पूरे कलिमात की पनाह माँगता हूँ उसके ग़ुस्से और शैतानी वसवसों से।',
      ar: 'أتحصن بكلمات الله الكاملة من كل خوف ووسوسة.',
    ),
    reference: 'Sunan Abi Dawud 3893',
  ),

  // Eating & Drinking extras
  DuaItem(
    id: 'extra_eat1',
    categoryId: 'eating',
    title: LocalizedText(
      en: 'Before Drinking Water',
      romanUrdu: 'Paani peene se pehle aur baad',
      ur: 'پانی پینے کی دعا',
      hi: 'पानी पीने की दुआ',
      ar: 'آداب الشرب',
    ),
    arabic: 'بِسْمِ اللَّهِ ... الْحَمْدُ لِلَّهِ',
    transliteration: 'Bismillah (before drinking) · Alhamdulillah (after drinking)',
    translation: LocalizedText(
      en: 'Begin drinking in three breaths saying Bismillah before, and praise Allah with Alhamdulillah after.',
      romanUrdu: 'Paani baith kar 3 saanson mein Bismillah keh kar piyein aur khatam par Alhamdulillah kahein.',
      ur: 'پینے سے پہلے بسم اللہ کہیں اور فارغ ہو کر الحمد للہ کہیں۔',
      hi: 'पीने से पहले बिस्मिल्लाह कहें और बाद में अल्हम्दुलिल्लाह कहें।',
      ar: 'التسمية قبل الشرب والحمد بعده.',
    ),
    reference: 'Sahih Muslim 2028',
  ),
  DuaItem(
    id: 'extra_eat_sweet',
    categoryId: 'eating',
    title: LocalizedText(
      en: 'Before Eating Sweets or Fruit (General Meal Dua)',
      romanUrdu: 'Meetha ya phal khane ki dua',
      ur: 'میٹھا یا پھل کھانے کی دعا',
      hi: 'मीठा या फल खाने की दुआ',
      ar: 'عند أكل الحلوى أو الفاكهة',
    ),
    arabic: 'بِسْمِ اللَّهِ ... الْحَمْدُ لِلَّهِ',
    transliteration: 'Bismillah (before) · Alhamdulillah (after)',
    translation: LocalizedText(
      en: 'Note: There is no separate Sahih Hadith specifying a unique dua exclusively for sweets. Follow the Prophetic Sunnah for all food: say Bismillah before eating and Alhamdulillah after.',
      romanUrdu:
          'Wazahat: Sirf meethay ke liye alag koi Sahih Hadith nahi hai. Har khane ki tarah shuru mein Bismillah aur baad mein Alhamdulillah kahein.',
      ur: 'وضاحت: صرف میٹھے کے لیے الگ کوئی صحیح حدیث ثابت نہیں۔ ہر کھانے کی طرح شروع میں بسم اللہ اور بعد میں الحمد للہ کہیں۔',
      hi: 'स्पष्टीकरण: सिर्फ़ मीठे के लिए कोई अलग सहीह हदीस नहीं है। हर खाने की तरह शुरू में बिस्मिल्लाह और बाद में अल्हम्दुलिल्लाह कहें।',
      ar: 'لا يوجد دعاء صحيح مخصص للحلوى وحدها؛ يُقال بسم الله قبلها والحمد لله بعدها.',
    ),
    reference: 'Sahih al-Bukhari 5376 · Sahih Muslim 2042',
  ),
  DuaItem(
    id: 'extra_eat2',
    categoryId: 'eating',
    title: LocalizedText(
      en: 'Breaking the Fast (Iftar)',
      romanUrdu: 'Roza iftar karne ki dua',
      ur: 'افطار کی دعا',
      hi: 'इफ़्तार की दुआ',
      ar: 'دعاء الإفطار',
    ),
    arabic:
        'ذَهَبَ الظَّمَأُ وَابْتَلَّتِ الْعُرُوقُ، وَثَبَتَ الْأَجْرُ إِنْ شَاءَ اللَّهُ',
    transliteration:
        'Dhahabaz-zama-u wabtallatil-uruqu, wa thabatal-ajru in sha-Allah.',
    translation: LocalizedText(
      en: 'The thirst has gone, the veins are moistened, and the reward is assured, if Allah wills.',
      romanUrdu: 'Pyaas chali gayi, ragen tar ho gayin aur InshaAllah ajar sabith ho gaya.',
      ur: 'پیاس بجھ گئی، رگیں تر ہو گئیں اور ان شاء اللہ اجر ثابت ہو گیا۔',
      hi: 'प्यास बुझ गई, रगें तर हो गईं और इंशाअल्लाह अज्र पक्का हो गया।',
      ar: 'ذهب العطش وابتلت العروق وثبت الأجر بإذن الله.',
    ),
    reference: 'Sunan Abi Dawud 2357',
  ),

  // Study & Writing extras
  DuaItem(
    id: 'extra_st1',
    categoryId: 'study',
    title: LocalizedText(
      en: 'Beginning to Write or Work',
      romanUrdu: 'Likhne ya koi bhi kaam shuru karne ki dua',
      ur: 'لکھنے اور کام شروع کرنے کی دعا',
      hi: 'लिखने और काम शुरू करने की दुआ',
      ar: 'البدء باسم الله',
    ),
    arabic: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
    transliteration: 'Bismillahir-rahmanir-rahim.',
    translation: LocalizedText(
      en: 'In the Name of Allah, the Most Gracious, the Most Merciful.',
      romanUrdu: 'Allah ke naam se jo bahut meharban aur nihayat raham wala hai.',
      ur: 'اللہ کے نام سے جو بڑا مہربان نہایت رحم والا ہے۔',
      hi: 'अल्लाह के नाम से जो बहुत मेहरबान और रहम वाला है।',
      ar: 'بسم الله الرحمن الرحيم عند كل عمل نافع.',
    ),
    reference: 'Surah Al-Fatihah 1:1',
    quranSurah: 1,
    quranAyah: 1,
  ),
  DuaItem(
    id: 'extra_st2',
    categoryId: 'study',
    title: LocalizedText(
      en: 'Ease My Affair (Musa AS)',
      romanUrdu: 'Kaam aur padhai aasaan hone ki dua',
      ur: 'کام میں آسانی کی دعا',
      hi: 'काम और पढ़ाई में आसानी',
      ar: 'ويسر لي أمري',
    ),
    arabic: 'وَيَسِّرْ لِي أَمْرِي',
    transliteration: 'Wa yassir li amri.',
    translation: LocalizedText(
      en: 'And ease for me my task.',
      romanUrdu: 'Aur mera kaam mere liye aasaan kar de.',
      ur: 'اور میرا کام میرے لیے آسان فرما دے۔',
      hi: 'और मेरा काम मेरे लिए आसान कर दे।',
      ar: 'رب يسر لي أمري كله.',
    ),
    reference: 'Surah Ta-Ha 20:26',
    quranSurah: 20,
    quranAyah: 26,
  ),

  // Home & Daily Routine extras
  DuaItem(
    id: 'extra_h1',
    categoryId: 'home',
    title: LocalizedText(
      en: 'Entering the Home',
      romanUrdu: 'Ghar mein dakhil hone ki dua',
      ur: 'گھر میں داخل ہونے کی دعا',
      hi: 'घर में दाख़िल होने की दुआ',
      ar: 'دخول المنزل',
    ),
    arabic:
        'اللَّهُمَّ إِنِّي أَسْأَلُكَ خَيْرَ الْمَوْلِجِ وَخَيْرَ الْمَخْرَجِ، بِسْمِ اللَّهِ وَلَجْنَا، وَبِسْمِ اللَّهِ خَرَجْنَا، وَعَلَى اللَّهِ رَبِّنَا تَوَكَّلْنَا',
    transliteration:
        'Allahumma inni as-aluka khayral-mawliji wa khayral-makhraj, bismillahi walajna, wa bismillahi kharajna, wa alallahi rabbina tawakkalna.',
    translation: LocalizedText(
      en: 'O Allah, I ask You for good in entering and good in leaving. In the Name of Allah we enter, in the Name of Allah we leave, and upon Allah our Lord we rely.',
      romanUrdu: 'Aye Allah! Main tujh se acche dakhil hone aur acche nikalne ka sawal karta hoon. Allah ke naam se hum dakhil hue aur usi par bharosa hai.',
      ur: 'اے اللہ! میں تجھ سے اچھے داخلے اور اچھے نکلنے کا سوال کرتا ہوں، اللہ کے نام سے ہم داخل ہوئے اور اسی پر بھروسہ کیا۔',
      hi: 'ऐ अल्लाह! मैं तुझसे अच्छे आने और अच्छे जाने की दुआ करता हूँ।',
      ar: 'دخول البيت باسم الله والتوكل عليه.',
    ),
    reference: 'Sunan Abi Dawud 5096',
  ),
  DuaItem(
    id: 'extra_h2',
    categoryId: 'home',
    title: LocalizedText(
      en: 'Looking in the Mirror',
      romanUrdu: 'Aaina (sheesha) dekhne ki dua',
      ur: 'آئینہ دیکھنے کی دعا',
      hi: 'आईना देखने की दुआ',
      ar: 'عند النظر في المرآة',
    ),
    arabic: 'اللَّهُمَّ كَمَا حَسَّنْتَ خَلْقِي فَحَسِّنْ خُلُقِي',
    transliteration: 'Allahumma kama hassanta khalqi fa-hassin khuluqi.',
    translation: LocalizedText(
      en: 'O Allah, just as You have made my outward appearance good, make my character good as well.',
      romanUrdu: 'Aye Allah! Jaise tu ne meri soorat achhi banayi, waise hi mera akhlaq bhi achha bana de.',
      ur: 'اے اللہ! جیسے تو نے میری صورت خوبصورت بنائی ویسے ہی میرے اخلاق بھی اچھے فرما دے۔',
      hi: 'ऐ अल्लाह! जैसे तूने मेरी सूरत अच्छी बनाई वैसे ही मेरे अख़लाक़ भी अच्छे कर दे।',
      ar: 'اللهم حسّن أخلاقي كما حسّنت خلقي.',
    ),
    reference: 'Musnad Ahmad 24392',
  ),

  // Masjid & Prayer extras
  DuaItem(
    id: 'extra_ms1',
    categoryId: 'masjid',
    title: LocalizedText(
      en: 'After the Adhan',
      romanUrdu: 'Azan ke baad ki dua',
      ur: 'اذان کے بعد کی دعا',
      hi: 'अज़ान के बाद की दुआ',
      ar: 'بعد الأذان',
    ),
    arabic:
        'اللَّهُمَّ رَبَّ هَذِهِ الدَّعْوَةِ التَّامَّةِ وَالصَّلَاةِ الْقَائِمَةِ، آتِ مُحَمَّدًا الْوَسِيلَةَ وَالْفَضِيلَةَ، وَابْعَثْهُ مَقَامًا مَحْمُودًا الَّذِي وَعَدْتَهُ',
    transliteration:
        'Allahumma rabba hadhihid-da-watit-tammah was-salatil-qa-imah, ati Muhammadanil-wasilata wal-fadilah, wab-athhu maqamam-mahmudanil-ladhi wa-adtah.',
    translation: LocalizedText(
      en: 'O Allah, Lord of this perfect call and established prayer, grant Muhammad the intercession and favor, and raise him to the praised station You have promised him.',
      romanUrdu: 'Aye Allah, is poori pukar aur qayam hone wali namaz ke Rabb! Muhammad ﷺ ko waseela aur fazeelat ata farma aur unhein Maqam-e-Mahmood tak pahuncha.',
      ur: 'اے اللہ! اس کامل دعوت اور قائم ہونے والی نماز کے رب، محمد ﷺ کو وسیلہ اور فضیلت عطا فرما۔',
      hi: 'ऐ अल्लाह! मुहम्मद ﷺ को वसीला और फ़ज़ीलत अता फ़रमा और मक़ाम-ए-महमूद दे।',
      ar: 'اللهم آت نبينا محمداً الوسيلة والفضيلة.',
    ),
    reference: 'Sahih al-Bukhari 614',
  ),
  DuaItem(
    id: 'extra_ms2',
    categoryId: 'masjid',
    title: LocalizedText(
      en: 'Sitting Between Two Sajdahs',
      romanUrdu: 'Do sajdon ke darmiyan ki dua',
      ur: 'دو سجدوں کے درمیان کی دعا',
      hi: 'दो सज्दों के बीच की दुआ',
      ar: 'بين السجدتين',
    ),
    arabic:
        'رَبِّ اغْفِرْ لِي، وَارْحَمْنِي، وَاجْبُرْنِي، وَارْفَعْنِي، وَارْزُقْنِي، وَاهْدِنِي',
    transliteration:
        'Rabbighfir li, warhamni, wajburni, warfa-ni, warzuqni, wahdini.',
    translation: LocalizedText(
      en: 'My Lord, forgive me, have mercy on me, restore me, elevate me, provide for me, and guide me.',
      romanUrdu: 'Aye mere Rabb! Mujhe maaf kar, raham kar, kamiyan poori kar, darja buland kar, rizq de aur hidayat de.',
      ur: 'اے میرے رب! مجھے بخش دے، رحم فرما، میری کمی پوری فرما، رزق دے اور ہدایت عطا فرما۔',
      hi: 'ऐ मेरे रब! मुझे माफ़ कर, रहम कर, रिज़्क़ दे और हिदायत दे।',
      ar: 'رب اغفر لي وارحمني واهدني وارزقني.',
    ),
    reference: 'Jami at-Tirmidhi 284',
  ),
  DuaItem(
    id: 'extra_ms3',
    categoryId: 'masjid',
    title: LocalizedText(
      en: 'After Salam (Help Me Remember You)',
      romanUrdu: 'Namaz ke baad shukr aur ibadat ki dua',
      ur: 'نماز کے بعد ذکر و شکر کی دعا',
      hi: 'नमाज़ के बाद ज़िक्र और शुक्र की दुआ',
      ar: 'اللهم أعني على ذكرك وشكرك',
    ),
    arabic:
        'اللَّهُمَّ أَعِنِّي عَلَى ذِكْرِكَ، وَشُكْرِكَ، وَحُسْنِ عِبَادَتِكَ',
    transliteration:
        'Allahumma a-inni ala dhikrika, wa shukrika, wa husni ibadatik.',
    translation: LocalizedText(
      en: 'O Allah, help me to remember You, to give thanks to You, and to worship You well.',
      romanUrdu: 'Aye Allah! Apne zikr, shukr aur achhi ibadat par meri madad farma.',
      ur: 'اے اللہ! اپنے ذکر، شکر اور بہترین عبادت پر میری مدد فرما۔',
      hi: 'ऐ अल्लाह! अपने ज़िक्र, शुक्र और अच्छी इबादत में मेरी मदद कर।',
      ar: 'اللهم أعني على ذكرك وشكرك وحسن عبادتك.',
    ),
    reference: 'Sunan Abi Dawud 1522',
  ),

  // Travel extras
  DuaItem(
    id: 'extra_tr1',
    categoryId: 'travel',
    title: LocalizedText(
      en: 'Returning from a Journey',
      romanUrdu: 'Safar se wapsi ki dua',
      ur: 'سفر سے واپسی کی دعا',
      hi: 'सफ़र से वापसी की दुआ',
      ar: 'الرجوع من السفر',
    ),
    arabic: 'آيِبُونَ تَائِبُونَ عَابِدُونَ لِرَبِّنَا حَامِدُونَ',
    transliteration: 'Ayibuna ta-ibuna abiduna li-rabbina hamidun.',
    translation: LocalizedText(
      en: 'We return, repenting, worshipping, and praising our Lord.',
      romanUrdu: 'Hum laut rahe hain, tawbah karne wale, ibadat karne wale aur apne Rabb ki tareef karne wale.',
      ur: 'ہم لوٹنے والے، توبہ کرنے والے، عبادت کرنے والے اور اپنے رب کی حمد کرنے والے ہیں۔',
      hi: 'हम लौट रहे हैं, तौबा, इबादत और अपने रब की तारीफ़ करते हुए।',
      ar: 'العودة من السفر بالتوبة والعبادة والحمد.',
    ),
    reference: 'Sahih al-Bukhari 1797',
  ),

  // Protection extras
  DuaItem(
    id: 'extra_pr1',
    categoryId: 'protection',
    title: LocalizedText(
      en: 'In Times of Hardship or Distress',
      romanUrdu: 'Sakht pareshani ke waqt ki dua',
      ur: 'سخت پریشانی کی دعا',
      hi: 'सख़्त परेशानी की दुआ',
      ar: 'دعاء الكرب',
    ),
    arabic:
        'لَا إِلَهَ إِلَّا اللَّهُ الْعَظِيمُ الْحَلِيمُ، لَا إِلَهَ إِلَّا اللَّهُ رَبُّ الْعَرْشِ الْعَظِيمِ',
    transliteration:
        'La ilaha illallahul-azimul-halim, la ilaha illallahu rabbul-arshil-azim.',
    translation: LocalizedText(
      en: 'There is no deity worthy of worship except Allah, the Great, the Forbearing. There is no deity except Allah, Lord of the Great Throne.',
      romanUrdu: 'Allah ke siwa koi maabood nahi jo Azmat wala aur Burdbar hai, woh Arsh-e-Azeem ka Rabb hai.',
      ur: 'اللہ کے سوا کوئی معبود نہیں جو عظمت والا، بردبار اور عرشِ عظیم کا رب ہے۔',
      hi: 'अल्लाह के सिवा कोई माबूद नहीं जो अज़मत वाला और अर्श-ए-अज़ीम का रब है।',
      ar: 'دعاء تفريج الكروب بأسماء الله العظيمة.',
    ),
    reference: 'Sahih al-Bukhari 6346',
  ),
  DuaItem(
    id: 'extra_pr2',
    categoryId: 'protection',
    title: LocalizedText(
      en: 'Upon Experiencing a Loss or Trial',
      romanUrdu: 'Kisi musibat ya nuqsan ke waqt ki dua',
      ur: 'مصیبت کے وقت کی دعا',
      hi: 'मुसीबत के वक़्त की दुआ',
      ar: 'إنا لله وإنا إليه راجعون',
    ),
    arabic:
        'إِنَّا لِلَّهِ وَإِنَّا إِلَيْهِ رَاجِعُونَ، اللَّهُمَّ أْجُرْنِي فِي مُصِيبَتِي وَأَخْلِفْ لِي خَيْرًا مِنْهَا',
    transliteration:
        'Inna lillahi wa inna ilayhi raji-un. Allahumma-jurni fi musibati wa akhlif li khayram-minha.',
    translation: LocalizedText(
      en: 'Indeed we belong to Allah, and indeed to Him we will return. O Allah, reward me in my affliction and compensate me with something better than it.',
      romanUrdu: 'Hum sab Allah ke hain aur usi ki taraf lautna hai. Aye Allah! Mujhe is musibat mein ajar de aur isse behtar badla ata farma.',
      ur: 'بے شک ہم اللہ کے ہیں اور اسی کی طرف لوٹیں گے۔ اے اللہ! مجھے اس مصیبت میں اجر دے اور اس سے بہتر عطا فرما۔',
      hi: 'हम अल्लाह के हैं और उसी की तरफ़ लौटेंगे। ऐ अल्लाह! मुझे अज्र दे और इससे बेहतर दे।',
      ar: 'الاسترجاع وسؤال العوض الخير عند المصيبة.',
    ),
    reference: 'Sahih Muslim 918',
  ),

  // Weather extras
  DuaItem(
    id: 'extra_w1',
    categoryId: 'weather',
    title: LocalizedText(
      en: 'When Hearing Thunder',
      romanUrdu: 'Baadal garajne ki dua',
      ur: 'گرج سننے کی دعا',
      hi: 'गरज सुनने की दुआ',
      ar: 'عند سماع الرعد',
    ),
    arabic:
        'سُبْحَانَ الَّذِي يُسَبِّحُ الرَّعْدُ بِحَمْدِهِ وَالْمَلَائِكَةُ مِنْ خِيفَتِهِ',
    transliteration:
        'Subhanal-ladhi yusabbihur-ra-du bi-hamdihi wal-mala-ikatu min khifatih.',
    translation: LocalizedText(
      en: 'Glory to Him whom thunder glorifies with praise, and the angels from fear of Him.',
      romanUrdu: 'Paak hai woh zaat jis ki tareef ke saath garaj aur farishte uske khauf se tasbeeh karte hain.',
      ur: 'پاک ہے وہ ذات جس کی تسبیح گرج اور فرشتے اس کے خوف سے کرتے ہیں۔',
      hi: 'पाक है वह ज़ात जिसकी तस्बीह गरज और फ़रिश्ते करते हैं।',
      ar: 'تسبيح الله عند سماع الرعد.',
    ),
    reference: 'Al-Muwatta 2/992',
  ),
  DuaItem(
    id: 'extra_w2',
    categoryId: 'weather',
    title: LocalizedText(
      en: 'When Strong Wind Blows',
      romanUrdu: 'Tez hawa ya aandhi ki dua',
      ur: 'تیز ہوا کی دعا',
      hi: 'तेज़ हवा या आँधी की दुआ',
      ar: 'عند هبوب الريح',
    ),
    arabic:
        'اللَّهُمَّ إِنِّي أَسْأَلُكَ خَيْرَهَا، وَأَعُوذُ بِكَ مِنْ شَرِّهَا',
    transliteration: 'Allahumma inni as-aluka khayraha, wa a-udhu bika min sharriha.',
    translation: LocalizedText(
      en: 'O Allah, I ask You for its good, and I seek refuge in You from its evil.',
      romanUrdu: 'Aye Allah! Main is hawa ki bhalai maangta hoon aur iske shar se teri panah maangta hoon.',
      ur: 'اے اللہ! میں اس ہوا کی خیر مانگتا ہوں اور اس کے شر سے تیری پناہ مانگتا ہوں۔',
      hi: 'ऐ अल्लाह! मैं इस हवा की भलाई माँगता हूँ और इसके शर से पनाह माँगता हूँ।',
      ar: 'اللهم ارزقنا خير هذه الريح وأعذنا من شرها.',
    ),
    reference: 'Sunan Abi Dawud 5097',
  ),

  // Gratitude & Manners extras
  DuaItem(
    id: 'extra_g1',
    categoryId: 'gratitude',
    title: LocalizedText(
      en: 'When Thanking Someone',
      romanUrdu: 'Kisi ka shukriya ada karne ki dua',
      ur: 'جزاک اللہ خیراً',
      hi: 'किसी का शुक्रिया अदा करना',
      ar: 'جزاك الله خيراً',
    ),
    arabic: 'جَزَاكَ اللَّهُ خَيْرًا',
    transliteration: 'JazakAllahu khayra.',
    translation: LocalizedText(
      en: 'May Allah reward you with goodness.',
      romanUrdu: 'Allah aapko iska behtareen badla ata farmaye.',
      ur: 'اللہ آپ کو بہترین جزا عطا فرمائے۔',
      hi: 'अल्लाह आपको इसका बेहतरीन बदला दे।',
      ar: 'الدعاء بالخير لمن صنع معروفاً.',
    ),
    reference: 'Jami at-Tirmidhi 2035',
  ),
  DuaItem(
    id: 'extra_g2',
    categoryId: 'gratitude',
    title: LocalizedText(
      en: 'Entering the Market',
      romanUrdu: 'Bazaar mein dakhil hone ki dua',
      ur: 'بازار میں داخل ہونے کی دعا',
      hi: 'बाज़ार में दाख़िल होने की दुआ',
      ar: 'دخول السوق',
    ),
    arabic:
        'لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ يُحْيِي وَيُمِيتُ وَهُوَ حَيٌّ لَا يَمُوتُ',
    transliteration:
        'La ilaha illallahu wahdahu la sharika lah, lahul-mulku wa lahul-hamdu yuhyi wa yumitu wa huwa hayyun la yamut.',
    translation: LocalizedText(
      en: 'None has the right to be worshipped except Allah alone, without partner. To Him belongs all sovereignty and praise; He gives life and causes death, and He is Ever-Living and does not die.',
      romanUrdu: 'Allah ke siwa koi maabood nahi, woh akela hai, woh zinda karta aur maarta hai aur hamesha zinda hai.',
      ur: 'اللہ کے سوا کوئی معبود نہیں، وہ اکیلا ہے، زندگی اور موت اسی کے ہاتھ میں ہے اور وہ ہمیشہ زندہ ہے۔',
      hi: 'अल्लाह के सिवा कोई माबूद नहीं, वह हमेशा ज़िंदा रहने वाला है।',
      ar: 'ذكر الله عند دخول السوق.',
    ),
    reference: 'Jami at-Tirmidhi 3428',
  ),
  DuaItem(
    id: 'extra_f1',
    categoryId: 'forgiveness',
    title: LocalizedText(
      en: 'Short Istighfar (100× Daily)',
      romanUrdu: 'Astaghfirullah wa atubu ilayh',
      ur: 'استغفراللہ واتوب إلیہ',
      hi: 'इस्तिग़फ़ार (100 बार)',
      ar: 'أستغفر الله وأتوب إليه',
    ),
    arabic: 'أَسْتَغْفِرُ اللَّهَ وَأَتُوبُ إِلَيْهِ',
    transliteration: 'Astaghfirullaha wa atubu ilayh.',
    translation: LocalizedText(
      en: 'I seek the forgiveness of Allah and repent to Him.',
      romanUrdu: 'Main Allah se maafi maangta hoon aur usi ki taraf tawbah karta hoon.',
      ur: 'میں اللہ سے معافی مانگتا ہوں اور اسی کی طرف توبہ کرتا ہوں۔',
      hi: 'मैं अल्लाह से माफ़ी माँगता हूँ और उसी की तरफ़ तौबा करता हूँ।',
      ar: 'طلب المغفرة والرجوع إلى الله.',
    ),
    reference: 'Sahih al-Bukhari 6307',
    repeatCount: 100,
  ),
];
