export type PdfCategoryId =
  | "coloring"
  | "dashedTrace"
  | "conceptsShadow"
  | "literacy"
  | "math"
  | "cutPaste"
  | "cardsRoutine"
  | "specialDays"
  | "certificateReward";

export type PdfSubGroup =
  | "all"
  | "letters"
  | "numbers"
  | "animals"
  | "flowers"
  | "fruits"
  | "vegetables"
  | "basicLines";

export type PdfWorksheetKind =
  | "coloringShape"
  | "coloringLetter"
  | "coloringNumber"
  | "dashedShape"
  | "dashedLetter"
  | "dashedNumber"
  | "basicLines"
  | "shadowMatchSheet"
  | "conceptSheet"
  | "patternSheet"
  | "letterPracticeRow"
  | "syllableSheet"
  | "mathNumberWrite"
  | "mathCounting"
  | "mathAddSub"
  | "cutPasteSheet"
  | "cuttableCards"
  | "dailyRoutineBoard"
  | "specialDayPoster"
  | "certificate"
  | "rewardChart";

export interface PdfCategoryMeta {
  id: PdfCategoryId;
  title: string;
  subtitle: string;
  emoji: string;
  gradient: string;
  hasSubGroups?: boolean;
}

export interface PdfWorksheetItem {
  id: string;
  category: PdfCategoryId;
  subGroup: PdfSubGroup;
  kind: PdfWorksheetKind;
  title: string;
  instruction: string;
  shapeKey: string;
  extraText?: string;
  numberValue?: number;
}

export const PDF_SUBGROUP_LABELS: Record<PdfSubGroup, string> = {
  all: "Tümü",
  basicLines: "Temel Çizgiler",
  letters: "Harfler",
  numbers: "Rakamlar",
  animals: "Hayvanlar",
  flowers: "Çiçekler",
  fruits: "Meyveler",
  vegetables: "Sebzeler",
};

export const PDF_CATEGORIES: PdfCategoryMeta[] = [
  {
    id: "coloring",
    title: "Boyama Çalışmaları",
    subtitle: "Harf, rakam, hayvan, çiçek, meyve ve sebze",
    emoji: "🎨",
    gradient: "from-pink-600 to-pink-400",
    hasSubGroups: true,
  },
  {
    id: "dashedTrace",
    title: "Kesik Çizgi Tamamlama",
    subtitle: "Çizgileri birleştir – resim ortaya çıksın",
    emoji: "✏️",
    gradient: "from-violet-600 to-violet-400",
    hasSubGroups: true,
  },
  {
    id: "conceptsShadow",
    title: "Kavram, Gölge & Örüntü",
    subtitle: "Gölge eşleme, büyük-küçük, az-çok, örüntü",
    emoji: "🧩",
    gradient: "from-sky-600 to-sky-400",
  },
  {
    id: "literacy",
    title: "Okuma–Yazma & Hece",
    subtitle: "Harf satırları, hece birleştirme ve kelimeler",
    emoji: "📖",
    gradient: "from-emerald-600 to-emerald-400",
  },
  {
    id: "math",
    title: "Temel Matematik",
    subtitle: "1–20 rakamlar, ritmik sayma, toplama-çıkarma",
    emoji: "🔢",
    gradient: "from-amber-600 to-amber-400",
  },
  {
    id: "cutPaste",
    title: "Kes–Yapıştır & Makas",
    subtitle: "Düz, zikzak ve dalgalı çizgi makas çalışmaları",
    emoji: "✂️",
    gradient: "from-orange-600 to-orange-400",
  },
  {
    id: "cardsRoutine",
    title: "Kartlar & Rutin Panosu",
    subtitle: "Kesilebilir konuşma/duygu kartları ve rutin tablosu",
    emoji: "🗂️",
    gradient: "from-teal-600 to-teal-400",
  },
  {
    id: "specialDays",
    title: "Özel Günler & Panolar",
    subtitle: "2 Nisan Otizm, 23 Nisan, 29 Ekim, 10 Kasım, 3 Aralık",
    emoji: "🇹🇷",
    gradient: "from-rose-600 to-rose-400",
  },
  {
    id: "certificateReward",
    title: "Sertifika & Ödül Tablosu",
    subtitle: "İsme özel Aferin Sertifikası ve Yıldız Çizelgesi",
    emoji: "🏆",
    gradient: "from-indigo-600 to-indigo-400",
  },
];

const ANIMALS: Array<[string, string]> = [
  ["cat", "Kedi"],
  ["dog", "Köpek"],
  ["butterfly", "Kelebek"],
  ["fish", "Balık"],
  ["bird", "Kuş"],
  ["turtle", "Kaplumbağa"],
  ["bee", "Arı"],
  ["elephant", "Fil"],
];

const FLOWERS: Array<[string, string]> = [
  ["daisy", "Papatya"],
  ["tulip", "Lale"],
  ["sunflower", "Ayçiçeği"],
  ["rose", "Gül"],
  ["clover", "Yonca"],
  ["potflower", "Saksı Çiçeği"],
];

const FRUITS: Array<[string, string]> = [
  ["apple", "Elma"],
  ["banana", "Muz"],
  ["strawberry", "Çilek"],
  ["pear", "Armut"],
  ["grapes", "Üzüm"],
  ["cherry", "Kiraz"],
  ["watermelon", "Karpuz"],
  ["orange", "Portakal"],
];

const VEGETABLES: Array<[string, string]> = [
  ["carrot", "Havuç"],
  ["tomato", "Domates"],
  ["corn", "Mısır"],
  ["broccoli", "Brokoli"],
  ["pepper", "Biber"],
  ["eggplant", "Patlıcan"],
  ["pumpkin", "Kabak"],
  ["pea", "Bezelye"],
];

const TURKISH_LETTERS = [
  "A", "B", "C", "Ç", "D", "E", "F", "G", "Ğ", "H",
  "I", "İ", "J", "K", "L", "M", "N", "O", "Ö", "P",
  "R", "S", "Ş", "T", "U", "Ü", "V", "Y", "Z",
];

function buildCatalog(): PdfWorksheetItem[] {
  const list: PdfWorksheetItem[] = [];

  // 1) BOYAMA
  for (const l of TURKISH_LETTERS) {
    list.push({
      id: `col_let_${l}`,
      category: "coloring",
      subGroup: "letters",
      kind: "coloringLetter",
      title: `${l} Harfi Boyama`,
      instruction: `Büyük ve küçük "${l}" harfini dilediğin renklere boya!`,
      shapeKey: l,
    });
  }
  for (let n = 0; n <= 9; n++) {
    list.push({
      id: `col_num_${n}`,
      category: "coloring",
      subGroup: "numbers",
      kind: "coloringNumber",
      title: `${n} Rakamı Boyama`,
      instruction: `${n} rakamını boya ve yanındaki şekilleri sayarak boya!`,
      shapeKey: `${n}`,
      numberValue: n,
    });
  }
  for (const [key, label] of ANIMALS) {
    list.push({
      id: `col_ani_${key}`,
      category: "coloring",
      subGroup: "animals",
      kind: "coloringShape",
      title: `${label} Boyama`,
      instruction: `Sevimli ${label.toLowerCase()} resmini çizgilerden taşmadan boya!`,
      shapeKey: key,
      extraText: label,
    });
  }
  for (const [key, label] of FLOWERS) {
    list.push({
      id: `col_flw_${key}`,
      category: "coloring",
      subGroup: "flowers",
      kind: "coloringShape",
      title: `${label} Boyama`,
      instruction: `Güzel ${label.toLowerCase()} çiçeğini canlı renklerle boya!`,
      shapeKey: key,
      extraText: label,
    });
  }
  for (const [key, label] of FRUITS) {
    list.push({
      id: `col_frt_${key}`,
      category: "coloring",
      subGroup: "fruits",
      kind: "coloringShape",
      title: `${label} Boyama`,
      instruction: `Lezzetli ${label.toLowerCase()} meyvesini boya!`,
      shapeKey: key,
      extraText: label,
    });
  }
  for (const [key, label] of VEGETABLES) {
    list.push({
      id: `col_veg_${key}`,
      category: "coloring",
      subGroup: "vegetables",
      kind: "coloringShape",
      title: `${label} Boyama`,
      instruction: `Sağlıklı ${label.toLowerCase()} sebzesini boya!`,
      shapeKey: key,
      extraText: label,
    });
  }

  // 2) KESİK ÇİZGİ TAMAMLAMA
  list.push(
    {
      id: "tr_line_straight",
      category: "dashedTrace",
      subGroup: "basicLines",
      kind: "basicLines",
      title: "Düz & Yatay Çizgi Çalışması",
      instruction: "Soldan sağa kesik çizgilerin üzerinden kalemle dikkatlice geç!",
      shapeKey: "straight",
    },
    {
      id: "tr_line_wave",
      category: "dashedTrace",
      subGroup: "basicLines",
      kind: "basicLines",
      title: "Dalgalı Çizgi Çalışması",
      instruction: "Dalgalı kesik çizgileri kaldırmadan takip et!",
      shapeKey: "wave",
    },
    {
      id: "tr_line_zigzag",
      category: "dashedTrace",
      subGroup: "basicLines",
      kind: "basicLines",
      title: "Zikzak Çizgi Çalışması",
      instruction: "Köşelerde durarak zikzak çizgileri tamamla!",
      shapeKey: "zigzag",
    }
  );
  for (const l of TURKISH_LETTERS) {
    list.push({
      id: `tr_let_${l}`,
      category: "dashedTrace",
      subGroup: "letters",
      kind: "dashedLetter",
      title: `${l} Harfi Kesik Çizgi`,
      instruction: `Kesik çizgileri birleştirerek "${l}" harfini ortaya çıkar!`,
      shapeKey: l,
    });
  }
  for (let n = 0; n <= 9; n++) {
    list.push({
      id: `tr_num_${n}`,
      category: "dashedTrace",
      subGroup: "numbers",
      kind: "dashedNumber",
      title: `${n} Rakamı Kesik Çizgi`,
      instruction: `Kesik çizgilerin üzerinden geçerek "${n}" rakamını tamamla!`,
      shapeKey: `${n}`,
      numberValue: n,
    });
  }
  for (const [key, label] of ANIMALS) {
    list.push({
      id: `tr_ani_${key}`,
      category: "dashedTrace",
      subGroup: "animals",
      kind: "dashedShape",
      title: `${label} Kesik Çizgi Tamamlama`,
      instruction: `Kesik çizgileri birleştir, ${label.toLowerCase()} ortaya çıksın ve boya!`,
      shapeKey: key,
      extraText: label,
    });
  }
  for (const [key, label] of FLOWERS) {
    list.push({
      id: `tr_flw_${key}`,
      category: "dashedTrace",
      subGroup: "flowers",
      kind: "dashedShape",
      title: `${label} Kesik Çizgi Tamamlama`,
      instruction: `Kesik çizgileri birleştir, ${label.toLowerCase()} çiçeğini tamamla!`,
      shapeKey: key,
      extraText: label,
    });
  }
  for (const [key, label] of FRUITS) {
    list.push({
      id: `tr_frt_${key}`,
      category: "dashedTrace",
      subGroup: "fruits",
      kind: "dashedShape",
      title: `${label} Kesik Çizgi Tamamlama`,
      instruction: `Kesik çizgileri birleştir, ${label.toLowerCase()} resmini tamamla!`,
      shapeKey: key,
      extraText: label,
    });
  }
  for (const [key, label] of VEGETABLES) {
    list.push({
      id: `tr_veg_${key}`,
      category: "dashedTrace",
      subGroup: "vegetables",
      kind: "dashedShape",
      title: `${label} Kesik Çizgi Tamamlama`,
      instruction: `Kesik çizgileri birleştir, ${label.toLowerCase()} resmini tamamla!`,
      shapeKey: key,
      extraText: label,
    });
  }

  // 3) KAVRAM, GÖLGE & ÖRÜNTÜ
  list.push(
    {
      id: "cs_shadow_1",
      category: "conceptsShadow",
      subGroup: "all",
      kind: "shadowMatchSheet",
      title: "Gölge Eşleştirme – Hayvanlar & Meyveler",
      instruction: "Soldaki her şekli sağdaki siyah gölgesiyle çizgi çizerek eşleştir!",
      shapeKey: "set1",
    },
    {
      id: "cs_shadow_2",
      category: "conceptsShadow",
      subGroup: "all",
      kind: "shadowMatchSheet",
      title: "Gölge Eşleştirme – Çiçekler & Sebzeler",
      instruction: "Soldaki nesneleri doğru siyah siluetleriyle birleştir!",
      shapeKey: "set2",
    },
    {
      id: "cs_big_small",
      category: "conceptsShadow",
      subGroup: "all",
      kind: "conceptSheet",
      title: "Büyük – Küçük Kavramı",
      instruction: "Her satırda BÜYÜK olan şekli daire içine al, KÜÇÜK olanı boya!",
      shapeKey: "big_small",
    },
    {
      id: "cs_many_few",
      category: "conceptsShadow",
      subGroup: "all",
      kind: "conceptSheet",
      title: "Az – Çok Kavramı",
      instruction: "Her satırda daha ÇOK nesne bulunan kutuyu işaretle!",
      shapeKey: "many_few",
    },
    {
      id: "cs_long_short",
      category: "conceptsShadow",
      subGroup: "all",
      kind: "conceptSheet",
      title: "Uzun – Kısa Kavramı",
      instruction: "UZUN olan çubuğu boya, KISA olanı daire içine al!",
      shapeKey: "long_short",
    },
    {
      id: "cs_pattern",
      category: "conceptsShadow",
      subGroup: "all",
      kind: "patternSheet",
      title: "Şekil Örüntüsü Tamamlama",
      instruction: "Her satırdaki şekil sırasını takip et ve boş kutuya sıradaki şekli çiz!",
      shapeKey: "shapes",
    }
  );

  // 4) OKUMA-YAZMA & HECE
  list.push(
    {
      id: "lit_vowels",
      category: "literacy",
      subGroup: "all",
      kind: "letterPracticeRow",
      title: "Sesli Harfler Yazma Çalışması (A-E-I-İ-O-Ö-U-Ü)",
      instruction: "Önce kesik harflerin üzerinden geç, sonra boş satırlara kendin yaz!",
      shapeKey: "A,E,I,İ,O,Ö,U,Ü",
    },
    {
      id: "lit_group1",
      category: "literacy",
      subGroup: "all",
      kind: "letterPracticeRow",
      title: "İlk Okuma Harfleri (E-L-A-K-İ-N)",
      instruction: "Harfleri kılavuz çizgilerden taşmadan sırayla yaz!",
      shapeKey: "E,L,A,K,İ,N",
    },
    {
      id: "lit_syllables_1",
      category: "literacy",
      subGroup: "all",
      kind: "syllableSheet",
      title: "Açık Hece Birleştirme (LA-LE-KA-KE-MA-ME)",
      instruction: "İki harfi birleştirerek heceyi yüksek sesle oku ve yaz!",
      shapeKey: "open",
    },
    {
      id: "lit_words_1",
      category: "literacy",
      subGroup: "all",
      kind: "syllableSheet",
      title: "İlk Kelimeler Okuma–Yazma (ELMA, ANNE, BABA, ARABA)",
      instruction: "Kelimeleri heceleyerek oku ve altındaki satıra yaz!",
      shapeKey: "words",
    }
  );

  // 5) TEMEL MATEMATİK
  list.push(
    {
      id: "math_1_5",
      category: "math",
      subGroup: "all",
      kind: "mathNumberWrite",
      title: "1–5 Rakam Yazma & Sayma",
      instruction: "Rakamların üzerinden geç ve yanındaki daireleri sayarak boya!",
      shapeKey: "1-5",
    },
    {
      id: "math_6_10",
      category: "math",
      subGroup: "all",
      kind: "mathNumberWrite",
      title: "6–10 Rakam Yazma & Sayma",
      instruction: "Rakamların üzerinden geç ve adet kadar şekli boya!",
      shapeKey: "6-10",
    },
    {
      id: "math_count_20",
      category: "math",
      subGroup: "all",
      kind: "mathCounting",
      title: "1–20 Eksik Sayıları Tamamlama",
      instruction: "1'den 20'ye kadar boş kutulardaki eksik sayıları yaz!",
      shapeKey: "1-20",
    },
    {
      id: "math_add",
      category: "math",
      subGroup: "all",
      kind: "mathAddSub",
      title: "Nesneli Toplama İşlemleri",
      instruction: "İki gruptaki şekilleri birlikte say ve toplam sonucu kutuya yaz!",
      shapeKey: "add",
    },
    {
      id: "math_sub",
      category: "math",
      subGroup: "all",
      kind: "mathAddSub",
      title: "Nesneli Çıkarma İşlemleri",
      instruction: "Üstü çizili şekilleri çıkar, geriye kaç tane kaldığını yaz!",
      shapeKey: "sub",
    }
  );

  // 6) KES-YAPIŞTIR & MAKAS
  list.push(
    {
      id: "cut_straight",
      category: "cutPaste",
      subGroup: "all",
      kind: "cutPasteSheet",
      title: "Düz Çizgi Makas Çalışması",
      instruction: "Ebeveyn gözetiminde kesik çizgiler boyunca makasla kes!",
      shapeKey: "straight",
    },
    {
      id: "cut_zigzag",
      category: "cutPaste",
      subGroup: "all",
      kind: "cutPasteSheet",
      title: "Zikzak Makas Çalışması",
      instruction: "Zikzak kesik çizgileri takip ederek makasla dikkatlice kes!",
      shapeKey: "zigzag",
    },
    {
      id: "cut_wave",
      category: "cutPaste",
      subGroup: "all",
      kind: "cutPasteSheet",
      title: "Dalgalı Çizgi Makas Çalışması",
      instruction: "Kıvrımlı yolları makasla yavaşça keserek el kaslarını güçlendir!",
      shapeKey: "wave",
    },
    {
      id: "cut_shapes",
      category: "cutPaste",
      subGroup: "all",
      kind: "cutPasteSheet",
      title: "Şekilleri Kes ve Eşleştir",
      instruction: "Alttaki şekilleri kes ve yukarıdaki aynı şeklin içine yapıştır!",
      shapeKey: "shapes",
    }
  );

  // 7) KARTLAR & RUTİN PANOSU
  list.push(
    {
      id: "card_needs",
      category: "cardsRoutine",
      subGroup: "all",
      kind: "cuttableCards",
      title: "Kesilebilir Temel İhtiyaç Kartları (AAC)",
      instruction: "Kartları kesik çizgilerden kesip evde veya sınıfta iletişim kartı olarak kullanın.",
      shapeKey: "needs",
    },
    {
      id: "card_emotions",
      category: "cardsRoutine",
      subGroup: "all",
      kind: "cuttableCards",
      title: "Kesilebilir Duygu Kartları",
      instruction: "Mutlu, Üzgün, Kızgın, Şaşkın, Sakin, Yorgun kartlarını kesip duygu çalışması yapın.",
      shapeKey: "emotions",
    },
    {
      id: "routine_board",
      category: "cardsRoutine",
      subGroup: "all",
      kind: "dailyRoutineBoard",
      title: "Duvara Asılabilir Günlük Rutin Panosu",
      instruction: "Çıktı alıp çocuğunuzun odasına asın; her tamamlanan adıma tik veya yıldız koyun.",
      shapeKey: "daily",
    }
  );

  // 8) ÖZEL GÜNLER
  list.push(
    {
      id: "sp_2nisan",
      category: "specialDays",
      subGroup: "all",
      kind: "specialDayPoster",
      title: "2 Nisan Otizm Farkındalık Günü Panosu & Boyama",
      instruction: "Farklılıklarımızla güzeliz! Yıldızları ve kalpleri maviye boya.",
      shapeKey: "2nisan",
      extraText: "2 Nisan Dünya Otizm Farkındalık Günü",
    },
    {
      id: "sp_23nisan",
      category: "specialDays",
      subGroup: "all",
      kind: "specialDayPoster",
      title: "23 Nisan Ulusal Egemenlik ve Çocuk Bayramı",
      instruction: "Bayram balonlarını, yıldızları ve bayrağımızı renklendir!",
      shapeKey: "23nisan",
      extraText: "23 Nisan Ulusal Egemenlik ve Çocuk Bayramı",
    },
    {
      id: "sp_29ekim",
      category: "specialDays",
      subGroup: "all",
      kind: "specialDayPoster",
      title: "29 Ekim Cumhuriyet Bayramı Boyama",
      instruction: "Cumhuriyet Bayramı panosunu kırmızı ve beyazla süsle!",
      shapeKey: "29ekim",
      extraText: "29 Ekim Cumhuriyet Bayramı Kutlu Olsun",
    },
    {
      id: "sp_10kasim",
      category: "specialDays",
      subGroup: "all",
      kind: "specialDayPoster",
      title: "10 Kasım Atatürk'ü Anma Günü Etkinliği",
      instruction: "Saygı ve sevgiyle anıyoruz — çiçekleri özenle boya.",
      shapeKey: "10kasim",
      extraText: "10 Kasım – Saygı ve Özlemle Anıyoruz",
    },
    {
      id: "sp_3aralik",
      category: "specialDays",
      subGroup: "all",
      kind: "specialDayPoster",
      title: "3 Aralık Dünya Engelliler Günü Panosu",
      instruction: "Sevgi varsa engel yoktur! Kalpleri ve çiçekleri renklendir.",
      shapeKey: "3aralik",
      extraText: "3 Aralık Dünya Engelliler Günü",
    }
  );

  // 9) SERTİFİKA & ÖDÜL TABLOSU
  list.push(
    {
      id: "cert_aferin",
      category: "certificateReward",
      subGroup: "all",
      kind: "certificate",
      title: 'Kişiye Özel "Aferin / Başarı Sertifikası"',
      instruction: "Çocuğunuzun adını yazın, anında ismine özel A4 başarı belgesi oluşturulsun!",
      shapeKey: "certificate",
    },
    {
      id: "reward_stars",
      category: "certificateReward",
      subGroup: "all",
      kind: "rewardChart",
      title: "Haftalık Yıldız Ödül Tablosu (Pekiştireç)",
      instruction: "Buzdolabına veya duvara asın; her gün tamamlanan hedefe yıldız yapıştırın.",
      shapeKey: "reward",
    }
  );

  return list;
}

export const PDF_CATALOG: PdfWorksheetItem[] = buildCatalog();

export function getPdfItems(category: PdfCategoryId, subGroup: PdfSubGroup = "all"): PdfWorksheetItem[] {
  return PDF_CATALOG.filter((item) => {
    if (item.category !== category) return false;
    if (subGroup !== "all" && item.subGroup !== subGroup) return false;
    return true;
  });
}

// =========================================================================
// TRUE VECTOR DASHED GLYPHS (0-9 & A-Z)
// =========================================================================
const GLYPH_DEFS: Record<string, { path: string; sx: number; sy: number }> = {
  "0": { path: "M 90 30 C 42 30, 36 190, 90 190 C 144 190, 138 30, 90 30 Z", sx: 90, sy: 30 },
  "1": { path: "M 58 64 L 94 30 L 94 190 M 60 190 L 128 190", sx: 58, sy: 64 },
  "2": { path: "M 48 68 C 48 26, 136 26, 134 72 C 132 108, 72 146, 46 190 L 138 190", sx: 48, sy: 68 },
  "3": { path: "M 48 56 C 58 26, 134 28, 132 68 C 130 98, 96 106, 78 108 C 108 110, 138 126, 136 156 C 134 194, 58 196, 46 164", sx: 48, sy: 56 },
  "4": { path: "M 116 190 L 116 32 L 42 140 L 142 140", sx: 116, sy: 32 },
  "5": { path: "M 134 32 L 56 32 L 50 102 C 74 86, 138 92, 136 144 C 134 192, 62 198, 46 168", sx: 134, sy: 32 },
  "6": { path: "M 128 42 C 92 22, 46 58, 46 132 C 46 196, 138 196, 136 140 C 134 94, 52 94, 48 138", sx: 128, sy: 42 },
  "7": { path: "M 44 34 L 138 34 L 74 190", sx: 44, sy: 34 },
  "8": { path: "M 90 106 C 48 102, 48 32, 90 32 C 132 32, 132 102, 90 106 C 42 110, 42 190, 90 190 C 138 190, 138 110, 90 106 Z", sx: 90, sy: 32 },
  "9": { path: "M 132 82 C 132 28, 46 28, 46 82 C 46 128, 128 128, 132 82 L 132 132 C 132 182, 86 198, 54 176", sx: 132, sy: 82 },
  A: { path: "M 38 190 L 90 32 L 142 190 M 56 138 L 124 138", sx: 90, sy: 32 },
  B: { path: "M 48 32 L 48 190 M 48 32 L 106 32 C 142 32, 142 106, 102 108 L 48 108 M 48 108 L 112 108 C 148 108, 148 190, 108 190 L 48 190", sx: 48, sy: 32 },
  C: { path: "M 138 62 C 118 24, 44 28, 44 110 C 44 192, 118 198, 138 158", sx: 138, sy: 62 },
  Ç: { path: "M 138 58 C 118 22, 44 26, 44 104 C 44 180, 118 184, 138 148 M 92 178 C 104 192, 96 206, 82 204", sx: 138, sy: 58 },
  D: { path: "M 48 32 L 48 190 M 48 32 L 94 32 C 152 32, 152 190, 94 190 L 48 190", sx: 48, sy: 32 },
  E: { path: "M 136 32 L 50 32 L 50 190 L 136 190 M 50 108 L 122 108", sx: 50, sy: 32 },
  F: { path: "M 136 32 L 50 32 L 50 190 M 50 110 L 122 110", sx: 50, sy: 32 },
  G: { path: "M 138 62 C 118 24, 44 28, 44 110 C 44 192, 124 196, 140 162 L 140 114 L 96 114", sx: 138, sy: 62 },
  Ğ: { path: "M 138 72 C 118 38, 44 42, 44 116 C 44 192, 124 196, 140 164 L 140 120 L 96 120 M 68 22 Q 90 42 112 22", sx: 138, sy: 72 },
  H: { path: "M 46 32 L 46 190 M 134 32 L 134 190 M 46 110 L 134 110", sx: 46, sy: 32 },
  I: { path: "M 90 32 L 90 190 M 64 32 L 116 32 M 64 190 L 116 190", sx: 90, sy: 32 },
  İ: { path: "M 90 56 L 90 190 M 66 56 L 114 56 M 66 190 L 114 190 M 90 22 L 90 32", sx: 90, sy: 56 },
  J: { path: "M 120 32 L 120 144 C 120 192, 54 196, 46 154", sx: 120, sy: 32 },
  K: { path: "M 48 32 L 48 190 M 136 32 L 52 112 L 138 190", sx: 48, sy: 32 },
  L: { path: "M 52 32 L 52 190 L 136 190", sx: 52, sy: 32 },
  M: { path: "M 36 190 L 36 32 L 90 128 L 144 32 L 144 190", sx: 36, sy: 190 },
  N: { path: "M 46 190 L 46 32 L 134 190 L 134 32", sx: 46, sy: 190 },
  O: { path: "M 90 32 C 36 32, 36 190, 90 190 C 144 190, 144 32, 90 32 Z", sx: 90, sy: 32 },
  Ö: { path: "M 90 52 C 38 52, 38 190, 90 190 C 142 190, 142 52, 90 52 Z M 68 24 L 68 32 M 112 24 L 112 32", sx: 90, sy: 52 },
  P: { path: "M 50 190 L 50 32 L 106 32 C 146 32, 146 116, 106 116 L 50 116", sx: 50, sy: 32 },
  R: { path: "M 50 190 L 50 32 L 106 32 C 144 32, 144 112, 106 112 L 50 112 M 96 112 L 138 190", sx: 50, sy: 32 },
  S: { path: "M 134 58 C 122 24, 50 24, 48 68 C 46 112, 138 106, 136 154 C 134 196, 56 196, 44 162", sx: 134, sy: 58 },
  Ş: { path: "M 134 52 C 122 20, 50 20, 48 62 C 46 102, 138 98, 136 144 C 134 182, 56 184, 44 152 M 92 178 C 102 192, 94 206, 80 204", sx: 134, sy: 52 },
  T: { path: "M 38 32 L 142 32 M 90 32 L 90 190", sx: 38, sy: 32 },
  U: { path: "M 48 32 L 48 136 C 48 194, 132 194, 132 136 L 132 32", sx: 48, sy: 32 },
  Ü: { path: "M 48 54 L 48 142 C 48 194, 132 194, 132 142 L 132 54 M 68 24 L 68 34 M 112 24 L 112 34", sx: 48, sy: 54 },
  V: { path: "M 40 32 L 90 190 L 140 32", sx: 40, sy: 32 },
  Y: { path: "M 42 32 L 90 112 L 138 32 M 90 112 L 90 190", sx: 42, sy: 32 },
  Z: { path: "M 44 34 L 136 34 L 44 188 L 138 188", sx: 44, sy: 34 },
};

export function getDashedGlyphSvg(glyph: string, showStartDot = true): string {
  const def = GLYPH_DEFS[glyph] ?? GLYPH_DEFS.A;
  const dot = showStartDot
    ? `<circle cx="${def.sx}" cy="${def.sy}" r="6.5" fill="#10B981" stroke="#FFFFFF" stroke-width="2"/>`
    : "";
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 180 220" width="100%" height="100%">
    <path d="${def.path}" fill="none" stroke="#64748B" stroke-width="3.2" stroke-linecap="round" stroke-linejoin="round" stroke-dasharray="8,8"/>
    ${dot}
  </svg>`;
}

// =========================================================================
// TRUE VECTOR SINGLE-LINE DASHED / COLORED SHAPES (30+ shapes)
// =========================================================================
export function getVectorArtSvg(
  key: string,
  opts: { dashed?: boolean; colored?: boolean } = {}
): string {
  const dashed = Boolean(opts.dashed);
  const colored = Boolean(opts.colored);
  const stroke = dashed ? "#64748B" : "#111827";
  const sw = dashed ? "3.2" : "5.0";
  const dashAttr = dashed ? 'stroke-dasharray="9,8"' : "";
  const common = `stroke="${stroke}" stroke-width="${sw}" stroke-linecap="round" stroke-linejoin="round" ${dashAttr}`;
  const f = (hex: string) => (colored ? hex : "#FFFFFF");

  let body = "";
  switch (key) {
    case "cat":
      body = `<path d="M 195 210 C 245 205, 260 150, 232 135 C 216 126, 206 144, 218 156" fill="none" ${common}/>
        <ellipse cx="145" cy="198" rx="56" ry="52" fill="${f("#FDBA74")}" ${common}/>
        <ellipse cx="118" cy="242" rx="18" ry="12" fill="${f("#FED7AA")}" ${common}/>
        <ellipse cx="172" cy="242" rx="18" ry="12" fill="${f("#FED7AA")}" ${common}/>
        <path d="M 94 106 L 84 44 L 132 76 Z" fill="${f("#FDBA74")}" ${common}/>
        <path d="M 196 106 L 206 44 L 158 76 Z" fill="${f("#FDBA74")}" ${common}/>
        <ellipse cx="145" cy="116" rx="58" ry="50" fill="${f("#FDBA74")}" ${common}/>
        <circle cx="123" cy="108" r="7" fill="${colored ? "#111827" : "#FFFFFF"}" ${common}/>
        <circle cx="167" cy="108" r="7" fill="${colored ? "#111827" : "#FFFFFF"}" ${common}/>
        <path d="M 137 124 L 153 124 L 145 134 Z" fill="${f("#FB7185")}" ${common}/>
        <path d="M 145 134 Q 137 146 127 140 M 145 134 Q 153 146 163 140" fill="none" ${common}/>
        <path d="M 102 122 L 62 116 M 102 132 L 62 136 M 188 122 L 228 116 M 188 132 L 228 136" fill="none" ${common}/>`;
      break;
    case "dog":
      body = `<path d="M 88 92 C 52 96, 46 156, 70 166 C 88 172, 98 140, 96 112 Z" fill="${f("#B45309")}" ${common}/>
        <path d="M 202 92 C 238 96, 244 156, 220 166 C 202 172, 192 140, 194 112 Z" fill="${f("#B45309")}" ${common}/>
        <path d="M 96 170 C 90 228, 108 248, 145 248 C 182 248, 200 228, 194 170 Z" fill="${f("#F59E0B")}" ${common}/>
        <rect x="106" y="158" width="78" height="16" rx="8" fill="${f("#EF4444")}" ${common}/>
        <ellipse cx="145" cy="108" rx="58" ry="54" fill="${f("#FBBF24")}" ${common}/>
        <circle cx="122" cy="96" r="7" fill="${colored ? "#111827" : "#FFFFFF"}" ${common}/>
        <circle cx="168" cy="96" r="7" fill="${colored ? "#111827" : "#FFFFFF"}" ${common}/>
        <ellipse cx="145" cy="120" rx="12" ry="8" fill="${colored ? "#111827" : "#FFFFFF"}" ${common}/>
        <path d="M 145 128 L 145 138 M 132 138 Q 145 148 158 138" fill="none" ${common}/>`;
      break;
    case "butterfly":
      body = `<path d="M 142 132 C 110 50, 32 54, 42 120 C 48 156, 98 158, 140 144 Z" fill="${f("#F472B6")}" ${common}/>
        <path d="M 148 132 C 180 50, 258 54, 248 120 C 242 156, 192 158, 150 144 Z" fill="${f("#F472B6")}" ${common}/>
        <path d="M 140 152 C 92 156, 56 202, 86 232 C 112 254, 140 216, 142 174 Z" fill="${f("#C084FC")}" ${common}/>
        <path d="M 150 152 C 198 156, 234 202, 204 232 C 178 254, 150 216, 148 174 Z" fill="${f("#C084FC")}" ${common}/>
        <circle cx="84" cy="112" r="18" fill="${f("#FDE047")}" ${common}/>
        <circle cx="206" cy="112" r="18" fill="${f("#FDE047")}" ${common}/>
        <ellipse cx="145" cy="162" rx="14" ry="58" fill="${f("#4F46E5")}" ${common}/>
        <circle cx="145" cy="94" r="18" fill="${f("#4F46E5")}" ${common}/>
        <path d="M 136 78 Q 116 44 102 52 M 154 78 Q 174 44 188 52" fill="none" ${common}/>`;
      break;
    case "fish":
      body = `<path d="M 196 146 L 256 96 C 262 128, 262 164, 256 196 Z" fill="${f("#38BDF8")}" ${common}/>
        <path d="M 102 98 C 122 58, 168 62, 178 102 Z" fill="${f("#FBBF24")}" ${common}/>
        <path d="M 118 194 C 134 226, 164 222, 168 192 Z" fill="${f("#FBBF24")}" ${common}/>
        <path d="M 38 146 C 64 82, 168 78, 204 146 C 168 214, 64 210, 38 146 Z" fill="${f("#0EA5E9")}" ${common}/>
        <path d="M 96 98 Q 112 146 96 194 M 134 94 Q 150 146 134 198" fill="none" ${common}/>
        <circle cx="74" cy="134" r="9" fill="#FFFFFF" ${common}/>`;
      break;
    case "bird":
      body = `<path d="M 132 212 L 132 248 M 120 248 L 144 248 M 164 212 L 164 248 M 152 248 L 176 248" fill="none" ${common}/>
        <path d="M 202 154 L 256 124 L 244 176 Z" fill="${f("#0284C7")}" ${common}/>
        <ellipse cx="148" cy="166" rx="64" ry="48" fill="${f("#38BDF8")}" ${common}/>
        <circle cx="96" cy="112" r="38" fill="${f("#38BDF8")}" ${common}/>
        <path d="M 58 106 L 30 116 L 60 126 Z" fill="${f("#F97316")}" ${common}/>
        <circle cx="84" cy="104" r="7" fill="${colored ? "#111827" : "#FFFFFF"}" ${common}/>`;
      break;
    case "turtle":
      body = `<ellipse cx="94" cy="212" rx="22" ry="16" fill="${f("#4ADE80")}" ${common}/>
        <ellipse cx="176" cy="212" rx="22" ry="16" fill="${f("#4ADE80")}" ${common}/>
        <path d="M 60 186 L 34 196 L 62 200 Z" fill="${f("#4ADE80")}" ${common}/>
        <ellipse cx="228" cy="162" rx="30" ry="26" fill="${f("#4ADE80")}" ${common}/>
        <path d="M 58 194 C 58 102, 206 102, 206 194 Z" fill="${f("#16A34A")}" ${common}/>
        <rect x="54" y="188" width="156" height="14" rx="7" fill="${f("#BBF7D0")}" ${common}/>
        <polygon points="132,126 160,144 150,174 114,174 104,144" fill="${f("#86EFAC")}" ${common}/>`;
      break;
    case "bee":
      body = `<ellipse cx="128" cy="92" rx="32" ry="42" fill="${f("#E0F2FE")}" ${common}/>
        <ellipse cx="174" cy="92" rx="32" ry="42" fill="${f("#E0F2FE")}" ${common}/>
        <path d="M 222 158 L 252 162 L 222 168 Z" fill="${f("#111827")}" ${common}/>
        <ellipse cx="148" cy="160" rx="78" ry="52" fill="${f("#FACC15")}" ${common}/>
        <path d="M 122 110 L 122 210 M 154 108 L 154 212 M 186 116 L 186 204" fill="none" ${common}/>
        <circle cx="94" cy="148" r="7" fill="${colored ? "#111827" : "#FFFFFF"}" ${common}/>`;
      break;
    case "elephant":
      body = `<path d="M 96 92 C 36 74, 24 166, 74 184 C 94 190, 102 160, 100 132 Z" fill="${f("#93C5FD")}" ${common}/>
        <path d="M 194 92 C 254 74, 266 166, 216 184 C 196 190, 188 160, 190 132 Z" fill="${f("#93C5FD")}" ${common}/>
        <circle cx="145" cy="126" r="58" fill="${f("#60A5FA")}" ${common}/>
        <path d="M 128 148 C 126 204, 134 248, 168 242 C 186 238, 186 218, 170 218 C 156 218, 160 184, 162 148" fill="${f("#60A5FA")}" ${common}/>
        <circle cx="122" cy="116" r="7" fill="${colored ? "#111827" : "#FFFFFF"}" ${common}/>
        <circle cx="168" cy="116" r="7" fill="${colored ? "#111827" : "#FFFFFF"}" ${common}/>`;
      break;
    case "daisy":
    case "sunflower":
      body = `<path d="M 145 150 L 145 262" fill="none" ${common}/>
        <path d="M 145 214 C 184 190, 212 204, 196 226 C 182 242, 156 232, 145 214 Z" fill="${f("#22C55E")}" ${common}/>
        <path d="M 145 224 C 106 200, 78 214, 94 236 C 108 252, 134 242, 145 224 Z" fill="${f("#22C55E")}" ${common}/>
        <ellipse cx="145" cy="54" rx="22" ry="34" fill="${f(key === "sunflower" ? "#FACC15" : "#FFFFFF")}" ${common}/>
        <ellipse cx="145" cy="166" rx="22" ry="34" fill="${f(key === "sunflower" ? "#FACC15" : "#FFFFFF")}" ${common}/>
        <ellipse cx="89" cy="110" rx="34" ry="22" fill="${f(key === "sunflower" ? "#FACC15" : "#FFFFFF")}" ${common}/>
        <ellipse cx="201" cy="110" rx="34" ry="22" fill="${f(key === "sunflower" ? "#FACC15" : "#FFFFFF")}" ${common}/>
        <ellipse cx="105" cy="70" rx="24" ry="24" fill="${f(key === "sunflower" ? "#FACC15" : "#FFFFFF")}" ${common}/>
        <ellipse cx="185" cy="70" rx="24" ry="24" fill="${f(key === "sunflower" ? "#FACC15" : "#FFFFFF")}" ${common}/>
        <ellipse cx="105" cy="150" rx="24" ry="24" fill="${f(key === "sunflower" ? "#FACC15" : "#FFFFFF")}" ${common}/>
        <ellipse cx="185" cy="150" rx="24" ry="24" fill="${f(key === "sunflower" ? "#FACC15" : "#FFFFFF")}" ${common}/>
        <circle cx="145" cy="110" r="34" fill="${f(key === "sunflower" ? "#92400E" : "#FACC15")}" ${common}/>`;
      break;
    case "tulip":
      body = `<path d="M 145 162 L 145 262" fill="none" ${common}/>
        <path d="M 145 236 C 98 212, 86 178, 108 176 C 128 176, 140 206, 145 236 Z" fill="${f("#22C55E")}" ${common}/>
        <path d="M 145 236 C 192 212, 204 178, 182 176 C 162 176, 150 206, 145 236 Z" fill="${f("#22C55E")}" ${common}/>
        <path d="M 86 62 C 82 138, 104 170, 145 170 C 186 170, 208 138, 204 62 L 174 96 L 145 50 L 116 96 Z" fill="${f("#F43F5E")}" ${common}/>`;
      break;
    case "rose":
      body = `<path d="M 145 162 L 145 262" fill="none" ${common}/>
        <path d="M 145 216 C 186 196, 206 212, 188 232 C 174 246, 154 232, 145 216 Z" fill="${f("#22C55E")}" ${common}/>
        <circle cx="145" cy="108" r="56" fill="${f("#FB7185")}" ${common}/>
        <path d="M 145 108 C 145 92, 165 92, 165 108 C 165 130, 125 134, 122 108 C 118 78, 174 72, 182 108 C 188 144, 114 152, 106 108" fill="none" ${common}/>`;
      break;
    case "clover":
      body = `<path d="M 145 156 Q 145 224 128 262" fill="none" ${common}/>
        <circle cx="145" cy="78" r="32" fill="${f("#22C55E")}" ${common}/>
        <circle cx="145" cy="166" r="32" fill="${f("#22C55E")}" ${common}/>
        <circle cx="101" cy="122" r="32" fill="${f("#22C55E")}" ${common}/>
        <circle cx="189" cy="122" r="32" fill="${f("#22C55E")}" ${common}/>`;
      break;
    case "potflower":
      body = `<path d="M 94 176 L 196 176 L 180 256 L 110 256 Z" fill="${f("#EA580C")}" ${common}/>
        <rect x="84" y="160" width="122" height="22" rx="8" fill="${f("#F97316")}" ${common}/>
        <path d="M 145 160 L 145 96" fill="none" ${common}/>
        <circle cx="145" cy="54" r="22" fill="${f("#F472B6")}" ${common}/>
        <circle cx="110" cy="80" r="22" fill="${f("#F472B6")}" ${common}/>
        <circle cx="180" cy="80" r="22" fill="${f("#F472B6")}" ${common}/>
        <circle cx="122" cy="116" r="22" fill="${f("#F472B6")}" ${common}/>
        <circle cx="168" cy="116" r="22" fill="${f("#F472B6")}" ${common}/>
        <circle cx="145" cy="88" r="22" fill="${f("#FACC15")}" ${common}/>`;
      break;
    case "apple":
      body = `<path d="M 145 84 Q 148 52 160 44" fill="none" ${common}/>
        <path d="M 154 66 C 182 44, 212 58, 198 78 C 184 92, 162 82, 154 66 Z" fill="${f("#22C55E")}" ${common}/>
        <path d="M 145 92 C 110 70, 56 96, 62 158 C 68 220, 112 254, 145 238 C 178 254, 222 220, 228 158 C 234 96, 180 70, 145 92 Z" fill="${f("#EF4444")}" ${common}/>`;
      break;
    case "banana":
      body = `<path d="M 60 198 C 102 252, 206 232, 232 134 C 242 96, 234 64, 220 52 L 204 64 C 206 116, 168 184, 72 182 Z" fill="${f("#FACC15")}" ${common}/>`;
      break;
    case "strawberry":
      body = `<path d="M 145 248 C 96 226, 64 156, 78 106 C 90 74, 198 74, 212 106 C 226 156, 194 226, 145 248 Z" fill="${f("#F43F5E")}" ${common}/>
        <path d="M 94 94 L 116 74 L 145 94 L 174 74 L 196 94 L 170 108 L 145 98 L 120 108 Z" fill="${f("#22C55E")}" ${common}/>`;
      break;
    case "pear":
      body = `<path d="M 145 64 L 152 38" fill="none" ${common}/>
        <path d="M 150 56 C 176 42, 198 54, 186 70 C 174 82, 158 72, 150 56 Z" fill="${f("#22C55E")}" ${common}/>
        <path d="M 145 66 C 118 66, 108 102, 102 132 C 94 166, 72 186, 82 222 C 92 254, 198 254, 208 222 C 218 186, 196 166, 188 132 C 182 102, 172 66, 145 66 Z" fill="${f("#A3E635")}" ${common}/>`;
      break;
    case "grapes":
      body = `<path d="M 145 80 L 145 44" fill="none" ${common}/>
        <circle cx="105" cy="108" r="24" fill="${f("#9333EA")}" ${common}/>
        <circle cx="145" cy="108" r="24" fill="${f("#9333EA")}" ${common}/>
        <circle cx="185" cy="108" r="24" fill="${f("#9333EA")}" ${common}/>
        <circle cx="122" cy="146" r="24" fill="${f("#A855F7")}" ${common}/>
        <circle cx="168" cy="146" r="24" fill="${f("#A855F7")}" ${common}/>
        <circle cx="145" cy="184" r="24" fill="${f("#9333EA")}" ${common}/>
        <circle cx="145" cy="222" r="22" fill="${f("#A855F7")}" ${common}/>`;
      break;
    case "cherry":
      body = `<path d="M 96 164 Q 124 88 148 56 Q 172 88 194 164" fill="none" ${common}/>
        <path d="M 148 56 C 178 40, 212 56, 196 78 C 180 92, 158 76, 148 56 Z" fill="${f("#22C55E")}" ${common}/>
        <circle cx="96" cy="198" r="42" fill="${f("#DC2626")}" ${common}/>
        <circle cx="194" cy="198" r="42" fill="${f("#DC2626")}" ${common}/>`;
      break;
    case "watermelon":
      body = `<path d="M 40 166 C 56 242, 234 242, 250 166 L 145 66 Z" fill="${f("#16A34A")}" ${common}/>
        <path d="M 58 164 C 74 220, 216 220, 232 164 L 145 80 Z" fill="${f("#F43F5E")}" ${common}/>`;
      break;
    case "orange":
      body = `<path d="M 145 78 L 145 48" fill="none" ${common}/>
        <path d="M 145 62 C 176 44, 206 58, 190 78 C 176 90, 156 78, 145 62 Z" fill="${f("#22C55E")}" ${common}/>
        <circle cx="145" cy="162" r="82" fill="${f("#FB923C")}" ${common}/>`;
      break;
    case "carrot":
      body = `<path d="M 145 92 C 122 44, 96 50, 114 86 M 145 92 C 145 38, 145 38, 145 86 M 145 92 C 168 44, 194 50, 176 86" fill="none" ${common}/>
        <path d="M 102 96 C 120 82, 170 82, 188 96 L 154 252 C 150 262, 140 262, 136 252 Z" fill="${f("#F97316")}" ${common}/>`;
      break;
    case "tomato":
      body = `<ellipse cx="145" cy="166" rx="84" ry="74" fill="${f("#EF4444")}" ${common}/>
        <path d="M 145 92 L 145 58 M 145 92 L 114 78 L 128 104 L 145 94 L 162 104 L 176 78 Z" fill="${f("#22C55E")}" ${common}/>`;
      break;
    case "corn":
      body = `<ellipse cx="145" cy="134" rx="44" ry="86" fill="${f("#FACC15")}" ${common}/>
        <path d="M 145 236 C 92 232, 66 178, 86 130 C 102 162, 114 198, 145 216 Z" fill="${f("#22C55E")}" ${common}/>
        <path d="M 145 236 C 198 232, 224 178, 204 130 C 188 162, 176 198, 145 216 Z" fill="${f("#22C55E")}" ${common}/>`;
      break;
    case "broccoli":
      body = `<path d="M 118 156 L 172 156 L 164 252 L 126 252 Z" fill="${f("#86EFAC")}" ${common}/>
        <circle cx="96" cy="128" r="38" fill="${f("#16A34A")}" ${common}/>
        <circle cx="194" cy="128" r="38" fill="${f("#16A34A")}" ${common}/>
        <circle cx="122" cy="86" r="40" fill="${f("#22C55E")}" ${common}/>
        <circle cx="168" cy="86" r="40" fill="${f("#22C55E")}" ${common}/>
        <circle cx="145" cy="118" r="42" fill="${f("#16A34A")}" ${common}/>`;
      break;
    case "pepper":
      body = `<path d="M 145 84 Q 148 54 162 46" fill="none" ${common}/>
        <path d="M 114 90 C 78 88, 72 150, 86 206 C 98 248, 132 252, 145 238 C 158 252, 192 248, 204 206 C 218 150, 212 88, 176 90 C 160 90, 152 100, 145 100 C 138 100, 130 90, 114 90 Z" fill="${f("#22C55E")}" ${common}/>`;
      break;
    case "eggplant":
      body = `<path d="M 145 88 C 122 90, 108 128, 96 170 C 82 220, 112 254, 150 250 C 194 246, 210 202, 196 154 C 184 114, 168 88, 145 88 Z" fill="${f("#7E22CE")}" ${common}/>
        <path d="M 116 96 L 145 72 L 174 96 L 158 112 L 145 98 L 132 112 Z" fill="${f("#22C55E")}" ${common}/>
        <path d="M 145 72 L 145 46" fill="none" ${common}/>`;
      break;
    case "pumpkin":
      body = `<rect x="134" y="48" width="22" height="36" rx="6" fill="${f("#15803D")}" ${common}/>
        <ellipse cx="96" cy="166" rx="46" ry="74" fill="${f("#F97316")}" ${common}/>
        <ellipse cx="194" cy="166" rx="46" ry="74" fill="${f("#F97316")}" ${common}/>
        <ellipse cx="145" cy="166" rx="48" ry="82" fill="${f("#FB923C")}" ${common}/>`;
      break;
    case "pea":
      body = `<path d="M 46 152 C 86 92, 204 92, 244 152 C 204 212, 86 212, 46 152 Z" fill="${f("#22C55E")}" ${common}/>
        <circle cx="98" cy="152" r="22" fill="${f("#86EFAC")}" ${common}/>
        <circle cx="145" cy="152" r="22" fill="${f("#86EFAC")}" ${common}/>
        <circle cx="192" cy="152" r="22" fill="${f("#86EFAC")}" ${common}/>`;
      break;
    case "need_eat":
      body = `<circle cx="145" cy="152" r="72" fill="${f("#FEF3C7")}" ${common}/>
        <circle cx="145" cy="152" r="48" fill="${f("#FDE68A")}" ${common}/>
        <path d="M 52 94 L 52 216 M 42 94 L 42 130 Q 52 142 62 130 L 62 94" fill="none" ${common}/>
        <ellipse cx="238" cy="112" rx="14" ry="22" fill="${f("#CBD5E1")}" ${common}/>
        <path d="M 238 134 L 238 216" fill="none" ${common}/>
        <circle cx="132" cy="144" r="14" fill="${f("#EF4444")}" ${common}/>
        <circle cx="160" cy="158" r="14" fill="${f("#22C55E")}" ${common}/>`;
      break;
    case "need_water":
      body = `<path d="M 164 88 L 194 42 L 222 46" fill="none" stroke="#EF4444" stroke-width="8" stroke-linecap="round"/>
        <path d="M 92 86 L 198 86 L 182 238 L 108 238 Z" fill="${f("#E0F2FE")}" ${common}/>
        <path d="M 98 132 L 192 132 L 182 234 L 108 234 Z" fill="${f("#38BDF8")}" ${common}/>`;
      break;
    case "need_sleep":
      body = `<rect x="44" y="164" width="202" height="44" rx="10" fill="${f("#818CF8")}" ${common}/>
        <rect x="44" y="122" width="22" height="106" rx="6" fill="${f("#4F46E5")}" ${common}/>
        <rect x="224" y="154" width="22" height="74" rx="6" fill="${f("#4F46E5")}" ${common}/>
        <ellipse cx="94" cy="152" rx="28" ry="14" fill="#FFFFFF" ${common}/>
        <path d="M 206 60 C 178 66, 178 112, 212 116 C 194 102, 194 74, 206 60 Z" fill="${f("#FACC15")}" ${common}/>`;
      break;
    case "need_play":
      body = `<rect x="64" y="148" width="76" height="76" rx="12" fill="${f("#F43F5E")}" ${common}/>
        <rect x="150" y="148" width="76" height="76" rx="12" fill="${f("#38BDF8")}" ${common}/>
        <rect x="108" y="68" width="76" height="76" rx="12" fill="${f("#FACC15")}" ${common}/>`;
      break;
    case "need_toilet":
      body = `<rect x="86" y="62" width="118" height="74" rx="12" fill="${f("#E0F2FE")}" ${common}/>
        <path d="M 86 136 L 204 136 C 204 198, 178 214, 145 214 C 112 214, 86 198, 86 136 Z" fill="#FFFFFF" ${common}/>
        <rect x="116" y="214" width="58" height="32" rx="6" fill="${f("#BAE6FD")}" ${common}/>`;
      break;
    case "need_help":
      body = `<circle cx="145" cy="145" r="88" fill="${f("#FEF3C7")}" ${common}/>
        <path d="M 145 206 C 84 166, 76 96, 118 88 C 134 86, 145 104, 145 112 C 145 104, 156 86, 172 88 C 214 96, 206 166, 145 206 Z" fill="${f("#F43F5E")}" ${common}/>`;
      break;
    case "emo_happy":
      body = `<circle cx="145" cy="145" r="90" fill="${f("#FDE047")}" ${common}/>
        <circle cx="112" cy="126" r="10" fill="#111827"/>
        <circle cx="178" cy="126" r="10" fill="#111827"/>
        <path d="M 102 162 Q 145 204 188 162" fill="none" ${common}/>`;
      break;
    case "emo_sad":
      body = `<circle cx="145" cy="145" r="90" fill="${f("#93C5FD")}" ${common}/>
        <circle cx="112" cy="126" r="10" fill="#111827"/>
        <circle cx="178" cy="126" r="10" fill="#111827"/>
        <path d="M 106 188 Q 145 154 184 188" fill="none" ${common}/>
        <path d="M 184 148 C 176 162, 176 174, 184 174 C 192 174, 192 162, 184 148 Z" fill="#0284C7"/>`;
      break;
    case "emo_angry":
      body = `<circle cx="145" cy="145" r="90" fill="${f("#FCA5A5")}" ${common}/>
        <path d="M 96 106 L 128 118 M 194 106 L 162 118" fill="none" ${common}/>
        <circle cx="112" cy="130" r="10" fill="#111827"/>
        <circle cx="178" cy="130" r="10" fill="#111827"/>
        <path d="M 110 184 Q 145 162 180 184" fill="none" ${common}/>`;
      break;
    case "emo_surprised":
      body = `<circle cx="145" cy="145" r="90" fill="${f("#DDD6FE")}" ${common}/>
        <circle cx="112" cy="122" r="11" fill="#111827"/>
        <circle cx="178" cy="122" r="11" fill="#111827"/>
        <ellipse cx="145" cy="176" rx="18" ry="24" fill="#FFFFFF" ${common}/>`;
      break;
    case "emo_calm":
      body = `<circle cx="145" cy="145" r="90" fill="${f("#A7F3D0")}" ${common}/>
        <path d="M 96 130 Q 112 118 128 130 M 162 130 Q 178 118 194 130" fill="none" ${common}/>
        <path d="M 118 170 Q 145 186 172 170" fill="none" ${common}/>`;
      break;
    case "emo_tired":
      body = `<circle cx="145" cy="145" r="90" fill="${f("#FDE68A")}" ${common}/>
        <path d="M 96 134 L 128 134 M 162 134 L 194 134" fill="none" ${common}/>
        <ellipse cx="145" cy="178" rx="14" ry="10" fill="#FFFFFF" ${common}/>`;
      break;
    default:
      body = `<circle cx="145" cy="145" r="82" fill="${f("#38BDF8")}" ${common}/>`;
  }

  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 290 290" width="100%" height="100%">${body}</svg>`;
}
