import 'package:flutter/material.dart';

enum AttentionStage {
  stage1, // 2-3 Yaş Başlangıç
  stage2, // 3-4 Yaş Gelişim
  stage3, // 4-6 Yaş İleri Odak
}

extension AttentionStageX on AttentionStage {
  String get title {
    switch (this) {
      case AttentionStage.stage1:
        return '1. Aşama';
      case AttentionStage.stage2:
        return '2. Aşama';
      case AttentionStage.stage3:
        return '3. Aşama';
    }
  }

  String get ageRange {
    switch (this) {
      case AttentionStage.stage1:
        return '2–3 Yaş · Başlangıç';
      case AttentionStage.stage2:
        return '3–4 Yaş · Gelişim';
      case AttentionStage.stage3:
        return '4–6 Yaş · İleri Odak';
    }
  }

  String get subtitle {
    switch (this) {
      case AttentionStage.stage1:
        return 'Büyük figürler, 2 seçenekli net yönergeler ve geniş yollar';
      case AttentionStage.stage2:
        return '3–4 seçenekli ayırt etme, gölge eşleme ve temel kavramlar';
      case AttentionStage.stage3:
        return 'Örüntü, olay sıralama ve iki adımlı dikkat görevleri';
    }
  }

  Color get color {
    switch (this) {
      case AttentionStage.stage1:
        return const Color(0xFF10B981);
      case AttentionStage.stage2:
        return const Color(0xFF2563EB);
      case AttentionStage.stage3:
        return const Color(0xFF7C3AED);
    }
  }
}

enum AttentionExerciseType {
  oddOneOut,
  shadowMatch,
  relatedMatch,
  partWhole,
  concepts,
  patternSequence,
  pathTracing,
  audioDirective,
}

extension AttentionExerciseTypeX on AttentionExerciseType {
  String get title {
    switch (this) {
      case AttentionExerciseType.oddOneOut:
        return 'Farklı Olanı Bul';
      case AttentionExerciseType.shadowMatch:
        return 'Gölge Eşleştirme';
      case AttentionExerciseType.relatedMatch:
        return 'İlişkili Eşleştirme';
      case AttentionExerciseType.partWhole:
        return 'Parça–Bütün';
      case AttentionExerciseType.concepts:
        return 'Temel Kavramlar';
      case AttentionExerciseType.patternSequence:
        return 'Örüntü & Sıralama';
      case AttentionExerciseType.pathTracing:
        return 'Parmakla Yol Takibi';
      case AttentionExerciseType.audioDirective:
        return 'Sesli Yönerge';
    }
  }

  String get shortDesc {
    switch (this) {
      case AttentionExerciseType.oddOneOut:
        return 'Görsel dikkat ve ayırt etme';
      case AttentionExerciseType.shadowMatch:
        return 'Şekil–zemin algısı';
      case AttentionExerciseType.relatedMatch:
        return 'Mantıksal bağ kurma';
      case AttentionExerciseType.partWhole:
        return 'Eksik parçayı tamamlama';
      case AttentionExerciseType.concepts:
        return 'Büyük–küçük, az–çok, alt–üst';
      case AttentionExerciseType.patternSequence:
        return 'Planlama ve ardışıklık';
      case AttentionExerciseType.pathTracing:
        return 'El–göz koordinasyonu';
      case AttentionExerciseType.audioDirective:
        return 'İşitsel dikkat ve dinleme';
    }
  }

  IconData get icon {
    switch (this) {
      case AttentionExerciseType.oddOneOut:
        return Icons.search_rounded;
      case AttentionExerciseType.shadowMatch:
        return Icons.contrast_rounded;
      case AttentionExerciseType.relatedMatch:
        return Icons.link_rounded;
      case AttentionExerciseType.partWhole:
        return Icons.extension_rounded;
      case AttentionExerciseType.concepts:
        return Icons.compare_arrows_rounded;
      case AttentionExerciseType.patternSequence:
        return Icons.auto_awesome_mosaic_rounded;
      case AttentionExerciseType.pathTracing:
        return Icons.gesture_rounded;
      case AttentionExerciseType.audioDirective:
        return Icons.hearing_rounded;
    }
  }

  List<Color> get gradient {
    switch (this) {
      case AttentionExerciseType.oddOneOut:
        return const [Color(0xFF0284C7), Color(0xFF38BDF8)];
      case AttentionExerciseType.shadowMatch:
        return const [Color(0xFF4F46E5), Color(0xFF818CF8)];
      case AttentionExerciseType.relatedMatch:
        return const [Color(0xFFEC4899), Color(0xFFF472B6)];
      case AttentionExerciseType.partWhole:
        return const [Color(0xFFF59E0B), Color(0xFFFBBF24)];
      case AttentionExerciseType.concepts:
        return const [Color(0xFF10B981), Color(0xFF34D399)];
      case AttentionExerciseType.patternSequence:
        return const [Color(0xFF8B5CF6), Color(0xFFA78BFA)];
      case AttentionExerciseType.pathTracing:
        return const [Color(0xFFEA580C), Color(0xFFFB923C)];
      case AttentionExerciseType.audioDirective:
        return const [Color(0xFF0D9488), Color(0xFF2DD4BF)];
    }
  }
}

class AttentionOption {
  final String emoji;
  final String label;
  final double scale;
  final int repeatCount;
  final String? spatialTag; // 'top' | 'bottom'
  final double? barFraction; // for long/short concepts
  final Color? tintBg;

  const AttentionOption({
    required this.emoji,
    required this.label,
    this.scale = 1.0,
    this.repeatCount = 1,
    this.spatialTag,
    this.barFraction,
    this.tintBg,
  });
}

enum TracePathShape {
  straight,
  gentleWave,
  arc,
  zigzag,
  loopCurve,
}

class AttentionQuestion {
  final String id;
  final AttentionStage stage;
  final AttentionExerciseType type;
  final String prompt;
  final String spokenPrompt;
  final String parentTip;
  final String? targetEmoji;
  final String? targetLabel;
  final List<String>? sequenceItems;
  final List<AttentionOption> options;
  final int correctIndex;
  // For multi-step audio directives in Stage 3 (tap index A then index B)
  final List<int>? orderedTargetIndices;
  // For pathTracing
  final TracePathShape? pathShape;
  final String? startEmoji;
  final String? endEmoji;

  const AttentionQuestion({
    required this.id,
    required this.stage,
    required this.type,
    required this.prompt,
    required this.spokenPrompt,
    required this.parentTip,
    this.targetEmoji,
    this.targetLabel,
    this.sequenceItems,
    this.options = const [],
    this.correctIndex = 0,
    this.orderedTargetIndices,
    this.pathShape,
    this.startEmoji,
    this.endEmoji,
  });
}

class AttentionContentBank {
  static List<AttentionQuestion> questionsFor(
    AttentionStage stage,
    AttentionExerciseType type,
  ) {
    return _allQuestions
        .where((q) => q.stage == stage && q.type == type)
        .toList();
  }

  /// Generates an alternating easy/challenging 8-exercise daily mixed session
  /// matching the Neuro-Via style balanced motivation pacing (1 from each type).
  static List<AttentionQuestion> buildDailyMixedSession(AttentionStage stage) {
    final order = [
      AttentionExerciseType.relatedMatch, // Warm-up easy
      AttentionExerciseType.oddOneOut, // Focus
      AttentionExerciseType.pathTracing, // Fun motor break
      AttentionExerciseType.shadowMatch, // Visual figure-ground
      AttentionExerciseType.concepts, // Conceptual
      AttentionExerciseType.partWhole, // Whole-part reasoning
      AttentionExerciseType.patternSequence, // Planning
      AttentionExerciseType.audioDirective, // Auditory closing
    ];
    final daySeed = DateTime.now().day + DateTime.now().month * 31;
    final session = <AttentionQuestion>[];
    for (var i = 0; i < order.length; i++) {
      final pool = questionsFor(stage, order[i]);
      if (pool.isNotEmpty) {
        session.add(pool[(daySeed + i) % pool.length]);
      }
    }
    return session;
  }

  static const List<AttentionQuestion> _allQuestions = [
    // =========================================================================
    // 1. ODD ONE OUT (Farklı Olanı Bul)
    // =========================================================================
    AttentionQuestion(
      id: 's1_odd_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.oddOneOut,
      prompt: 'Farklı olan meyveyi bul!',
      spokenPrompt: 'Hangisi farklı? Farklı olan meyveye dokun.',
      parentTip: 'Önce aynı olan elmaları parmağınızla gösterip adını söyleyin.',
      options: [
        AttentionOption(emoji: '🍎', label: 'Elma'),
        AttentionOption(emoji: '🍌', label: 'Muz'),
        AttentionOption(emoji: '🍎', label: 'Elma'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's1_odd_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.oddOneOut,
      prompt: 'Farklı olan hayvanı bul!',
      spokenPrompt: 'Hangisi farklı hayvan? Farklı olana dokun.',
      parentTip: 'Hayvan seslerini taklit ederek dikkatini çekebilirsiniz.',
      options: [
        AttentionOption(emoji: '🐱', label: 'Kedi'),
        AttentionOption(emoji: '🐱', label: 'Kedi'),
        AttentionOption(emoji: '🐶', label: 'Köpek'),
      ],
      correctIndex: 2,
    ),
    AttentionQuestion(
      id: 's2_odd_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.oddOneOut,
      prompt: 'Diğerlerinden farklı olanı bul!',
      spokenPrompt: 'Dikkatlice bak, diğerlerinden farklı olan hangisi?',
      parentTip: 'Çocuğunuza her seçeneğe sırayla bakması için 3 saniye zaman tanıyın.',
      options: [
        AttentionOption(emoji: '🚗', label: 'Araba'),
        AttentionOption(emoji: '🚗', label: 'Araba'),
        AttentionOption(emoji: '✈️', label: 'Uçak'),
        AttentionOption(emoji: '🚗', label: 'Araba'),
      ],
      correctIndex: 2,
    ),
    AttentionQuestion(
      id: 's2_odd_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.oddOneOut,
      prompt: 'Rengi farklı olan kalbi bul!',
      spokenPrompt: 'Rengi farklı olan kalbe dokun.',
      parentTip: 'Renk isimlerini birlikte yüksek sesle tekrar edin.',
      options: [
        AttentionOption(emoji: '❤️', label: 'Kırmızı'),
        AttentionOption(emoji: '💙', label: 'Mavi'),
        AttentionOption(emoji: '❤️', label: 'Kırmızı'),
        AttentionOption(emoji: '❤️', label: 'Kırmızı'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's3_odd_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.oddOneOut,
      prompt: 'Meyve olmayanı bul!',
      spokenPrompt: 'Üç tanesi meyve, bir tanesi farklı. Meyve olmayanı bul!',
      parentTip: 'Neden farklı olduğunu (yenilen/giyilen gibi) kısa cümleyle konuşun.',
      options: [
        AttentionOption(emoji: '🍓', label: 'Çilek'),
        AttentionOption(emoji: '🍇', label: 'Üzüm'),
        AttentionOption(emoji: '👟', label: 'Ayakkabı'),
        AttentionOption(emoji: '🍐', label: 'Armut'),
      ],
      correctIndex: 2,
    ),
    AttentionQuestion(
      id: 's3_odd_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.oddOneOut,
      prompt: 'Denizde yaşamayan hayvanı bul!',
      spokenPrompt: 'Hangisi denizde yaşamaz? Dikkatlice bul!',
      parentTip: 'Her hayvanın nerede yaşadığını birlikte söyleyin.',
      options: [
        AttentionOption(emoji: '🐟', label: 'Balık'),
        AttentionOption(emoji: '🐙', label: 'Ahtapot'),
        AttentionOption(emoji: '🐳', label: 'Balina'),
        AttentionOption(emoji: '🦁', label: 'Aslan'),
      ],
      correctIndex: 3,
    ),

    // =========================================================================
    // 2. SHADOW MATCH (Gölge Eşleştirme)
    // =========================================================================
    AttentionQuestion(
      id: 's1_sh_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.shadowMatch,
      prompt: 'Bu gölge hangi hayvana ait?',
      spokenPrompt: 'Yukarıdaki siyah gölge kimin? Doğru hayvanı seç!',
      parentTip: 'Gölgenin kulak ve kuyruk şekline dikkat çekin.',
      targetEmoji: '🐘',
      targetLabel: 'Gölgeyi Eşleştir',
      options: [
        AttentionOption(emoji: '🐘', label: 'Fil'),
        AttentionOption(emoji: '🐟', label: 'Balık'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's1_sh_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.shadowMatch,
      prompt: 'Bu gölge hangi meyvenin?',
      spokenPrompt: 'Siyah gölge hangi meyveye benziyor? Dokun!',
      parentTip: 'Şeklin yuvarlak mı uzun mu olduğunu sorun.',
      targetEmoji: '🍌',
      targetLabel: 'Gölgeyi Eşleştir',
      options: [
        AttentionOption(emoji: '🍎', label: 'Elma'),
        AttentionOption(emoji: '🍌', label: 'Muz'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_sh_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.shadowMatch,
      prompt: 'Gölgenin sahibini bul!',
      spokenPrompt: 'Bu gölge hangi canlıya ait? Bul ve dokun.',
      parentTip: 'Kanat şekline bakarak ayırt etmesine rehberlik edin.',
      targetEmoji: '🦋',
      targetLabel: 'Gölgeyi Eşleştir',
      options: [
        AttentionOption(emoji: '🐢', label: 'Kaplumbağa'),
        AttentionOption(emoji: '🦋', label: 'Kelebek'),
        AttentionOption(emoji: '🐶', label: 'Köpek'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_sh_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.shadowMatch,
      prompt: 'Bu gölge hangi aracın?',
      spokenPrompt: 'Gölgeye dikkatlice bak, hangi araç bu?',
      parentTip: 'Gölgeyi ve seçenekleri parmağınızla karşılaştırın.',
      targetEmoji: '🚀',
      targetLabel: 'Gölgeyi Eşleştir',
      options: [
        AttentionOption(emoji: '🚗', label: 'Araba'),
        AttentionOption(emoji: '⛵', label: 'Tekne'),
        AttentionOption(emoji: '🚀', label: 'Roket'),
      ],
      correctIndex: 2,
    ),
    AttentionQuestion(
      id: 's3_sh_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.shadowMatch,
      prompt: 'Doğru gölge eşini bul!',
      spokenPrompt: 'Dört seçenek arasından gölgenin tam eşini bul!',
      parentTip: 'Benzer şekiller arasındaki küçük ayrıntıları fark etmesini bekleyin.',
      targetEmoji: '🦖',
      targetLabel: 'Gölgeyi Eşleştir',
      options: [
        AttentionOption(emoji: '🦒', label: 'Zürafa'),
        AttentionOption(emoji: '🦖', label: 'Dinozor'),
        AttentionOption(emoji: '🦘', label: 'Kanguru'),
        AttentionOption(emoji: '🐎', label: 'At'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's3_sh_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.shadowMatch,
      prompt: 'Bu gölge hangi nesneye ait?',
      spokenPrompt: 'Gölgeye bak ve doğru nesneyi seç.',
      parentTip: 'Şemsiyenin sap ve kubbe kıvrımını incelemesini isteyin.',
      targetEmoji: '☂️',
      targetLabel: 'Gölgeyi Eşleştir',
      options: [
        AttentionOption(emoji: '🍄', label: 'Mantar'),
        AttentionOption(emoji: '🌳', label: 'Ağaç'),
        AttentionOption(emoji: '☂️', label: 'Şemsiye'),
        AttentionOption(emoji: '🎈', label: 'Balon'),
      ],
      correctIndex: 2,
    ),

    // =========================================================================
    // 3. RELATED MATCH (İlişkili Nesne Eşleştirme)
    // =========================================================================
    AttentionQuestion(
      id: 's1_rel_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.relatedMatch,
      prompt: 'Tavşan ne yemeyi sever?',
      spokenPrompt: 'Tavşan ne yemeyi sever? Doğru olanı seç!',
      parentTip: 'Günlük hayattan bildiği basit ilişkileri sesli söyleyin.',
      targetEmoji: '🐰',
      targetLabel: 'Tavşan',
      options: [
        AttentionOption(emoji: '🥕', label: 'Havuç'),
        AttentionOption(emoji: '👟', label: 'Ayakkabı'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's1_rel_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.relatedMatch,
      prompt: 'Yağmur yağınca hangisini açarız?',
      spokenPrompt: 'Yağmur yağınca ıslanmamak için hangisini açarız?',
      parentTip: 'Yağmur ve şemsiye kelimelerini birlikte tekrarlayın.',
      targetEmoji: '🌧️',
      targetLabel: 'Yağmur',
      options: [
        AttentionOption(emoji: '🍦', label: 'Dondurma'),
        AttentionOption(emoji: '☂️', label: 'Şemsiye'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_rel_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.relatedMatch,
      prompt: 'Arı ne yapar?',
      spokenPrompt: 'Arı hangi yiyeceği yapar? Bul ve dokun.',
      parentTip: 'Arının çiçeklerden bal yaptığını kısaca anlatın.',
      targetEmoji: '🐝',
      targetLabel: 'Arı',
      options: [
        AttentionOption(emoji: '🍯', label: 'Bal'),
        AttentionOption(emoji: '🧀', label: 'Peynir'),
        AttentionOption(emoji: '🍞', label: 'Ekmek'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's2_rel_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.relatedMatch,
      prompt: 'Dişlerimizi hangisiyle fırçalarız?',
      spokenPrompt: 'Dişlerimizi temizlemek için hangisini kullanırız?',
      parentTip: 'Kendi diş fırçalama rutinini hatırlatın.',
      targetEmoji: '🦷',
      targetLabel: 'Diş',
      options: [
        AttentionOption(emoji: '✏️', label: 'Kalem'),
        AttentionOption(emoji: '🪥', label: 'Diş Fırçası'),
        AttentionOption(emoji: '🥄', label: 'Kaşık'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's3_rel_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.relatedMatch,
      prompt: 'Kilit ne ile açılır?',
      spokenPrompt: 'Bu kilidi açmak için hangisi gerekir?',
      parentTip: 'Ev kapısını açarken anahtar kullandığınızı örnek verin.',
      targetEmoji: '🔒',
      targetLabel: 'Kilit',
      options: [
        AttentionOption(emoji: '🔨', label: 'Çekiç'),
        AttentionOption(emoji: '🔑', label: 'Anahtar'),
        AttentionOption(emoji: '✂️', label: 'Makas'),
        AttentionOption(emoji: '📏', label: 'Cetvel'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's3_rel_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.relatedMatch,
      prompt: 'Çorba hangi gereçle içilir?',
      spokenPrompt: 'Sıcak çorbayı hangisiyle içeriz?',
      parentTip: 'Mutfak eşyalarının görevlerini kısaca konuşun.',
      targetEmoji: '🍲',
      targetLabel: 'Çorba',
      options: [
        AttentionOption(emoji: '🍴', label: 'Çatal'),
        AttentionOption(emoji: '🔪', label: 'Bıçak'),
        AttentionOption(emoji: '🥄', label: 'Kaşık'),
        AttentionOption(emoji: '🧹', label: 'Süpürge'),
      ],
      correctIndex: 2,
    ),

    // =========================================================================
    // 4. PART-WHOLE (Parça-Bütün Tamamlama)
    // =========================================================================
    AttentionQuestion(
      id: 's1_pw_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.partWhole,
      prompt: 'Arabanın hareket etmesi için hangi parça lazım?',
      spokenPrompt: 'Araba neyin üstünde gider? Doğru parçayı seç!',
      parentTip: 'Tekerleğin yuvarlak olduğunu ve döndüğünü gösterin.',
      targetEmoji: '🚗',
      targetLabel: 'Araba + ?',
      options: [
        AttentionOption(emoji: '🛞', label: 'Tekerlek'),
        AttentionOption(emoji: '🍎', label: 'Elma'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's1_pw_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.partWhole,
      prompt: 'Ağacın dalında ne büyür?',
      spokenPrompt: 'Ağacın dallarında hangisi bulunur?',
      parentTip: 'Ağaç–yaprak bütün ilişkisini birlikte söyleyin.',
      targetEmoji: '🌳',
      targetLabel: 'Ağaç + ?',
      options: [
        AttentionOption(emoji: '🚗', label: 'Araba'),
        AttentionOption(emoji: '🍃', label: 'Yaprak'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_pw_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.partWhole,
      prompt: 'Bir dilim hangisinin parçasıdır?',
      spokenPrompt: 'Bu pizza dilimi hangi bütün yiyeceğin parçasıdır?',
      parentTip: 'Parça ve bütün kavramlarını tabaktaki yiyeceklerle ilişkilendirin.',
      targetEmoji: '🍕',
      targetLabel: 'Parçayı Tamamla',
      options: [
        AttentionOption(emoji: '🍰', label: 'Pasta'),
        AttentionOption(emoji: '🍕', label: 'Pizza'),
        AttentionOption(emoji: '🍉', label: 'Karpuz'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_pw_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.partWhole,
      prompt: 'Evimizin girişinde hangisi olur?',
      spokenPrompt: 'Eve girmek için hangi parçayı açarız?',
      parentTip: 'Evin kapısı, penceresi ve çatısı olduğunu söyleyin.',
      targetEmoji: '🏠',
      targetLabel: 'Ev + ?',
      options: [
        AttentionOption(emoji: '🚪', label: 'Kapı'),
        AttentionOption(emoji: '⛵', label: 'Tekne'),
        AttentionOption(emoji: '🎈', label: 'Balon'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's3_pw_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.partWhole,
      prompt: 'Kuşun uçmasını sağlayan parçası hangisi?',
      spokenPrompt: 'Kuş hangi parçasıyla gökyüzünde uçar?',
      parentTip: 'Kuş tüyü ve kanat ilişkisini açıklayın.',
      targetEmoji: '🐦',
      targetLabel: 'Kuş + ?',
      options: [
        AttentionOption(emoji: '🛞', label: 'Tekerlek'),
        AttentionOption(emoji: '🪶', label: 'Tüy / Kanat'),
        AttentionOption(emoji: '⚓', label: 'Çapa'),
        AttentionOption(emoji: '🦴', label: 'Kemik'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's3_pw_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.partWhole,
      prompt: 'Kitabın içindeki parçalar nelerdir?',
      spokenPrompt: 'Bir kitap hangi parçalardan oluşur?',
      parentTip: 'Bir kitabın sayfalarını çevirerek somut örnek gösterin.',
      targetEmoji: '📚',
      targetLabel: 'Kitap + ?',
      options: [
        AttentionOption(emoji: '📄', label: 'Sayfa'),
        AttentionOption(emoji: '🧱', label: 'Tuğla'),
        AttentionOption(emoji: '🛞', label: 'Tekerlek'),
        AttentionOption(emoji: '🎈', label: 'Balon'),
      ],
      correctIndex: 0,
    ),

    // =========================================================================
    // 5. CONCEPTS (Temel Kavramlar: Büyük-Küçük, Az-Çok, Alt-Üst, Uzun-Kısa)
    // =========================================================================
    AttentionQuestion(
      id: 's1_con_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.concepts,
      prompt: 'BÜYÜK topa dokun!',
      spokenPrompt: 'Hangisi büyük? Büyük topa dokun!',
      parentTip: 'Ellerinizle büyük ve küçük işareti yaparak destekleyin.',
      options: [
        AttentionOption(emoji: '⚽', label: 'Büyük', scale: 1.55),
        AttentionOption(emoji: '⚽', label: 'Küçük', scale: 0.65),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's1_con_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.concepts,
      prompt: 'KÜÇÜK ayıyı bul!',
      spokenPrompt: 'Hangisi küçük? Küçük ayıya dokun!',
      parentTip: 'Büyük ve küçük arasındaki farkı gözle karşılaştırmasını bekleyin.',
      options: [
        AttentionOption(emoji: '🐻', label: 'Büyük', scale: 1.55),
        AttentionOption(emoji: '🐻', label: 'Küçük', scale: 0.65),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_con_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.concepts,
      prompt: 'ÇOK yıldız olan kutuyu seç!',
      spokenPrompt: 'Hangi kutuda daha çok yıldız var? Dokun!',
      parentTip: 'Yıldızları parmağınızla birlikte sayabilirsiniz.',
      options: [
        AttentionOption(emoji: '⭐', label: 'Az', repeatCount: 1),
        AttentionOption(emoji: '⭐', label: 'Çok', repeatCount: 5),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_con_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.concepts,
      prompt: 'Çizginin ÜSTÜNDE olan kuşu seç!',
      spokenPrompt: 'Hangi kuş çizginin üstünde? Üstte olana dokun!',
      parentTip: 'Üstünde ve altında kavramlarını masa üstü/altı ile örnekleyin.',
      options: [
        AttentionOption(emoji: '🐦', label: 'Üstünde', spatialTag: 'top'),
        AttentionOption(emoji: '🐦', label: 'Altında', spatialTag: 'bottom'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's3_con_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.concepts,
      prompt: 'EN UZUN çubuğu bul!',
      spokenPrompt: 'Üç çubuğa bak, en uzun olan hangisi?',
      parentTip: 'Çubukların başlangıç ve bitiş noktalarını karşılaştırın.',
      options: [
        AttentionOption(emoji: '📏', label: 'Kısa', barFraction: 0.35),
        AttentionOption(emoji: '📏', label: 'Orta', barFraction: 0.62),
        AttentionOption(emoji: '📏', label: 'En Uzun', barFraction: 0.95),
      ],
      correctIndex: 2,
    ),
    AttentionQuestion(
      id: 's3_con_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.concepts,
      prompt: 'EN AZ elma olan sepeti seç!',
      spokenPrompt: 'Dikkat! Bu kez en az elma olan kutuyu bul!',
      parentTip: '"En az" kelimesini vurgulayarak ters dikkat becerisini çalıştırın.',
      options: [
        AttentionOption(emoji: '🍎', label: '4 Elma', repeatCount: 4),
        AttentionOption(emoji: '🍎', label: '1 Elma', repeatCount: 1),
        AttentionOption(emoji: '🍎', label: '3 Elma', repeatCount: 3),
      ],
      correctIndex: 1,
    ),

    // =========================================================================
    // 6. PATTERN & SEQUENCE (Sıralama ve Örüntü)
    // =========================================================================
    AttentionQuestion(
      id: 's1_pat_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.patternSequence,
      prompt: 'Sırada hangi meyve gelmeli?',
      spokenPrompt: 'Elma, muz, elma... Şimdi hangisi gelmeli?',
      parentTip: 'Sırayı ritmik bir şarkı gibi okuyun: "Elma, muz, elma, ...?"',
      sequenceItems: ['🍎', '🍌', '🍎', '?'],
      options: [
        AttentionOption(emoji: '🍌', label: 'Muz'),
        AttentionOption(emoji: '🍎', label: 'Elma'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's1_pat_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.patternSequence,
      prompt: 'Sıradaki şekli tamamla!',
      spokenPrompt: 'Yıldız, kalp, yıldız... Sıradaki hangisi?',
      parentTip: 'Her şekli parmağınızla sırayla göstererek okuyun.',
      sequenceItems: ['⭐', '❤️', '⭐', '?'],
      options: [
        AttentionOption(emoji: '⭐', label: 'Yıldız'),
        AttentionOption(emoji: '❤️', label: 'Kalp'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_pat_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.patternSequence,
      prompt: 'Renk örüntüsünü tamamla!',
      spokenPrompt: 'Kırmızı, mavi, sarı, kırmızı, mavi... Sırada hangi renk var?',
      parentTip: '3 renkli ritmi yüksek sesle birlikte tekrarlayın.',
      sequenceItems: ['🔴', '🔵', '🟡', '🔴', '🔵', '?'],
      options: [
        AttentionOption(emoji: '🔴', label: 'Kırmızı'),
        AttentionOption(emoji: '🟡', label: 'Sarı'),
        AttentionOption(emoji: '🟢', label: 'Yeşil'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_pat_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.patternSequence,
      prompt: 'Örüntüde eksik olanı bul!',
      spokenPrompt: 'Kedi, köpek, kedi, köpek... Şimdi hangisi gelir?',
      parentTip: 'İkili tekrar kuralını çocuğunuzun fark etmesini bekleyin.',
      sequenceItems: ['🐱', '🐶', '🐱', '🐶', '?'],
      options: [
        AttentionOption(emoji: '🐱', label: 'Kedi'),
        AttentionOption(emoji: '🐶', label: 'Köpek'),
        AttentionOption(emoji: '🐰', label: 'Tavşan'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's3_pat_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.patternSequence,
      prompt: 'Önce tohum, sonra filiz, sonra ne olur?',
      spokenPrompt: 'Olay sırasını tamamla: Tohum ektik, filiz çıktı, sonra ne açar?',
      parentTip: 'Zaman sırasını "önce – sonra – en son" kelimeleriyle pekiştirin.',
      sequenceItems: ['🌰', '🌱', '?'],
      options: [
        AttentionOption(emoji: '🌻', label: 'Çiçek Açar'),
        AttentionOption(emoji: '🚗', label: 'Araba'),
        AttentionOption(emoji: '❄️', label: 'Kar'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's3_pat_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.patternSequence,
      prompt: 'İkili örüntüyü tamamla!',
      spokenPrompt: 'Güneş, güneş, ay, güneş, güneş... Şimdi hangisi gelmeli?',
      parentTip: 'İki güneşten sonra bir ay geldiğini fark etmesine süre tanıyın.',
      sequenceItems: ['☀️', '☀️', '🌙', '☀️', '☀️', '?'],
      options: [
        AttentionOption(emoji: '☀️', label: 'Güneş'),
        AttentionOption(emoji: '🌙', label: 'Ay'),
        AttentionOption(emoji: '⭐', label: 'Yıldız'),
      ],
      correctIndex: 1,
    ),

    // =========================================================================
    // 7. PATH TRACING (Parmakla Yol Takibi – İnce Motor & El-Göz)
    // =========================================================================
    AttentionQuestion(
      id: 's1_tr_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.pathTracing,
      prompt: 'Arıyı parmağınla çiçeğe götür!',
      spokenPrompt: 'Parmağınla çizgiyi takip ederek arıyı çiçeğe ulaştır!',
      parentTip: 'İlk denemede çocuğunuzun elinden nazikçe tutarak yolu gösterebilirsiniz.',
      pathShape: TracePathShape.straight,
      startEmoji: '🐝',
      endEmoji: '🌸',
    ),
    AttentionQuestion(
      id: 's1_tr_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.pathTracing,
      prompt: 'Arabayı parmağınla eve götür!',
      spokenPrompt: 'Parmağınla yoldan giderek arabayı eve ulaştır!',
      parentTip: 'Yavaş ve kesintisiz çizmesi için "Yavaş yavaş" diye yönlendirin.',
      pathShape: TracePathShape.arc,
      startEmoji: '🚗',
      endEmoji: '🏠',
    ),
    AttentionQuestion(
      id: 's2_tr_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.pathTracing,
      prompt: 'Tavşanı dalgalı yoldan havuca götür!',
      spokenPrompt: 'Dalgalı çizgiyi parmağınla takip et, tavşanı havuca ulaştır!',
      parentTip: 'Kıvrımlarda hızını azaltmasını teşvik edin.',
      pathShape: TracePathShape.gentleWave,
      startEmoji: '🐰',
      endEmoji: '🥕',
    ),
    AttentionQuestion(
      id: 's2_tr_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.pathTracing,
      prompt: 'Balığı dalgalı yoldan denize götür!',
      spokenPrompt: 'Parmağınla dalgalı çizgiyi takip edip balığı suya ulaştır!',
      parentTip: 'İşaret parmağıyla ekrana hafifçe dokunarak çizmesini destekleyin.',
      pathShape: TracePathShape.gentleWave,
      startEmoji: '🐟',
      endEmoji: '🌊',
    ),
    AttentionQuestion(
      id: 's3_tr_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.pathTracing,
      prompt: 'Roketi zikzak yoldan yıldıza götür!',
      spokenPrompt: 'Dikkatlice zikzak yolu takip et ve roketi yıldıza ulaştır!',
      parentTip: 'Köşelerde durup yön değiştirmek el-göz kontrolünü çok güçlendirir.',
      pathShape: TracePathShape.zigzag,
      startEmoji: '🚀',
      endEmoji: '⭐',
    ),
    AttentionQuestion(
      id: 's3_tr_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.pathTracing,
      prompt: 'Kelebeği kıvrımlı yoldan çiçeğe götür!',
      spokenPrompt: 'Kıvrımlı çizgiden çıkmadan kelebeği çiçeğe ulaştır!',
      parentTip: 'Tamamladığında çabasını överek özgüvenini pekiştirin.',
      pathShape: TracePathShape.loopCurve,
      startEmoji: '🦋',
      endEmoji: '🌻',
    ),

    // =========================================================================
    // 8. AUDIO DIRECTIVE (Sesli Yönerge & İşitsel Dikkat)
    // =========================================================================
    AttentionQuestion(
      id: 's1_aud_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.audioDirective,
      prompt: 'Dinle ve GÜNEŞE dokun!',
      spokenPrompt: 'Şimdi beni iyi dinle. Güneşe dokun!',
      parentTip: 'Sesi tekrar dinlemek için hoparlör düğmesine basabilirsiniz.',
      options: [
        AttentionOption(emoji: '☀️', label: 'Güneş'),
        AttentionOption(emoji: '🌙', label: 'Ay'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's1_aud_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.audioDirective,
      prompt: 'Dinle ve BALONA dokun!',
      spokenPrompt: 'Beni dinle ve kırmızı balona dokun!',
      parentTip: 'Cümle bitene kadar beklemesini nazikçe hatırlatın.',
      options: [
        AttentionOption(emoji: '🚗', label: 'Araba'),
        AttentionOption(emoji: '🎈', label: 'Balon'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_aud_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.audioDirective,
      prompt: 'Dinle ve YEŞİL kurbağayı bul!',
      spokenPrompt: 'Dikkatlice dinle. Yeşil kurbağaya dokun!',
      parentTip: 'Hem renk hem nesne bilgisini birleştirmesi işitsel belleği güçlendirir.',
      options: [
        AttentionOption(emoji: '🐥', label: 'Civciv'),
        AttentionOption(emoji: '🐸', label: 'Kurbağa'),
        AttentionOption(emoji: '🐞', label: 'Uğur Böceği'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_aud_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.audioDirective,
      prompt: 'Dinle ve UÇAN aracı seç!',
      spokenPrompt: 'Gökyüzünde uçan araca dokun!',
      parentTip: 'Doğrudan isim yerine özellik ipucunu dinlemesini destekleyin.',
      options: [
        AttentionOption(emoji: '🚂', label: 'Tren'),
        AttentionOption(emoji: '⛵', label: 'Tekne'),
        AttentionOption(emoji: '✈️', label: 'Uçak'),
      ],
      correctIndex: 2,
    ),
    AttentionQuestion(
      id: 's3_aud_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.audioDirective,
      prompt: 'Önce GÜNEŞE, sonra BULUTA dokun!',
      spokenPrompt: 'İki adımlı görev! Önce güneşe, sonra buluta dokun!',
      parentTip: 'İki adımlı yönerge kısa süreli işitsel belleği geliştirir.',
      options: [
        AttentionOption(emoji: '☀️', label: 'Güneş'),
        AttentionOption(emoji: '☁️', label: 'Bulut'),
        AttentionOption(emoji: '⭐', label: 'Yıldız'),
        AttentionOption(emoji: '🌈', label: 'Gökkuşağı'),
      ],
      orderedTargetIndices: [0, 1],
    ),
    AttentionQuestion(
      id: 's3_aud_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.audioDirective,
      prompt: 'Önce ELMAYA, sonra MUZA dokun!',
      spokenPrompt: 'Beni dikkatle dinle! Önce elmaya, sonra muza dokun!',
      parentTip: 'İlk dokunuştan sonra "Şimdi sırada ne vardı?" diye sorun.',
      options: [
        AttentionOption(emoji: '🍇', label: 'Üzüm'),
        AttentionOption(emoji: '🍎', label: 'Elma'),
        AttentionOption(emoji: '🍌', label: 'Muz'),
        AttentionOption(emoji: '🍓', label: 'Çilek'),
      ],
      orderedTargetIndices: [1, 2],
    ),
  ];
}
