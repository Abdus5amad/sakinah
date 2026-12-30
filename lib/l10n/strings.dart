import '../models/dua.dart';

class AppStrings {
  final AppLanguage lang;

  const AppStrings(this.lang);

  String _t(String en, String romanUrdu, String ur, String hi, String ar) {
    switch (lang) {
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

  String get appName => 'Sakina';
  String get tagline => _t(
        'Peace in daily remembrance',
        'Rozmarra ki duayein aur sukoon',
        'روزمرہ کی دعائیں اور سکونِ قلب',
        'रोज़मर्रा की दुआएँ और सुकून',
        'سكينة في ذكر الله كل يوم',
      );

  // Navigation
  String get navHome => _t('Home', 'Home', 'ہوم', 'होम', 'الرئيسية');
  String get navLibrary =>
      _t('Sections', 'Sections', 'حصے', 'सेक्शन', 'الأقسام');
  String get navTasbeeh =>
      _t('Tasbeeh', 'Tasbeeh', 'تسبیح', 'तस्बीह', 'التسبيح');
  String get navSettings =>
      _t('Settings', 'Settings', 'سیٹنگز', 'सेटिंग्स', 'الإعدادات');

  // Home
  String get greetingMorning => _t(
        'Sabah al-Khayr',
        'Subah Bakhair',
        'صبح بخیر',
        'सुबह बख़ैर',
        'صباح الخير',
      );
  String get greetingEvening => _t(
        'Masa al-Khayr',
        'Shaam Bakhair',
        'شام بخیر',
        'शाम बख़ैर',
        'مساء الخير',
      );
  String get greetingSubtitle => _t(
        'Assalamu Alaikum',
        'Assalamu Alaikum',
        'السلام علیکم',
        'अस्सलामु अलैकुम',
        'السلام عليكم',
      );
  String get duaOfTheDay => _t(
        'DUA OF THE DAY',
        'AAJ KI DUA',
        'آج کی دعا',
        'आज की दुआ',
        'دعاء اليوم',
      );
  String get readDua =>
      _t('Read', 'Padhein', 'پڑھیں', 'पढ़ें', 'اقرأ');
  String get searchHint => _t(
        'Search any dua...',
        'Koi bhi dua talash karein...',
        'کوئی بھی دعا تلاش کریں…',
        'कोई भी दुआ खोजें...',
        'ابحث عن أي دعاء…',
      );
  String get importantDuas => _t(
        'Important Duas',
        'Ahem Duayein',
        'اہم دعائیں',
        'महत्वपूर्ण दुआएँ',
        'أدعية مهمة',
      );
  String get browseAllSections => _t(
        'Browse All Sections',
        'Saare Sections Dekhein',
        'تمام حصے دیکھیں',
        'सभी सेक्शन देखें',
        'تصفح جميع الأقسام',
      );
  String get quickAccess => _t(
        'Quick Access',
        'Jaldi Kholiye',
        'فوری رسائی',
        'त्वरित पहुँच',
        'وصول سريع',
      );
  String get allSections => _t(
        'All Sections',
        'Saare Sections',
        'تمام حصے',
        'सभी सेक्शन',
        'جميع الأقسام',
      );
  String duaCount(int count) => _t(
        '$count ${count == 1 ? 'dua' : 'duas'}',
        '$count ${count == 1 ? 'dua' : 'duayein'}',
        '$count دعائیں',
        '$count दुआएँ',
        '$count أدعية',
      );

  // Library
  String get allDuas => _t('All', 'Sabhi', 'سب', 'सभी', 'الكل');
  String get saved =>
      _t('Saved', 'Mahfooz', 'محفوظ', 'सेव की गई', 'المحفوظة');
  String get noResults => _t(
        'No duas matched your search.',
        'Is naam se koi dua nahi mili.',
        'کوئی دعا نہیں ملی۔',
        'कोई दुआ नहीं मिली।',
        'لم يتم العثور على أدعية.',
      );
  String get noSaved => _t(
        'Tap the bookmark icon on any dua to save it here.',
        'Kisi bhi dua ko bookmark karein taake woh yahan aa jaye.',
        'کسی بھی دعا کو یہاں محفوظ کرنے کے لیے بُک مارک کریں۔',
        'किसी भी दुआ को यहाँ सेव करने के लिए बुकमार्क करें।',
        'اضغط على علامة الحفظ لإضافة الأدعية هنا.',
      );

  // Reader
  String get tapToCount => _t(
        'Tap to count',
        'Gin ne ke liye dabayein',
        'گننے کے لیے دبائیں',
        'गिनने के लिए दबाएँ',
        'اضغط للعد',
      );
  String get completed => _t(
        'Completed',
        'Mukammal',
        'مکمل',
        'पूरा हुआ',
        'مكتمل',
      );
  String get copied => _t(
        'Dua copied to clipboard',
        'Dua copy ho gayi',
        'دعا کاپی ہو گئی',
        'दुआ कॉपी हो गई',
        'تم نسخ الدعاء',
      );

  // Tasbeeh
  String get todayTotal => _t(
        'Today',
        'Aaj ka kul',
        'آج کا کل',
        'आज का कुल',
        'مجموع اليوم',
      );
  String get cycles =>
      _t('Cycles', 'Chakkar', 'چکر', 'चक्र', 'الدورات');
  String get target =>
      _t('Target', 'Hadaf', 'ہدف', 'लक्ष्य', 'الهدف');
  String get tapAnywhere => _t(
        'Tap to recite',
        'Padhne ke liye dabayein',
        'پڑھنے کے لیے دبائیں',
        'पढ़ने के लिए दबाएँ',
        'اضغط للذكر',
      );
  String get reset =>
      _t('Reset', 'Reset', 'ری سیٹ', 'रीसेट', 'إعادة');
  String get resetTitle => _t(
        'Reset current count?',
        'Abhi ki ginti reset karein?',
        'موجودہ گنتی صفر کریں؟',
        'अभी की गिनती रीसेट करें?',
        'إعادة ضبط العداد الحالي؟',
      );
  String get cancel =>
      _t('Cancel', 'Cancel', 'منسوخ', 'रद्द करें', 'إلغاء');

  // Settings
  String get language =>
      _t('Language', 'Zaban (Language)', 'زبان', 'भाषा', 'اللغة');
  String get appearance =>
      _t('Appearance', 'Theme', 'ظاہری شکل', 'थीम', 'المظهر');
  String get themeLight =>
      _t('Parchment', 'Light', 'روشن', 'लाइट', 'فاتح');
  String get themeDark =>
      _t('Emerald Night', 'Dark', 'تاریک', 'डार्क', 'داكن');
  String get themeSystem =>
      _t('System', 'System', 'سسٹم', 'सिस्टम', 'النظام');
  String get reading =>
      _t('Reading', 'Padhne ki Setting', 'مطالعہ', 'पढ़ने की सेटिंग', 'القراءة');
  String get arabicFontSize => _t(
        'Arabic text size',
        'Arabi font ka size',
        'عربی متن کا سائز',
        'अरबी फ़ॉन्ट आकार',
        'حجم الخط العربي',
      );
  String get showTransliteration => _t(
        'Show transliteration',
        'Transliteration dikhayein',
        'تلفظ دکھائیں',
        'उच्चारण दिखाएँ',
        'إظهار النطق اللاتيني',
      );
  String get showTranslation => _t(
        'Show translation',
        'Tarjuma dikhayein',
        'ترجمہ دکھائیں',
        'अनुवाद दिखाएँ',
        'إظهار الترجمة',
      );
  String get homeWidget => _t(
        'Home Screen Widget',
        'Home Screen Widget',
        'ہوم اسکرین ویجٹ',
        'होम स्क्रीन विजेट',
        'أداة الشاشة الرئيسية',
      );
  String get widgetDescription => _t(
        'Long-press your Android home screen → Widgets → Sakina to pin the Dua of the Day.',
        'Android home screen par der tak dabayein → Widgets → Sakina chunein.',
        'اینڈرائیڈ ہوم اسکرین پر دیر تک دبائیں → Widgets → Sakina منتخب کریں۔',
        'Android होम स्क्रीन पर देर तक दबाएँ → Widgets → Sakina चुनें।',
        'اضغط مطولاً على الشاشة الرئيسية ← الأدوات ← Sakina.',
      );
  String get syncWidget => _t(
        'Sync widget now',
        'Widget update karein',
        'ویجٹ ابھی اپ ڈیٹ کریں',
        'विजेट अपडेट करें',
        'تحديث الأداة الآن',
      );
  String get widgetSynced => _t(
        'Home widget updated with today\'s dua',
        'Home widget update ho gaya',
        'ہوم ویجٹ اپ ڈیٹ ہو گیا',
        'होम विजेट अपडेट हो गया',
        'تم تحديث الأداة بدعاء اليوم',
      );
  String get about => _t('About', 'App ke baare mein', 'تعارف', 'परिचय', 'حول');
  String get offlineNote => _t(
        'Core duas, Namaz & Tasbeeh work offline. No account required.',
        'Buniyadi duayein, Namaz aur Tasbeeh offline chalte hain.',
        'بنیادی دعائیں، نماز اور تسبیح آف لائن دستیاب ہیں۔',
        'मुख्य दुआएँ, नमाज़ और तस्बीह ऑफ़लाइन उपलब्ध हैं।',
        'الأدعية الأساسية والصلاة والتسبيح تعمل دون إنترنت.',
      );

  // Learn Namaz / Wudu / Ghusl
  String get navNamaz => _t('Namaz', 'Namaz', 'نماز', 'नमाज़', 'الصلاة');
  String get learnNamazTitle =>
      _t('Step by Step', 'Marhala-war', 'مرحلہ وار', 'क़दम दर क़दम', 'خطوة بخطوة');
  String get completeSalahGuide => _t(
        'Complete Salah Guide',
        'Mukammal Namaz Guide',
        'مکمل نماز گائیڈ',
        'पूरी नमाज़ गाइड',
        'دليل الصلاة الكامل',
      );
  String get dailyPrayersTitle => _t(
        '5 Daily Prayers & Rak\'ahs',
        '5 Namazein aur Rakatein',
        'پانچ نمازیں اور رکعتیں',
        '5 नमाज़ें और रकअतें',
        'الصلوات الخمس وعدد الركعات',
      );
  String get learnWuduTitle => _t(
        'Learn Wudu (Ablution)',
        'Wudu ka Tariqa',
        'وضو کا طریقہ',
        'वुज़ू का तरीक़ा',
        'تعلّم الوضوء',
      );
  String get learnGhuslTitle => _t(
        'Learn Ghusl (Ritual Bath)',
        'Ghusl ka Tariqa',
        'غسل کا طریقہ',
        'ग़ुस्ल का तरीक़ा',
        'تعلّم الغسل',
      );
  String get previous => _t('Previous', 'Pichla', 'پچھلا', 'पिछला', 'السابق');
  String get next => _t('Next', 'Agla', 'اگلا', 'अगला', 'التالي');
  String get finish => _t('Finish', 'Mukammal', 'مکمل', 'समाप्त', 'إنهاء');
  String get beginnerTips => _t(
        'Beginner-friendly tips',
        'Asaan rehnumai',
        'مبتدی کے لیے آسان رہنمائی',
        'नए सीखने वालों के लिए टिप्स',
        'نصائح للمبتدئين',
      );
  String stepProgress(int cur, int total) => _t(
        'Step $cur of $total',
        'Marhala $cur / $total',
        'مرحلہ $cur از $total',
        'क़दम $cur / $total',
        'الخطوة $cur من $total',
      );
  String completedOf(int done, int total) => _t(
        '$done of $total steps completed',
        '$done / $total mukammal',
        '$total میں سے $done مراحل مکمل',
        '$total में से $done क़दम पूरे',
        'تم إتمام $done من $total خطوات',
      );
  String get play => _t('Play', 'Sunayein', 'سنیں', 'सुनें', 'تشغيل');
  String get pause => _t('Pause', 'Rokein', 'روکیں', 'रोकें', 'إيقاف');
  String get qariReciter =>
      _t('Qari Reciter', 'Qari', 'قاری کی آواز', 'क़ारी चुनें', 'القارئ');
  String get madhhabLabel =>
      _t('Namaz Madhhab', 'Madhhab', 'فقہی مسلک', 'मज़हब', 'المذهب');
}
