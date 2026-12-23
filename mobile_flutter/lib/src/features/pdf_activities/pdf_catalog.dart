import 'package:flutter/material.dart';

enum PdfCategoryId {
  coloring,
  dashedTrace,
  conceptsShadow,
  literacy,
  math,
  cutPaste,
  cardsRoutine,
  specialDays,
  certificateReward,
}

enum PdfSubGroup {
  all,
  letters,
  numbers,
  animals,
  flowers,
  fruits,
  vegetables,
  basicLines,
}

extension PdfSubGroupX on PdfSubGroup {
  String get label {
    switch (this) {
      case PdfSubGroup.all:
        return 'Tümü';
      case PdfSubGroup.letters:
        return 'Harfler';
      case PdfSubGroup.numbers:
        return 'Rakamlar';
      case PdfSubGroup.animals:
        return 'Hayvanlar';
      case PdfSubGroup.flowers:
        return 'Çiçekler';
      case PdfSubGroup.fruits:
        return 'Meyveler';
      case PdfSubGroup.vegetables:
        return 'Sebzeler';
      case PdfSubGroup.basicLines:
        return 'Temel Çizgiler';
    }
  }
}

enum PdfWorksheetKind {
  coloringShape,
  coloringLetter,
  coloringNumber,
  dashedShape,
  dashedLetter,
  dashedNumber,
  basicLines,
  shadowMatchSheet,
  conceptSheet,
  patternSheet,
  letterPracticeRow,
  syllableSheet,
  mathNumberWrite,
  mathCounting,
  mathAddSub,
  cutPasteSheet,
  cuttableCards,
  dailyRoutineBoard,
  specialDayPoster,
  certificate,
  rewardChart,
}

class PdfCategoryMeta {
  final PdfCategoryId id;
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> gradient;
  final bool hasSubGroups;

  const PdfCategoryMeta({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    this.hasSubGroups = false,
  });
}

class PdfWorksheetItem {
  final String id;
  final PdfCategoryId category;
  final PdfSubGroup subGroup;
  final PdfWorksheetKind kind;
  final String title;
  final String instruction;
  final String shapeKey;
  final String? extraText;
  final int? numberValue;

  const PdfWorksheetItem({
    required this.id,
    required this.category,
    this.subGroup = PdfSubGroup.all,
    required this.kind,
    required this.title,
    required this.instruction,
    this.shapeKey = '',
    this.extraText,
    this.numberValue,
  });
}

class PdfCatalog {
  static const List<PdfCategoryMeta> categories = [
    PdfCategoryMeta(
      id: PdfCategoryId.coloring,
      title: 'Boyama Çalışmaları',
      subtitle: 'Harf, rakam, hayvan, çiçek, meyve ve sebze',
      icon: Icons.palette_rounded,
      gradient: [Color(0xFFEC4899), Color(0xFFF472B6)],
      hasSubGroups: true,
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.dashedTrace,
      title: 'Kesik Çizgi Tamamlama',
      subtitle: 'Çizgileri birleştir – resim ortaya çıksın',
      icon: Icons.draw_rounded,
      gradient: [Color(0xFF7C3AED), Color(0xFFA78BFA)],
      hasSubGroups: true,
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.conceptsShadow,
      title: 'Kavram, Gölge & Örüntü',
      subtitle: 'Gölge eşleme, büyük-küçük, az-çok, örüntü',
      icon: Icons.compare_rounded,
      gradient: [Color(0xFF0284C7), Color(0xFF38BDF8)],
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.literacy,
      title: 'Okuma–Yazma & Hece',
      subtitle: 'Harf satırları, hece birleştirme ve kelimeler',
      icon: Icons.menu_book_rounded,
      gradient: [Color(0xFF059669), Color(0xFF34D399)],
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.math,
      title: 'Temel Matematik',
      subtitle: '1–20 rakamlar, ritmik sayma, toplama-çıkarma',
      icon: Icons.calculate_rounded,
      gradient: [Color(0xFFD97706), Color(0xFFFBBF24)],
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.cutPaste,
      title: 'Kes–Yapıştır & Makas',
      subtitle: 'Düz, zikzak ve dalgalı çizgi makas çalışmaları',
      icon: Icons.content_cut_rounded,
      gradient: [Color(0xFFEA580C), Color(0xFFFB923C)],
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.cardsRoutine,
      title: 'Kartlar & Rutin Panosu',
      subtitle: 'Kesilebilir konuşma/duygu kartları ve rutin tablosu',
      icon: Icons.view_agenda_rounded,
      gradient: [Color(0xFF0D9488), Color(0xFF2DD4BF)],
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.specialDays,
      title: 'Özel Günler & Panolar',
      subtitle: '2 Nisan Otizm, 23 Nisan, 29 Ekim, 10 Kasım, 3 Aralık',
      icon: Icons.flag_rounded,
      gradient: [Color(0xFFE11D48), Color(0xFFFB7185)],
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.certificateReward,
      title: 'Sertifika & Ödül Tablosu',
      subtitle: 'İsme özel Aferin Sertifikası ve Yıldız Çizelgesi',
      icon: Icons.workspace_premium_rounded,
      gradient: [Color(0xFF4F46E5), Color(0xFF818CF8)],
    ),
  ];

  static const List<MapEntry<String, String>> _animals = [
    MapEntry('cat', 'Kedi'),
    MapEntry('dog', 'Köpek'),
    MapEntry('butterfly', 'Kelebek'),
    MapEntry('fish', 'Balık'),
    MapEntry('bird', 'Kuş'),
    MapEntry('turtle', 'Kaplumbağa'),
    MapEntry('bee', 'Arı'),
    MapEntry('elephant', 'Fil'),
  ];

  static const List<MapEntry<String, String>> _flowers = [
    MapEntry('daisy', 'Papatya'),
    MapEntry('tulip', 'Lale'),
    MapEntry('sunflower', 'Ayçiçeği'),
    MapEntry('rose', 'Gül'),
    MapEntry('clover', 'Yonca'),
    MapEntry('potflower', 'Saksı Çiçeği'),
  ];

  static const List<MapEntry<String, String>> _fruits = [
    MapEntry('apple', 'Elma'),
    MapEntry('banana', 'Muz'),
    MapEntry('strawberry', 'Çilek'),
    MapEntry('pear', 'Armut'),
    MapEntry('grapes', 'Üzüm'),
    MapEntry('cherry', 'Kiraz'),
    MapEntry('watermelon', 'Karpuz'),
    MapEntry('orange', 'Portakal'),
  ];

  static const List<MapEntry<String, String>> _vegetables = [
    MapEntry('carrot', 'Havuç'),
    MapEntry('tomato', 'Domates'),
    MapEntry('corn', 'Mısır'),
    MapEntry('broccoli', 'Brokoli'),
    MapEntry('pepper', 'Biber'),
    MapEntry('eggplant', 'Patlıcan'),
    MapEntry('pumpkin', 'Kabak'),
    MapEntry('pea', 'Bezelye'),
  ];

  static const List<String> _turkishLetters = [
    'A', 'B', 'C', 'Ç', 'D', 'E', 'F', 'G', 'Ğ', 'H',
    'I', 'İ', 'J', 'K', 'L', 'M', 'N', 'O', 'Ö', 'P',
    'R', 'S', 'Ş', 'T', 'U', 'Ü', 'V', 'Y', 'Z',
  ];

  static final List<PdfWorksheetItem> _allItems = _buildCatalog();

  static List<PdfWorksheetItem> itemsFor(
    PdfCategoryId cat, {
    PdfSubGroup subGroup = PdfSubGroup.all,
  }) {
    return _allItems.where((item) {
      if (item.category != cat) return false;
      if (subGroup != PdfSubGroup.all && item.subGroup != subGroup) {
        return false;
      }
      return true;
    }).toList();
  }

  static List<PdfWorksheetItem> _buildCatalog() {
    final list = <PdfWorksheetItem>[];

    // 1) BOYAMA ÇALIŞMALARI (6 alt kategori)
    for (final l in _turkishLetters) {
      list.add(PdfWorksheetItem(
        id: 'col_let_$l',
        category: PdfCategoryId.coloring,
        subGroup: PdfSubGroup.letters,
        kind: PdfWorksheetKind.coloringLetter,
        title: '$l Harfi Boyama',
        instruction: 'Büyük ve küçük "$l" harfini dilediğin renklere boya!',
        shapeKey: l,
      ));
    }
    for (var n = 0; n <= 9; n++) {
      list.add(PdfWorksheetItem(
        id: 'col_num_$n',
        category: PdfCategoryId.coloring,
        subGroup: PdfSubGroup.numbers,
        kind: PdfWorksheetKind.coloringNumber,
        title: '$n Rakamı Boyama',
        instruction: '$n rakamını boya ve yanındaki şekilleri sayarak boya!',
        shapeKey: '$n',
        numberValue: n,
      ));
    }
    for (final e in _animals) {
      list.add(PdfWorksheetItem(
        id: 'col_ani_${e.key}',
        category: PdfCategoryId.coloring,
        subGroup: PdfSubGroup.animals,
        kind: PdfWorksheetKind.coloringShape,
        title: '${e.value} Boyama',
        instruction: 'Sevimli ${e.value.toLowerCase()} resmini çizgilerden taşmadan boya!',
        shapeKey: e.key,
        extraText: e.value,
      ));
    }
    for (final e in _flowers) {
      list.add(PdfWorksheetItem(
        id: 'col_flw_${e.key}',
        category: PdfCategoryId.coloring,
        subGroup: PdfSubGroup.flowers,
        kind: PdfWorksheetKind.coloringShape,
        title: '${e.value} Boyama',
        instruction: 'Güzel ${e.value.toLowerCase()} çiçeğini canlı renklerle boya!',
        shapeKey: e.key,
        extraText: e.value,
      ));
    }
    for (final e in _fruits) {
      list.add(PdfWorksheetItem(
        id: 'col_frt_${e.key}',
        category: PdfCategoryId.coloring,
        subGroup: PdfSubGroup.fruits,
        kind: PdfWorksheetKind.coloringShape,
        title: '${e.value} Boyama',
        instruction: 'Lezzetli ${e.value.toLowerCase()} meyvesini boya!',
        shapeKey: e.key,
        extraText: e.value,
      ));
    }
    for (final e in _vegetables) {
      list.add(PdfWorksheetItem(
        id: 'col_veg_${e.key}',
        category: PdfCategoryId.coloring,
        subGroup: PdfSubGroup.vegetables,
        kind: PdfWorksheetKind.coloringShape,
        title: '${e.value} Boyama',
        instruction: 'Sağlıklı ${e.value.toLowerCase()} sebzesini boya!',
        shapeKey: e.key,
        extraText: e.value,
      ));
    }

    // 2) KESİK ÇİZGİ TAMAMLAMA (6 alt kategori + Temel Çizgiler)
    list.addAll(const [
      PdfWorksheetItem(
        id: 'tr_line_straight',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.basicLines,
        kind: PdfWorksheetKind.basicLines,
        title: 'Düz & Yatay Çizgi Çalışması',
        instruction: 'Soldan sağa kesik çizgilerin üzerinden kalemle dikkatlice geç!',
        shapeKey: 'straight',
      ),
      PdfWorksheetItem(
        id: 'tr_line_wave',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.basicLines,
        kind: PdfWorksheetKind.basicLines,
        title: 'Dalgalı Çizgi Çalışması',
        instruction: 'Dalgalı kesik çizgileri kaldırmadan takip et!',
        shapeKey: 'wave',
      ),
      PdfWorksheetItem(
        id: 'tr_line_zigzag',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.basicLines,
        kind: PdfWorksheetKind.basicLines,
        title: 'Zikzak Çizgi Çalışması',
        instruction: 'Köşelerde durarak zikzak çizgileri tamamla!',
        shapeKey: 'zigzag',
      ),
    ]);

    for (final l in _turkishLetters) {
      list.add(PdfWorksheetItem(
        id: 'tr_let_$l',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.letters,
        kind: PdfWorksheetKind.dashedLetter,
        title: '$l Harfi Kesik Çizgi',
        instruction: 'Kesik çizgileri birleştirerek "$l" harfini ortaya çıkar!',
        shapeKey: l,
      ));
    }
    for (var n = 0; n <= 9; n++) {
      list.add(PdfWorksheetItem(
        id: 'tr_num_$n',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.numbers,
        kind: PdfWorksheetKind.dashedNumber,
        title: '$n Rakamı Kesik Çizgi',
        instruction: 'Kesik çizgilerin üzerinden geçerek "$n" rakamını tamamla!',
        shapeKey: '$n',
        numberValue: n,
      ));
    }
    for (final e in _animals) {
      list.add(PdfWorksheetItem(
        id: 'tr_ani_${e.key}',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.animals,
        kind: PdfWorksheetKind.dashedShape,
        title: '${e.value} Kesik Çizgi Tamamlama',
        instruction: 'Kesik çizgileri birleştir, ${e.value.toLowerCase()} ortaya çıksın ve boya!',
        shapeKey: e.key,
        extraText: e.value,
      ));
    }
    for (final e in _flowers) {
      list.add(PdfWorksheetItem(
        id: 'tr_flw_${e.key}',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.flowers,
        kind: PdfWorksheetKind.dashedShape,
        title: '${e.value} Kesik Çizgi Tamamlama',
        instruction: 'Kesik çizgileri birleştir, ${e.value.toLowerCase()} çiçeğini tamamla!',
        shapeKey: e.key,
        extraText: e.value,
      ));
    }
    for (final e in _fruits) {
      list.add(PdfWorksheetItem(
        id: 'tr_frt_${e.key}',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.fruits,
        kind: PdfWorksheetKind.dashedShape,
        title: '${e.value} Kesik Çizgi Tamamlama',
        instruction: 'Kesik çizgileri birleştir, ${e.value.toLowerCase()} resmini tamamla!',
        shapeKey: e.key,
        extraText: e.value,
      ));
    }
    for (final e in _vegetables) {
      list.add(PdfWorksheetItem(
        id: 'tr_veg_${e.key}',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.vegetables,
        kind: PdfWorksheetKind.dashedShape,
        title: '${e.value} Kesik Çizgi Tamamlama',
        instruction: 'Kesik çizgileri birleştir, ${e.value.toLowerCase()} resmini tamamla!',
        shapeKey: e.key,
        extraText: e.value,
      ));
    }

    // 3) KAVRAM, GÖLGE & ÖRÜNTÜ
    list.addAll(const [
      PdfWorksheetItem(
        id: 'cs_shadow_1',
        category: PdfCategoryId.conceptsShadow,
        kind: PdfWorksheetKind.shadowMatchSheet,
        title: 'Gölge Eşleştirme – Hayvanlar & Meyveler',
        instruction: 'Soldaki her şekli sağdaki siyah gölgesiyle çizgi çizerek eşleştir!',
        shapeKey: 'set1',
      ),
      PdfWorksheetItem(
        id: 'cs_shadow_2',
        category: PdfCategoryId.conceptsShadow,
        kind: PdfWorksheetKind.shadowMatchSheet,
        title: 'Gölge Eşleştirme – Çiçekler & Sebzeler',
        instruction: 'Soldaki nesneleri doğru siyah siluetleriyle birleştir!',
        shapeKey: 'set2',
      ),
      PdfWorksheetItem(
        id: 'cs_big_small',
        category: PdfCategoryId.conceptsShadow,
        kind: PdfWorksheetKind.conceptSheet,
        title: 'Büyük – Küçük Kavramı',
        instruction: 'Her satırda BÜYÜK olan şekli daire içine al, KÜÇÜK olanı boya!',
        shapeKey: 'big_small',
      ),
      PdfWorksheetItem(
        id: 'cs_many_few',
        category: PdfCategoryId.conceptsShadow,
        kind: PdfWorksheetKind.conceptSheet,
        title: 'Az – Çok Kavramı',
        instruction: 'Her satırda daha ÇOK nesne bulunan kutuyu işaretle!',
        shapeKey: 'many_few',
      ),
      PdfWorksheetItem(
        id: 'cs_long_short',
        category: PdfCategoryId.conceptsShadow,
        kind: PdfWorksheetKind.conceptSheet,
        title: 'Uzun – Kısa Kavramı',
        instruction: 'UZUN olan çubuğu boya, KISA olanı daire içine al!',
        shapeKey: 'long_short',
      ),
      PdfWorksheetItem(
        id: 'cs_pattern',
        category: PdfCategoryId.conceptsShadow,
        kind: PdfWorksheetKind.patternSheet,
        title: 'Şekil Örüntüsü Tamamlama',
        instruction: 'Her satırdaki şekil sırasını takip et ve boş kutuya sıradaki şekli çiz!',
        shapeKey: 'shapes',
      ),
    ]);

    // 4) OKUMA-YAZMA & HECE
    list.addAll(const [
      PdfWorksheetItem(
        id: 'lit_vowels',
        category: PdfCategoryId.literacy,
        kind: PdfWorksheetKind.letterPracticeRow,
        title: 'Sesli Harfler Yazma Çalışması (A-E-I-İ-O-Ö-U-Ü)',
        instruction: 'Önce kesik harflerin üzerinden geç, sonra boş satırlara kendin yaz!',
        shapeKey: 'A,E,I,İ,O,Ö,U,Ü',
      ),
      PdfWorksheetItem(
        id: 'lit_group1',
        category: PdfCategoryId.literacy,
        kind: PdfWorksheetKind.letterPracticeRow,
        title: 'İlk Okuma Harfleri (E-L-A-K-İ-N)',
        instruction: 'Harfleri kılavuz çizgilerden taşmadan sırayla yaz!',
        shapeKey: 'E,L,A,K,İ,N',
      ),
      PdfWorksheetItem(
        id: 'lit_syllables_1',
        category: PdfCategoryId.literacy,
        kind: PdfWorksheetKind.syllableSheet,
        title: 'Açık Hece Birleştirme (LA-LE-KA-KE-MA-ME)',
        instruction: 'İki harfi birleştirerek heceyi yüksek sesle oku ve yaz!',
        shapeKey: 'open',
      ),
      PdfWorksheetItem(
        id: 'lit_words_1',
        category: PdfCategoryId.literacy,
        kind: PdfWorksheetKind.syllableSheet,
        title: 'İlk Kelimeler Okuma–Yazma (ELMA, ANNE, BABA, ARABA)',
        instruction: 'Kelimeleri heceleyerek oku ve altındaki satıra yaz!',
        shapeKey: 'words',
      ),
    ]);

    // 5) TEMEL MATEMATİK
    list.addAll(const [
      PdfWorksheetItem(
        id: 'math_1_5',
        category: PdfCategoryId.math,
        kind: PdfWorksheetKind.mathNumberWrite,
        title: '1–5 Rakam Yazma & Sayma',
        instruction: 'Rakamların üzerinden geç ve yanındaki daireleri sayarak boya!',
        shapeKey: '1-5',
      ),
      PdfWorksheetItem(
        id: 'math_6_10',
        category: PdfCategoryId.math,
        kind: PdfWorksheetKind.mathNumberWrite,
        title: '6–10 Rakam Yazma & Sayma',
        instruction: 'Rakamların üzerinden geç ve adet kadar şekli boya!',
        shapeKey: '6-10',
      ),
      PdfWorksheetItem(
        id: 'math_count_20',
        category: PdfCategoryId.math,
        kind: PdfWorksheetKind.mathCounting,
        title: '1–20 Eksik Sayıları Tamamlama',
        instruction: '1\'den 20\'ye kadar boş kutulardaki eksik sayıları yaz!',
        shapeKey: '1-20',
      ),
      PdfWorksheetItem(
        id: 'math_add',
        category: PdfCategoryId.math,
        kind: PdfWorksheetKind.mathAddSub,
        title: 'Nesneli Toplama İşlemleri',
        instruction: 'İki gruptaki şekilleri birlikte say ve toplam sonucu kutuya yaz!',
        shapeKey: 'add',
      ),
      PdfWorksheetItem(
        id: 'math_sub',
        category: PdfCategoryId.math,
        kind: PdfWorksheetKind.mathAddSub,
        title: 'Nesneli Çıkarma İşlemleri',
        instruction: 'Üstü çizili şekilleri çıkar, geriye kaç tane kaldığını yaz!',
        shapeKey: 'sub',
      ),
    ]);

    // 6) KES-YAPIŞTIR & MAKAS
    list.addAll(const [
      PdfWorksheetItem(
        id: 'cut_straight',
        category: PdfCategoryId.cutPaste,
        kind: PdfWorksheetKind.cutPasteSheet,
        title: 'Düz Çizgi Makas Çalışması',
        instruction: 'Ebeveyn gözetiminde kesik çizgiler boyunca makasla kes!',
        shapeKey: 'straight',
      ),
      PdfWorksheetItem(
        id: 'cut_zigzag',
        category: PdfCategoryId.cutPaste,
        kind: PdfWorksheetKind.cutPasteSheet,
        title: 'Zikzak Makas Çalışması',
        instruction: 'Zikzak kesik çizgileri takip ederek makasla dikkatlice kes!',
        shapeKey: 'zigzag',
      ),
      PdfWorksheetItem(
        id: 'cut_wave',
        category: PdfCategoryId.cutPaste,
        kind: PdfWorksheetKind.cutPasteSheet,
        title: 'Dalgalı Çizgi Makas Çalışması',
        instruction: 'Kıvrımlı yolları makasla yavaşça keserek el kaslarını güçlendir!',
        shapeKey: 'wave',
      ),
      PdfWorksheetItem(
        id: 'cut_shapes',
        category: PdfCategoryId.cutPaste,
        kind: PdfWorksheetKind.cutPasteSheet,
        title: 'Şekilleri Kes ve Eşleştir',
        instruction: 'Alttaki şekilleri kes ve yukarıdaki aynı şeklin içine yapıştır!',
        shapeKey: 'shapes',
      ),
    ]);

    // 7) KARTLAR & RUTİN PANOSU
    list.addAll(const [
      PdfWorksheetItem(
        id: 'card_needs',
        category: PdfCategoryId.cardsRoutine,
        kind: PdfWorksheetKind.cuttableCards,
        title: 'Kesilebilir Temel İhtiyaç Kartları (AAC)',
        instruction: 'Kartları kesik çizgilerden kesip evde veya sınıfta iletişim kartı olarak kullanın.',
        shapeKey: 'needs',
      ),
      PdfWorksheetItem(
        id: 'card_emotions',
        category: PdfCategoryId.cardsRoutine,
        kind: PdfWorksheetKind.cuttableCards,
        title: 'Kesilebilir Duygu Kartları',
        instruction: 'Mutlu, Üzgün, Kızgın, Şaşkın, Sakin, Yorgun kartlarını kesip duygu çalışması yapın.',
        shapeKey: 'emotions',
      ),
      PdfWorksheetItem(
        id: 'routine_board',
        category: PdfCategoryId.cardsRoutine,
        kind: PdfWorksheetKind.dailyRoutineBoard,
        title: 'Duvara Asılabilir Günlük Rutin Panosu',
        instruction: 'Çıktı alıp çocuğunuzun odasına asın; her tamamlanan adıma tik veya yıldız koyun.',
        shapeKey: 'daily',
      ),
    ]);

    // 8) ÖZEL GÜNLER & FARKINDALIK
    list.addAll(const [
      PdfWorksheetItem(
        id: 'sp_2nisan',
        category: PdfCategoryId.specialDays,
        kind: PdfWorksheetKind.specialDayPoster,
        title: '2 Nisan Otizm Farkındalık Günü Panosu & Boyama',
        instruction: 'Farklılıklarımızla güzeliz! Yıldızları ve kalpleri maviye boya.',
        shapeKey: '2nisan',
        extraText: '2 Nisan Dünya Otizm Farkındalık Günü',
      ),
      PdfWorksheetItem(
        id: 'sp_23nisan',
        category: PdfCategoryId.specialDays,
        kind: PdfWorksheetKind.specialDayPoster,
        title: '23 Nisan Ulusal Egemenlik ve Çocuk Bayramı',
        instruction: 'Bayram balonlarını, yıldızları ve bayrağımızı renklendir!',
        shapeKey: '23nisan',
        extraText: '23 Nisan Ulusal Egemenlik ve Çocuk Bayramı',
      ),
      PdfWorksheetItem(
        id: 'sp_29ekim',
        category: PdfCategoryId.specialDays,
        kind: PdfWorksheetKind.specialDayPoster,
        title: '29 Ekim Cumhuriyet Bayramı Boyama',
        instruction: 'Cumhuriyet Bayramı panosunu kırmızı ve beyazla süsle!',
        shapeKey: '29ekim',
        extraText: '29 Ekim Cumhuriyet Bayramı Kutlu Olsun',
      ),
      PdfWorksheetItem(
        id: 'sp_10kasim',
        category: PdfCategoryId.specialDays,
        kind: PdfWorksheetKind.specialDayPoster,
        title: '10 Kasım Atatürk\'ü Anma Günü Etkinliği',
        instruction: 'Saygı ve sevgiyle anıyoruz — çiçekleri özenle boya.',
        shapeKey: '10kasim',
        extraText: '10 Kasım – Saygı ve Özlemle Anıyoruz',
      ),
      PdfWorksheetItem(
        id: 'sp_3aralik',
        category: PdfCategoryId.specialDays,
        kind: PdfWorksheetKind.specialDayPoster,
        title: '3 Aralık Dünya Engelliler Günü Panosu',
        instruction: 'Sevgi varsa engel yoktur! Kalpleri ve çiçekleri renklendir.',
        shapeKey: '3aralik',
        extraText: '3 Aralık Dünya Engelliler Günü',
      ),
    ]);

    // 9) KİŞİYE ÖZEL SERTİFİKA & ÖDÜL TABLOSU
    list.addAll(const [
      PdfWorksheetItem(
        id: 'cert_aferin',
        category: PdfCategoryId.certificateReward,
        kind: PdfWorksheetKind.certificate,
        title: 'Kişiye Özel "Aferin / Başarı Sertifikası"',
        instruction: 'Çocuğunuzun adını yazın, anında ismine özel A4 başarı belgesi oluşturulsun!',
        shapeKey: 'certificate',
      ),
      PdfWorksheetItem(
        id: 'reward_stars',
        category: PdfCategoryId.certificateReward,
        kind: PdfWorksheetKind.rewardChart,
        title: 'Haftalık Yıldız Ödül Tablosu (Pekiştireç)',
        instruction: 'Buzdolabına veya duvara asın; her gün tamamlanan hedefe yıldız yapıştırın.',
        shapeKey: 'reward',
      ),
    ]);

    return list;
  }
}
