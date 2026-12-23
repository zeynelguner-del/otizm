export type AttentionStage = "stage1" | "stage2" | "stage3";

export type AttentionExerciseType =
  | "oddOneOut"
  | "shadowMatch"
  | "relatedMatch"
  | "partWhole"
  | "concepts"
  | "patternSequence"
  | "pathTracing"
  | "audioDirective";

export type TracePathShape = "straight" | "gentleWave" | "arc" | "zigzag" | "loopCurve";

export interface AttentionOption {
  emoji: string;
  label: string;
  scale?: number;
  repeatCount?: number;
  spatialTag?: "top" | "bottom";
  barFraction?: number;
}

export interface AttentionQuestion {
  id: string;
  stage: AttentionStage;
  type: AttentionExerciseType;
  prompt: string;
  spokenPrompt: string;
  parentTip: string;
  targetEmoji?: string;
  targetLabel?: string;
  sequenceItems?: string[];
  options?: AttentionOption[];
  correctIndex?: number;
  orderedTargetIndices?: number[];
  pathShape?: TracePathShape;
  startEmoji?: string;
  endEmoji?: string;
}

export const ATTENTION_STAGES: Record<
  AttentionStage,
  { title: string; ageRange: string; subtitle: string; badgeClass: string; accent: string }
> = {
  stage1: {
    title: "1. Aşama",
    ageRange: "2–3 Yaş · Başlangıç",
    subtitle: "Büyük figürler, 2 seçenekli net yönergeler ve geniş yollar",
    badgeClass: "bg-emerald-600 text-white",
    accent: "#10B981",
  },
  stage2: {
    title: "2. Aşama",
    ageRange: "3–4 Yaş · Gelişim",
    subtitle: "3–4 seçenekli ayırt etme, gölge eşleme ve temel kavramlar",
    badgeClass: "bg-blue-600 text-white",
    accent: "#2563EB",
  },
  stage3: {
    title: "3. Aşama",
    ageRange: "4–6 Yaş · İleri Odak",
    subtitle: "Örüntü, olay sıralama ve iki adımlı dikkat görevleri",
    badgeClass: "bg-violet-600 text-white",
    accent: "#7C3AED",
  },
};

export const EXERCISE_TYPES: Array<{
  type: AttentionExerciseType;
  title: string;
  shortDesc: string;
  emoji: string;
  gradient: string;
}> = [
  {
    type: "oddOneOut",
    title: "Farklı Olanı Bul",
    shortDesc: "Görsel dikkat ve ayırt etme",
    emoji: "🔍",
    gradient: "from-sky-600 to-sky-400",
  },
  {
    type: "shadowMatch",
    title: "Gölge Eşleştirme",
    shortDesc: "Şekil–zemin algısı",
    emoji: "🌗",
    gradient: "from-indigo-600 to-indigo-400",
  },
  {
    type: "relatedMatch",
    title: "İlişkili Eşleştirme",
    shortDesc: "Mantıksal bağ kurma",
    emoji: "🔗",
    gradient: "from-pink-600 to-pink-400",
  },
  {
    type: "partWhole",
    title: "Parça–Bütün",
    shortDesc: "Eksik parçayı tamamlama",
    emoji: "🧩",
    gradient: "from-amber-600 to-amber-400",
  },
  {
    type: "concepts",
    title: "Temel Kavramlar",
    shortDesc: "Büyük–küçük, az–çok, alt–üst",
    emoji: "⚖️",
    gradient: "from-emerald-600 to-emerald-400",
  },
  {
    type: "patternSequence",
    title: "Örüntü & Sıralama",
    shortDesc: "Planlama ve ardışıklık",
    emoji: "✨",
    gradient: "from-violet-600 to-violet-400",
  },
  {
    type: "pathTracing",
    title: "Parmakla Yol Takibi",
    shortDesc: "El–göz koordinasyonu",
    emoji: "✏️",
    gradient: "from-orange-600 to-orange-400",
  },
  {
    type: "audioDirective",
    title: "Sesli Yönerge",
    shortDesc: "İşitsel dikkat ve dinleme",
    emoji: "🎧",
    gradient: "from-teal-600 to-teal-400",
  },
];

export const ATTENTION_QUESTIONS: AttentionQuestion[] = [
  // 1. ODD ONE OUT
  {
    id: "s1_odd_1",
    stage: "stage1",
    type: "oddOneOut",
    prompt: "Farklı olan meyveyi bul!",
    spokenPrompt: "Hangisi farklı? Farklı olan meyveye dokun.",
    parentTip: "Önce aynı olan elmaları parmağınızla gösterip adını söyleyin.",
    options: [
      { emoji: "🍎", label: "Elma" },
      { emoji: "🍌", label: "Muz" },
      { emoji: "🍎", label: "Elma" },
    ],
    correctIndex: 1,
  },
  {
    id: "s1_odd_2",
    stage: "stage1",
    type: "oddOneOut",
    prompt: "Farklı olan hayvanı bul!",
    spokenPrompt: "Hangisi farklı hayvan? Farklı olana dokun.",
    parentTip: "Hayvan seslerini taklit ederek dikkatini çekebilirsiniz.",
    options: [
      { emoji: "🐱", label: "Kedi" },
      { emoji: "🐱", label: "Kedi" },
      { emoji: "🐶", label: "Köpek" },
    ],
    correctIndex: 2,
  },
  {
    id: "s2_odd_1",
    stage: "stage2",
    type: "oddOneOut",
    prompt: "Diğerlerinden farklı olanı bul!",
    spokenPrompt: "Dikkatlice bak, diğerlerinden farklı olan hangisi?",
    parentTip: "Çocuğunuza her seçeneğe sırayla bakması için 3 saniye zaman tanıyın.",
    options: [
      { emoji: "🚗", label: "Araba" },
      { emoji: "🚗", label: "Araba" },
      { emoji: "✈️", label: "Uçak" },
      { emoji: "🚗", label: "Araba" },
    ],
    correctIndex: 2,
  },
  {
    id: "s2_odd_2",
    stage: "stage2",
    type: "oddOneOut",
    prompt: "Rengi farklı olan kalbi bul!",
    spokenPrompt: "Rengi farklı olan kalbe dokun.",
    parentTip: "Renk isimlerini birlikte yüksek sesle tekrar edin.",
    options: [
      { emoji: "❤️", label: "Kırmızı" },
      { emoji: "💙", label: "Mavi" },
      { emoji: "❤️", label: "Kırmızı" },
      { emoji: "❤️", label: "Kırmızı" },
    ],
    correctIndex: 1,
  },
  {
    id: "s3_odd_1",
    stage: "stage3",
    type: "oddOneOut",
    prompt: "Meyve olmayanı bul!",
    spokenPrompt: "Üç tanesi meyve, bir tanesi farklı. Meyve olmayanı bul!",
    parentTip: "Neden farklı olduğunu (yenilen/giyilen gibi) kısa cümleyle konuşun.",
    options: [
      { emoji: "🍓", label: "Çilek" },
      { emoji: "🍇", label: "Üzüm" },
      { emoji: "👟", label: "Ayakkabı" },
      { emoji: "🍐", label: "Armut" },
    ],
    correctIndex: 2,
  },
  {
    id: "s3_odd_2",
    stage: "stage3",
    type: "oddOneOut",
    prompt: "Denizde yaşamayan hayvanı bul!",
    spokenPrompt: "Hangisi denizde yaşamaz? Dikkatlice bul!",
    parentTip: "Her hayvanın nerede yaşadığını birlikte söyleyin.",
    options: [
      { emoji: "🐟", label: "Balık" },
      { emoji: "🐙", label: "Ahtapot" },
      { emoji: "🐳", label: "Balina" },
      { emoji: "🦁", label: "Aslan" },
    ],
    correctIndex: 3,
  },

  // 2. SHADOW MATCH
  {
    id: "s1_sh_1",
    stage: "stage1",
    type: "shadowMatch",
    prompt: "Bu gölge hangi hayvana ait?",
    spokenPrompt: "Yukarıdaki siyah gölge kimin? Doğru hayvanı seç!",
    parentTip: "Gölgenin kulak ve kuyruk şekline dikkat çekin.",
    targetEmoji: "🐘",
    targetLabel: "Gölgeyi Eşleştir",
    options: [
      { emoji: "🐘", label: "Fil" },
      { emoji: "🐟", label: "Balık" },
    ],
    correctIndex: 0,
  },
  {
    id: "s1_sh_2",
    stage: "stage1",
    type: "shadowMatch",
    prompt: "Bu gölge hangi meyvenin?",
    spokenPrompt: "Siyah gölge hangi meyveye benziyor? Dokun!",
    parentTip: "Şeklin yuvarlak mı uzun mu olduğunu sorun.",
    targetEmoji: "🍌",
    targetLabel: "Gölgeyi Eşleştir",
    options: [
      { emoji: "🍎", label: "Elma" },
      { emoji: "🍌", label: "Muz" },
    ],
    correctIndex: 1,
  },
  {
    id: "s2_sh_1",
    stage: "stage2",
    type: "shadowMatch",
    prompt: "Gölgenin sahibini bul!",
    spokenPrompt: "Bu gölge hangi canlıya ait? Bul ve dokun.",
    parentTip: "Kanat şekline bakarak ayırt etmesine rehberlik edin.",
    targetEmoji: "🦋",
    targetLabel: "Gölgeyi Eşleştir",
    options: [
      { emoji: "🐢", label: "Kaplumbağa" },
      { emoji: "🦋", label: "Kelebek" },
      { emoji: "🐶", label: "Köpek" },
    ],
    correctIndex: 1,
  },
  {
    id: "s2_sh_2",
    stage: "stage2",
    type: "shadowMatch",
    prompt: "Bu gölge hangi aracın?",
    spokenPrompt: "Gölgeye dikkatlice bak, hangi araç bu?",
    parentTip: "Gölgeyi ve seçenekleri parmağınızla karşılaştırın.",
    targetEmoji: "🚀",
    targetLabel: "Gölgeyi Eşleştir",
    options: [
      { emoji: "🚗", label: "Araba" },
      { emoji: "⛵", label: "Tekne" },
      { emoji: "🚀", label: "Roket" },
    ],
    correctIndex: 2,
  },
  {
    id: "s3_sh_1",
    stage: "stage3",
    type: "shadowMatch",
    prompt: "Doğru gölge eşini bul!",
    spokenPrompt: "Dört seçenek arasından gölgenin tam eşini bul!",
    parentTip: "Benzer şekiller arasındaki küçük ayrıntıları fark etmesini bekleyin.",
    targetEmoji: "🦖",
    targetLabel: "Gölgeyi Eşleştir",
    options: [
      { emoji: "🦒", label: "Zürafa" },
      { emoji: "🦖", label: "Dinozor" },
      { emoji: "🦘", label: "Kanguru" },
      { emoji: "🐎", label: "At" },
    ],
    correctIndex: 1,
  },
  {
    id: "s3_sh_2",
    stage: "stage3",
    type: "shadowMatch",
    prompt: "Bu gölge hangi nesneye ait?",
    spokenPrompt: "Gölgeye bak ve doğru nesneyi seç.",
    parentTip: "Şemsiyenin sap ve kubbe kıvrımını incelemesini isteyin.",
    targetEmoji: "☂️",
    targetLabel: "Gölgeyi Eşleştir",
    options: [
      { emoji: "🍄", label: "Mantar" },
      { emoji: "🌳", label: "Ağaç" },
      { emoji: "☂️", label: "Şemsiye" },
      { emoji: "🎈", label: "Balon" },
    ],
    correctIndex: 2,
  },

  // 3. RELATED MATCH
  {
    id: "s1_rel_1",
    stage: "stage1",
    type: "relatedMatch",
    prompt: "Tavşan ne yemeyi sever?",
    spokenPrompt: "Tavşan ne yemeyi sever? Doğru olanı seç!",
    parentTip: "Günlük hayattan bildiği basit ilişkileri sesli söyleyin.",
    targetEmoji: "🐰",
    targetLabel: "Tavşan",
    options: [
      { emoji: "🥕", label: "Havuç" },
      { emoji: "👟", label: "Ayakkabı" },
    ],
    correctIndex: 0,
  },
  {
    id: "s1_rel_2",
    stage: "stage1",
    type: "relatedMatch",
    prompt: "Yağmur yağınca hangisini açarız?",
    spokenPrompt: "Yağmur yağınca ıslanmamak için hangisini açarız?",
    parentTip: "Yağmur ve şemsiye kelimelerini birlikte tekrarlayın.",
    targetEmoji: "🌧️",
    targetLabel: "Yağmur",
    options: [
      { emoji: "🍦", label: "Dondurma" },
      { emoji: "☂️", label: "Şemsiye" },
    ],
    correctIndex: 1,
  },
  {
    id: "s2_rel_1",
    stage: "stage2",
    type: "relatedMatch",
    prompt: "Arı ne yapar?",
    spokenPrompt: "Arı hangi yiyeceği yapar? Bul ve dokun.",
    parentTip: "Arının çiçeklerden bal yaptığını kısaca anlatın.",
    targetEmoji: "🐝",
    targetLabel: "Arı",
    options: [
      { emoji: "🍯", label: "Bal" },
      { emoji: "🧀", label: "Peynir" },
      { emoji: "🍞", label: "Ekmek" },
    ],
    correctIndex: 0,
  },
  {
    id: "s2_rel_2",
    stage: "stage2",
    type: "relatedMatch",
    prompt: "Dişlerimizi hangisiyle fırçalarız?",
    spokenPrompt: "Dişlerimizi temizlemek için hangisini kullanırız?",
    parentTip: "Kendi diş fırçalama rutinini hatırlatın.",
    targetEmoji: "🦷",
    targetLabel: "Diş",
    options: [
      { emoji: "✏️", label: "Kalem" },
      { emoji: "🪥", label: "Diş Fırçası" },
      { emoji: "🥄", label: "Kaşık" },
    ],
    correctIndex: 1,
  },
  {
    id: "s3_rel_1",
    stage: "stage3",
    type: "relatedMatch",
    prompt: "Kilit ne ile açılır?",
    spokenPrompt: "Bu kilidi açmak için hangisi gerekir?",
    parentTip: "Ev kapısını açarken anahtar kullandığınızı örnek verin.",
    targetEmoji: "🔒",
    targetLabel: "Kilit",
    options: [
      { emoji: "🔨", label: "Çekiç" },
      { emoji: "🔑", label: "Anahtar" },
      { emoji: "✂️", label: "Makas" },
      { emoji: "📏", label: "Cetvel" },
    ],
    correctIndex: 1,
  },
  {
    id: "s3_rel_2",
    stage: "stage3",
    type: "relatedMatch",
    prompt: "Çorba hangi gereçle içilir?",
    spokenPrompt: "Sıcak çorbayı hangisiyle içeriz?",
    parentTip: "Mutfak eşyalarının görevlerini kısaca konuşun.",
    targetEmoji: "🍲",
    targetLabel: "Çorba",
    options: [
      { emoji: "🍴", label: "Çatal" },
      { emoji: "🔪", label: "Bıçak" },
      { emoji: "🥄", label: "Kaşık" },
      { emoji: "🧹", label: "Süpürge" },
    ],
    correctIndex: 2,
  },

  // 4. PART-WHOLE
  {
    id: "s1_pw_1",
    stage: "stage1",
    type: "partWhole",
    prompt: "Arabanın hareket etmesi için hangi parça lazım?",
    spokenPrompt: "Araba neyin üstünde gider? Doğru parçayı seç!",
    parentTip: "Tekerleğin yuvarlak olduğunu ve döndüğünü gösterin.",
    targetEmoji: "🚗",
    targetLabel: "Araba + ?",
    options: [
      { emoji: "🛞", label: "Tekerlek" },
      { emoji: "🍎", label: "Elma" },
    ],
    correctIndex: 0,
  },
  {
    id: "s1_pw_2",
    stage: "stage1",
    type: "partWhole",
    prompt: "Ağacın dalında ne büyür?",
    spokenPrompt: "Ağacın dallarında hangisi bulunur?",
    parentTip: "Ağaç–yaprak bütün ilişkisini birlikte söyleyin.",
    targetEmoji: "🌳",
    targetLabel: "Ağaç + ?",
    options: [
      { emoji: "🚗", label: "Araba" },
      { emoji: "🍃", label: "Yaprak" },
    ],
    correctIndex: 1,
  },
  {
    id: "s2_pw_1",
    stage: "stage2",
    type: "partWhole",
    prompt: "Bir dilim hangisinin parçasıdır?",
    spokenPrompt: "Bu pizza dilimi hangi bütün yiyeceğin parçasıdır?",
    parentTip: "Parça ve bütün kavramlarını tabaktaki yiyeceklerle ilişkilendirin.",
    targetEmoji: "🍕",
    targetLabel: "Parçayı Tamamla",
    options: [
      { emoji: "🍰", label: "Pasta" },
      { emoji: "🍕", label: "Pizza" },
      { emoji: "🍉", label: "Karpuz" },
    ],
    correctIndex: 1,
  },
  {
    id: "s2_pw_2",
    stage: "stage2",
    type: "partWhole",
    prompt: "Evimizin girişinde hangisi olur?",
    spokenPrompt: "Eve girmek için hangi parçayı açarız?",
    parentTip: "Evin kapısı, penceresi ve çatısı olduğunu söyleyin.",
    targetEmoji: "🏠",
    targetLabel: "Ev + ?",
    options: [
      { emoji: "🚪", label: "Kapı" },
      { emoji: "⛵", label: "Tekne" },
      { emoji: "🎈", label: "Balon" },
    ],
    correctIndex: 0,
  },
  {
    id: "s3_pw_1",
    stage: "stage3",
    type: "partWhole",
    prompt: "Kuşun uçmasını sağlayan parçası hangisi?",
    spokenPrompt: "Kuş hangi parçasıyla gökyüzünde uçar?",
    parentTip: "Kuş tüyü ve kanat ilişkisini açıklayın.",
    targetEmoji: "🐦",
    targetLabel: "Kuş + ?",
    options: [
      { emoji: "🛞", label: "Tekerlek" },
      { emoji: "🪶", label: "Tüy / Kanat" },
      { emoji: "⚓", label: "Çapa" },
      { emoji: "🦴", label: "Kemik" },
    ],
    correctIndex: 1,
  },
  {
    id: "s3_pw_2",
    stage: "stage3",
    type: "partWhole",
    prompt: "Kitabın içindeki parçalar nelerdir?",
    spokenPrompt: "Bir kitap hangi parçalardan oluşur?",
    parentTip: "Bir kitabın sayfalarını çevirerek somut örnek gösterin.",
    targetEmoji: "📚",
    targetLabel: "Kitap + ?",
    options: [
      { emoji: "📄", label: "Sayfa" },
      { emoji: "🧱", label: "Tuğla" },
      { emoji: "🛞", label: "Tekerlek" },
      { emoji: "🎈", label: "Balon" },
    ],
    correctIndex: 0,
  },

  // 5. CONCEPTS
  {
    id: "s1_con_1",
    stage: "stage1",
    type: "concepts",
    prompt: "BÜYÜK topa dokun!",
    spokenPrompt: "Hangisi büyük? Büyük topa dokun!",
    parentTip: "Ellerinizle büyük ve küçük işareti yaparak destekleyin.",
    options: [
      { emoji: "⚽", label: "Büyük", scale: 1.55 },
      { emoji: "⚽", label: "Küçük", scale: 0.65 },
    ],
    correctIndex: 0,
  },
  {
    id: "s1_con_2",
    stage: "stage1",
    type: "concepts",
    prompt: "KÜÇÜK ayıyı bul!",
    spokenPrompt: "Hangisi küçük? Küçük ayıya dokun!",
    parentTip: "Büyük ve küçük arasındaki farkı gözle karşılaştırmasını bekleyin.",
    options: [
      { emoji: "🐻", label: "Büyük", scale: 1.55 },
      { emoji: "🐻", label: "Küçük", scale: 0.65 },
    ],
    correctIndex: 1,
  },
  {
    id: "s2_con_1",
    stage: "stage2",
    type: "concepts",
    prompt: "ÇOK yıldız olan kutuyu seç!",
    spokenPrompt: "Hangi kutuda daha çok yıldız var? Dokun!",
    parentTip: "Yıldızları parmağınızla birlikte sayabilirsiniz.",
    options: [
      { emoji: "⭐", label: "Az", repeatCount: 1 },
      { emoji: "⭐", label: "Çok", repeatCount: 5 },
    ],
    correctIndex: 1,
  },
  {
    id: "s2_con_2",
    stage: "stage2",
    type: "concepts",
    prompt: "Çizginin ÜSTÜNDE olan kuşu seç!",
    spokenPrompt: "Hangi kuş çizginin üstünde? Üstte olana dokun!",
    parentTip: "Üstünde ve altında kavramlarını masa üstü/altı ile örnekleyin.",
    options: [
      { emoji: "🐦", label: "Üstünde", spatialTag: "top" },
      { emoji: "🐦", label: "Altında", spatialTag: "bottom" },
    ],
    correctIndex: 0,
  },
  {
    id: "s3_con_1",
    stage: "stage3",
    type: "concepts",
    prompt: "EN UZUN çubuğu bul!",
    spokenPrompt: "Üç çubuğa bak, en uzun olan hangisi?",
    parentTip: "Çubukların başlangıç ve bitiş noktalarını karşılaştırın.",
    options: [
      { emoji: "📏", label: "Kısa", barFraction: 0.35 },
      { emoji: "📏", label: "Orta", barFraction: 0.62 },
      { emoji: "📏", label: "En Uzun", barFraction: 0.95 },
    ],
    correctIndex: 2,
  },
  {
    id: "s3_con_2",
    stage: "stage3",
    type: "concepts",
    prompt: "EN AZ elma olan sepeti seç!",
    spokenPrompt: "Dikkat! Bu kez en az elma olan kutuyu bul!",
    parentTip: '"En az" kelimesini vurgulayarak ters dikkat becerisini çalıştırın.',
    options: [
      { emoji: "🍎", label: "4 Elma", repeatCount: 4 },
      { emoji: "🍎", label: "1 Elma", repeatCount: 1 },
      { emoji: "🍎", label: "3 Elma", repeatCount: 3 },
    ],
    correctIndex: 1,
  },

  // 6. PATTERN & SEQUENCE
  {
    id: "s1_pat_1",
    stage: "stage1",
    type: "patternSequence",
    prompt: "Sırada hangi meyve gelmeli?",
    spokenPrompt: "Elma, muz, elma... Şimdi hangisi gelmeli?",
    parentTip: 'Sırayı ritmik bir şarkı gibi okuyun: "Elma, muz, elma, ...?"',
    sequenceItems: ["🍎", "🍌", "🍎", "?"],
    options: [
      { emoji: "🍌", label: "Muz" },
      { emoji: "🍎", label: "Elma" },
    ],
    correctIndex: 0,
  },
  {
    id: "s1_pat_2",
    stage: "stage1",
    type: "patternSequence",
    prompt: "Sıradaki şekli tamamla!",
    spokenPrompt: "Yıldız, kalp, yıldız... Sıradaki hangisi?",
    parentTip: "Her şekli parmağınızla sırayla göstererek okuyun.",
    sequenceItems: ["⭐", "❤️", "⭐", "?"],
    options: [
      { emoji: "⭐", label: "Yıldız" },
      { emoji: "❤️", label: "Kalp" },
    ],
    correctIndex: 1,
  },
  {
    id: "s2_pat_1",
    stage: "stage2",
    type: "patternSequence",
    prompt: "Renk örüntüsünü tamamla!",
    spokenPrompt: "Kırmızı, mavi, sarı, kırmızı, mavi... Sırada hangi renk var?",
    parentTip: "3 renkli ritmi yüksek sesle birlikte tekrarlayın.",
    sequenceItems: ["🔴", "🔵", "🟡", "🔴", "🔵", "?"],
    options: [
      { emoji: "🔴", label: "Kırmızı" },
      { emoji: "🟡", label: "Sarı" },
      { emoji: "🟢", label: "Yeşil" },
    ],
    correctIndex: 1,
  },
  {
    id: "s2_pat_2",
    stage: "stage2",
    type: "patternSequence",
    prompt: "Örüntüde eksik olanı bul!",
    spokenPrompt: "Kedi, köpek, kedi, köpek... Şimdi hangisi gelir?",
    parentTip: "İkili tekrar kuralını çocuğunuzun fark etmesini bekleyin.",
    sequenceItems: ["🐱", "🐶", "🐱", "🐶", "?"],
    options: [
      { emoji: "🐱", label: "Kedi" },
      { emoji: "🐶", label: "Köpek" },
      { emoji: "🐰", label: "Tavşan" },
    ],
    correctIndex: 0,
  },
  {
    id: "s3_pat_1",
    stage: "stage3",
    type: "patternSequence",
    prompt: "Önce tohum, sonra filiz, sonra ne olur?",
    spokenPrompt: "Olay sırasını tamamla: Tohum ektik, filiz çıktı, sonra ne açar?",
    parentTip: 'Zaman sırasını "önce – sonra – en son" kelimeleriyle pekiştirin.',
    sequenceItems: ["🌰", "🌱", "?"],
    options: [
      { emoji: "🌻", label: "Çiçek Açar" },
      { emoji: "🚗", label: "Araba" },
      { emoji: "❄️", label: "Kar" },
    ],
    correctIndex: 0,
  },
  {
    id: "s3_pat_2",
    stage: "stage3",
    type: "patternSequence",
    prompt: "İkili örüntüyü tamamla!",
    spokenPrompt: "Güneş, güneş, ay, güneş, güneş... Şimdi hangisi gelmeli?",
    parentTip: "İki güneşten sonra bir ay geldiğini fark etmesine süre tanıyın.",
    sequenceItems: ["☀️", "☀️", "🌙", "☀️", "☀️", "?"],
    options: [
      { emoji: "☀️", label: "Güneş" },
      { emoji: "🌙", label: "Ay" },
      { emoji: "⭐", label: "Yıldız" },
    ],
    correctIndex: 1,
  },

  // 7. PATH TRACING
  {
    id: "s1_tr_1",
    stage: "stage1",
    type: "pathTracing",
    prompt: "Arıyı parmağınla çiçeğe götür!",
    spokenPrompt: "Parmağınla çizgiyi takip ederek arıyı çiçeğe ulaştır!",
    parentTip: "İlk denemede çocuğunuzun elinden nazikçe tutarak yolu gösterebilirsiniz.",
    pathShape: "straight",
    startEmoji: "🐝",
    endEmoji: "🌸",
  },
  {
    id: "s1_tr_2",
    stage: "stage1",
    type: "pathTracing",
    prompt: "Arabayı parmağınla eve götür!",
    spokenPrompt: "Parmağınla yoldan giderek arabayı eve ulaştır!",
    parentTip: 'Yavaş ve kesintisiz çizmesi için "Yavaş yavaş" diye yönlendirin.',
    pathShape: "arc",
    startEmoji: "🚗",
    endEmoji: "🏠",
  },
  {
    id: "s2_tr_1",
    stage: "stage2",
    type: "pathTracing",
    prompt: "Tavşanı dalgalı yoldan havuca götür!",
    spokenPrompt: "Dalgalı çizgiyi parmağınla takip et, tavşanı havuca ulaştır!",
    parentTip: "Kıvrımlarda hızını azaltmasını teşvik edin.",
    pathShape: "gentleWave",
    startEmoji: "🐰",
    endEmoji: "🥕",
  },
  {
    id: "s2_tr_2",
    stage: "stage2",
    type: "pathTracing",
    prompt: "Balığı dalgalı yoldan denize götür!",
    spokenPrompt: "Parmağınla dalgalı çizgiyi takip edip balığı suya ulaştır!",
    parentTip: "İşaret parmağıyla ekrana hafifçe dokunarak çizmesini destekleyin.",
    pathShape: "gentleWave",
    startEmoji: "🐟",
    endEmoji: "🌊",
  },
  {
    id: "s3_tr_1",
    stage: "stage3",
    type: "pathTracing",
    prompt: "Roketi zikzak yoldan yıldıza götür!",
    spokenPrompt: "Dikkatlice zikzak yolu takip et ve roketi yıldıza ulaştır!",
    parentTip: "Köşelerde durup yön değiştirmek el-göz kontrolünü çok güçlendirir.",
    pathShape: "zigzag",
    startEmoji: "🚀",
    endEmoji: "⭐",
  },
  {
    id: "s3_tr_2",
    stage: "stage3",
    type: "pathTracing",
    prompt: "Kelebeği kıvrımlı yoldan çiçeğe götür!",
    spokenPrompt: "Kıvrımlı çizgiden çıkmadan kelebeği çiçeğe ulaştır!",
    parentTip: "Tamamladığında çabasını överek özgüvenini pekiştirin.",
    pathShape: "loopCurve",
    startEmoji: "🦋",
    endEmoji: "🌻",
  },

  // 8. AUDIO DIRECTIVE
  {
    id: "s1_aud_1",
    stage: "stage1",
    type: "audioDirective",
    prompt: "Dinle ve GÜNEŞE dokun!",
    spokenPrompt: "Şimdi beni iyi dinle. Güneşe dokun!",
    parentTip: "Sesi tekrar dinlemek için hoparlör düğmesine basabilirsiniz.",
    options: [
      { emoji: "☀️", label: "Güneş" },
      { emoji: "🌙", label: "Ay" },
    ],
    correctIndex: 0,
  },
  {
    id: "s1_aud_2",
    stage: "stage1",
    type: "audioDirective",
    prompt: "Dinle ve BALONA dokun!",
    spokenPrompt: "Beni dinle ve kırmızı balona dokun!",
    parentTip: "Cümle bitene kadar beklemesini nazikçe hatırlatın.",
    options: [
      { emoji: "🚗", label: "Araba" },
      { emoji: "🎈", label: "Balon" },
    ],
    correctIndex: 1,
  },
  {
    id: "s2_aud_1",
    stage: "stage2",
    type: "audioDirective",
    prompt: "Dinle ve YEŞİL kurbağayı bul!",
    spokenPrompt: "Dikkatlice dinle. Yeşil kurbağaya dokun!",
    parentTip: "Hem renk hem nesne bilgisini birleştirmesi işitsel belleği güçlendirir.",
    options: [
      { emoji: "🐥", label: "Civciv" },
      { emoji: "🐸", label: "Kurbağa" },
      { emoji: "🐞", label: "Uğur Böceği" },
    ],
    correctIndex: 1,
  },
  {
    id: "s2_aud_2",
    stage: "stage2",
    type: "audioDirective",
    prompt: "Dinle ve UÇAN aracı seç!",
    spokenPrompt: "Gökyüzünde uçan araca dokun!",
    parentTip: "Doğrudan isim yerine özellik ipucunu dinlemesini destekleyin.",
    options: [
      { emoji: "🚂", label: "Tren" },
      { emoji: "⛵", label: "Tekne" },
      { emoji: "✈️", label: "Uçak" },
    ],
    correctIndex: 2,
  },
  {
    id: "s3_aud_1",
    stage: "stage3",
    type: "audioDirective",
    prompt: "Önce GÜNEŞE, sonra BULUTA dokun!",
    spokenPrompt: "İki adımlı görev! Önce güneşe, sonra buluta dokun!",
    parentTip: "İki adımlı yönerge kısa süreli işitsel belleği geliştirir.",
    options: [
      { emoji: "☀️", label: "Güneş" },
      { emoji: "☁️", label: "Bulut" },
      { emoji: "⭐", label: "Yıldız" },
      { emoji: "🌈", label: "Gökkuşağı" },
    ],
    orderedTargetIndices: [0, 1],
  },
  {
    id: "s3_aud_2",
    stage: "stage3",
    type: "audioDirective",
    prompt: "Önce ELMAYA, sonra MUZA dokun!",
    spokenPrompt: "Beni dikkatle dinle! Önce elmaya, sonra muza dokun!",
    parentTip: 'İlk dokunuştan sonra "Şimdi sırada ne vardı?" diye sorun.',
    options: [
      { emoji: "🍇", label: "Üzüm" },
      { emoji: "🍎", label: "Elma" },
      { emoji: "🍌", label: "Muz" },
      { emoji: "🍓", label: "Çilek" },
    ],
    orderedTargetIndices: [1, 2],
  },
];

export function questionsFor(stage: AttentionStage, type: AttentionExerciseType): AttentionQuestion[] {
  return ATTENTION_QUESTIONS.filter((q) => q.stage === stage && q.type === type);
}

export function buildDailyMixedSession(stage: AttentionStage): AttentionQuestion[] {
  const order: AttentionExerciseType[] = [
    "relatedMatch",
    "oddOneOut",
    "pathTracing",
    "shadowMatch",
    "concepts",
    "partWhole",
    "patternSequence",
    "audioDirective",
  ];
  const now = new Date();
  const daySeed = now.getDate() + (now.getMonth() + 1) * 31;
  const session: AttentionQuestion[] = [];
  for (let i = 0; i < order.length; i++) {
    const pool = questionsFor(stage, order[i]);
    if (pool.length > 0) {
      session.push(pool[(daySeed + i) % pool.length]);
    }
  }
  return session;
}
