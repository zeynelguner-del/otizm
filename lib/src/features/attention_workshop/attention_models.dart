import 'package:flutter/material.dart';

enum AttentionStage {
  stage1, // Ages 2-3 Starter
  stage2, // Ages 3-4 Developing
  stage3, // Ages 4-6 Advanced Focus
}

extension AttentionStageX on AttentionStage {
  String get title {
    switch (this) {
      case AttentionStage.stage1:
        return 'Stage 1';
      case AttentionStage.stage2:
        return 'Stage 2';
      case AttentionStage.stage3:
        return 'Stage 3';
    }
  }

  String get ageRange {
    switch (this) {
      case AttentionStage.stage1:
        return 'Ages 2–3 · Starter';
      case AttentionStage.stage2:
        return 'Ages 3–4 · Developing';
      case AttentionStage.stage3:
        return 'Ages 4–6 · Advanced';
    }
  }

  String get subtitle {
    switch (this) {
      case AttentionStage.stage1:
        return 'Large visuals, 2-choice clear prompts & wide paths';
      case AttentionStage.stage2:
        return '3–4 choice discrimination, shadow match & core concepts';
      case AttentionStage.stage3:
        return 'Patterns, sequencing & two-step auditory attention tasks';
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
        return 'Odd One Out';
      case AttentionExerciseType.shadowMatch:
        return 'Shadow Match';
      case AttentionExerciseType.relatedMatch:
        return 'Related Match';
      case AttentionExerciseType.partWhole:
        return 'Part & Whole';
      case AttentionExerciseType.concepts:
        return 'Core Concepts';
      case AttentionExerciseType.patternSequence:
        return 'Patterns & Order';
      case AttentionExerciseType.pathTracing:
        return 'Finger Path Tracing';
      case AttentionExerciseType.audioDirective:
        return 'Audio Directives';
    }
  }

  String get shortDesc {
    switch (this) {
      case AttentionExerciseType.oddOneOut:
        return 'Visual focus & discrimination';
      case AttentionExerciseType.shadowMatch:
        return 'Figure-ground perception';
      case AttentionExerciseType.relatedMatch:
        return 'Logical association';
      case AttentionExerciseType.partWhole:
        return 'Completing missing parts';
      case AttentionExerciseType.concepts:
        return 'Big–small, more–less, over–under';
      case AttentionExerciseType.patternSequence:
        return 'Planning & sequencing';
      case AttentionExerciseType.pathTracing:
        return 'Hand-eye coordination';
      case AttentionExerciseType.audioDirective:
        return 'Auditory attention & listening';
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

  /// Generates an alternating easy/challenging 8-exercise daily mixed session.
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
    // 1. ODD ONE OUT
    // =========================================================================
    AttentionQuestion(
      id: 's1_odd_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.oddOneOut,
      prompt: 'Find the different fruit!',
      spokenPrompt: 'Which one is different? Tap the different fruit.',
      parentTip: 'Point to the matching apples first and say their name aloud.',
      options: [
        AttentionOption(emoji: '🍎', label: 'Apple'),
        AttentionOption(emoji: '🍌', label: 'Banana'),
        AttentionOption(emoji: '🍎', label: 'Apple'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's1_odd_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.oddOneOut,
      prompt: 'Find the different animal!',
      spokenPrompt: 'Which animal is different? Tap the different one.',
      parentTip: 'Imitate the animal sounds to engage your child\'s attention.',
      options: [
        AttentionOption(emoji: '🐱', label: 'Cat'),
        AttentionOption(emoji: '🐱', label: 'Cat'),
        AttentionOption(emoji: '🐶', label: 'Dog'),
      ],
      correctIndex: 2,
    ),
    AttentionQuestion(
      id: 's2_odd_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.oddOneOut,
      prompt: 'Find the one that is different!',
      spokenPrompt: 'Look closely — which one is different from the others?',
      parentTip: 'Give your child 3 seconds to scan each option from left to right.',
      options: [
        AttentionOption(emoji: '🚗', label: 'Car'),
        AttentionOption(emoji: '🚗', label: 'Car'),
        AttentionOption(emoji: '✈️', label: 'Airplane'),
        AttentionOption(emoji: '🚗', label: 'Car'),
      ],
      correctIndex: 2,
    ),
    AttentionQuestion(
      id: 's2_odd_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.oddOneOut,
      prompt: 'Find the heart with a different color!',
      spokenPrompt: 'Tap the heart that is a different color.',
      parentTip: 'Say the color names out loud together.',
      options: [
        AttentionOption(emoji: '❤️', label: 'Red'),
        AttentionOption(emoji: '💙', label: 'Blue'),
        AttentionOption(emoji: '❤️', label: 'Red'),
        AttentionOption(emoji: '❤️', label: 'Red'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's3_odd_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.oddOneOut,
      prompt: 'Find the one that is NOT a fruit!',
      spokenPrompt: 'Three of these are fruits, and one is different. Find the one that is not a fruit!',
      parentTip: 'Talk briefly about why it is different (food vs. clothing).',
      options: [
        AttentionOption(emoji: '🍓', label: 'Strawberry'),
        AttentionOption(emoji: '🍇', label: 'Grapes'),
        AttentionOption(emoji: '👟', label: 'Shoe'),
        AttentionOption(emoji: '🍐', label: 'Pear'),
      ],
      correctIndex: 2,
    ),
    AttentionQuestion(
      id: 's3_odd_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.oddOneOut,
      prompt: 'Find the animal that does NOT live in the ocean!',
      spokenPrompt: 'Which animal does not live in the sea? Look carefully!',
      parentTip: 'Name where each animal lives together.',
      options: [
        AttentionOption(emoji: '🐟', label: 'Fish'),
        AttentionOption(emoji: '🐙', label: 'Octopus'),
        AttentionOption(emoji: '🐳', label: 'Whale'),
        AttentionOption(emoji: '🦁', label: 'Lion'),
      ],
      correctIndex: 3,
    ),

    // =========================================================================
    // 2. SHADOW MATCH
    // =========================================================================
    AttentionQuestion(
      id: 's1_sh_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.shadowMatch,
      prompt: 'Which animal does this shadow belong to?',
      spokenPrompt: 'Whose black shadow is above? Pick the matching animal!',
      parentTip: 'Point out the shape of the ears and trunk in the shadow.',
      targetEmoji: '🐘',
      targetLabel: 'Match the Shadow',
      options: [
        AttentionOption(emoji: '🐘', label: 'Elephant'),
        AttentionOption(emoji: '🐟', label: 'Fish'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's1_sh_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.shadowMatch,
      prompt: 'Which fruit matches this shadow?',
      spokenPrompt: 'Which fruit looks like this black shadow? Tap it!',
      parentTip: 'Ask whether the shape is round or long and curved.',
      targetEmoji: '🍌',
      targetLabel: 'Match the Shadow',
      options: [
        AttentionOption(emoji: '🍎', label: 'Apple'),
        AttentionOption(emoji: '🍌', label: 'Banana'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_sh_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.shadowMatch,
      prompt: 'Find the owner of this shadow!',
      spokenPrompt: 'Which creature does this shadow belong to? Find and tap it.',
      parentTip: 'Guide your child to notice the wing shape.',
      targetEmoji: '🦋',
      targetLabel: 'Match the Shadow',
      options: [
        AttentionOption(emoji: '🐢', label: 'Turtle'),
        AttentionOption(emoji: '🦋', label: 'Butterfly'),
        AttentionOption(emoji: '🐶', label: 'Dog'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_sh_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.shadowMatch,
      prompt: 'Which vehicle matches this shadow?',
      spokenPrompt: 'Look closely at the shadow — which vehicle is this?',
      parentTip: 'Compare the shadow and each option with your finger.',
      targetEmoji: '🚀',
      targetLabel: 'Match the Shadow',
      options: [
        AttentionOption(emoji: '🚗', label: 'Car'),
        AttentionOption(emoji: '⛵', label: 'Boat'),
        AttentionOption(emoji: '🚀', label: 'Rocket'),
      ],
      correctIndex: 2,
    ),
    AttentionQuestion(
      id: 's3_sh_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.shadowMatch,
      prompt: 'Find the exact shadow match!',
      spokenPrompt: 'Find the exact match for this shadow from the four choices!',
      parentTip: 'Give time to notice small details between similar animal shapes.',
      targetEmoji: '🦖',
      targetLabel: 'Match the Shadow',
      options: [
        AttentionOption(emoji: '🦒', label: 'Giraffe'),
        AttentionOption(emoji: '🦖', label: 'Dinosaur'),
        AttentionOption(emoji: '🦘', label: 'Kangaroo'),
        AttentionOption(emoji: '🐎', label: 'Horse'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's3_sh_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.shadowMatch,
      prompt: 'Which object does this shadow belong to?',
      spokenPrompt: 'Look at the shadow and choose the matching object.',
      parentTip: 'Ask your child to inspect the curved handle and canopy.',
      targetEmoji: '☂️',
      targetLabel: 'Match the Shadow',
      options: [
        AttentionOption(emoji: '🍄', label: 'Mushroom'),
        AttentionOption(emoji: '🌳', label: 'Tree'),
        AttentionOption(emoji: '☂️', label: 'Umbrella'),
        AttentionOption(emoji: '🎈', label: 'Balloon'),
      ],
      correctIndex: 2,
    ),

    // =========================================================================
    // 3. RELATED MATCH
    // =========================================================================
    AttentionQuestion(
      id: 's1_rel_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.relatedMatch,
      prompt: 'What does the rabbit love to eat?',
      spokenPrompt: 'What does the rabbit love to eat? Pick the right one!',
      parentTip: 'Connect simple everyday pairs aloud.',
      targetEmoji: '🐰',
      targetLabel: 'Rabbit',
      options: [
        AttentionOption(emoji: '🥕', label: 'Carrot'),
        AttentionOption(emoji: '👟', label: 'Shoe'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's1_rel_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.relatedMatch,
      prompt: 'What do we open when it rains?',
      spokenPrompt: 'When it rains, what do we open to stay dry?',
      parentTip: 'Repeat the words "rain" and "umbrella" together.',
      targetEmoji: '🌧️',
      targetLabel: 'Rain',
      options: [
        AttentionOption(emoji: '🍦', label: 'Ice Cream'),
        AttentionOption(emoji: '☂️', label: 'Umbrella'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_rel_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.relatedMatch,
      prompt: 'What does a bee make?',
      spokenPrompt: 'Which food does a bee make? Find and tap it.',
      parentTip: 'Briefly explain that bees collect nectar from flowers to make honey.',
      targetEmoji: '🐝',
      targetLabel: 'Bee',
      options: [
        AttentionOption(emoji: '🍯', label: 'Honey'),
        AttentionOption(emoji: '🧀', label: 'Cheese'),
        AttentionOption(emoji: '🍞', label: 'Bread'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's2_rel_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.relatedMatch,
      prompt: 'What do we use to brush our teeth?',
      spokenPrompt: 'Which one do we use to keep our teeth clean?',
      parentTip: 'Connect this to your child\'s daily tooth-brushing routine.',
      targetEmoji: '🦷',
      targetLabel: 'Tooth',
      options: [
        AttentionOption(emoji: '✏️', label: 'Pencil'),
        AttentionOption(emoji: '🪥', label: 'Toothbrush'),
        AttentionOption(emoji: '🥄', label: 'Spoon'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's3_rel_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.relatedMatch,
      prompt: 'What opens a lock?',
      spokenPrompt: 'Which item do we need to open this lock?',
      parentTip: 'Give a real-life example of using a key to open your front door.',
      targetEmoji: '🔒',
      targetLabel: 'Lock',
      options: [
        AttentionOption(emoji: '🔨', label: 'Hammer'),
        AttentionOption(emoji: '🔑', label: 'Key'),
        AttentionOption(emoji: '✂️', label: 'Scissors'),
        AttentionOption(emoji: '📏', label: 'Ruler'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's3_rel_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.relatedMatch,
      prompt: 'Which utensil do we use to eat soup?',
      spokenPrompt: 'Which utensil do we use for warm soup?',
      parentTip: 'Talk briefly about what each kitchen utensil is used for.',
      targetEmoji: '🍲',
      targetLabel: 'Soup',
      options: [
        AttentionOption(emoji: '🍴', label: 'Fork'),
        AttentionOption(emoji: '🔪', label: 'Knife'),
        AttentionOption(emoji: '🥄', label: 'Spoon'),
        AttentionOption(emoji: '🧹', label: 'Broom'),
      ],
      correctIndex: 2,
    ),

    // =========================================================================
    // 4. PART-WHOLE
    // =========================================================================
    AttentionQuestion(
      id: 's1_pw_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.partWhole,
      prompt: 'Which part helps the car move?',
      spokenPrompt: 'What does a car roll on? Pick the right part!',
      parentTip: 'Show that a wheel is round and spins.',
      targetEmoji: '🚗',
      targetLabel: 'Car + ?',
      options: [
        AttentionOption(emoji: '🛞', label: 'Wheel'),
        AttentionOption(emoji: '🍎', label: 'Apple'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's1_pw_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.partWhole,
      prompt: 'What grows on tree branches?',
      spokenPrompt: 'Which one grows on a tree?',
      parentTip: 'Say the tree–leaf part-whole relationship together.',
      targetEmoji: '🌳',
      targetLabel: 'Tree + ?',
      options: [
        AttentionOption(emoji: '🚗', label: 'Car'),
        AttentionOption(emoji: '🍃', label: 'Leaf'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_pw_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.partWhole,
      prompt: 'Which whole food does this slice belong to?',
      spokenPrompt: 'Which whole food is this pizza slice a part of?',
      parentTip: 'Connect part and whole using everyday foods on a plate.',
      targetEmoji: '🍕',
      targetLabel: 'Complete the Whole',
      options: [
        AttentionOption(emoji: '🍰', label: 'Cake'),
        AttentionOption(emoji: '🍕', label: 'Pizza'),
        AttentionOption(emoji: '🍉', label: 'Watermelon'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_pw_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.partWhole,
      prompt: 'Which part do we open to enter a house?',
      spokenPrompt: 'Which part do we open to walk inside a house?',
      parentTip: 'Mention that a house has a door, windows, and a roof.',
      targetEmoji: '🏠',
      targetLabel: 'House + ?',
      options: [
        AttentionOption(emoji: '🚪', label: 'Door'),
        AttentionOption(emoji: '⛵', label: 'Boat'),
        AttentionOption(emoji: '🎈', label: 'Balloon'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's3_pw_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.partWhole,
      prompt: 'Which part helps a bird fly?',
      spokenPrompt: 'Which part helps a bird fly in the sky?',
      parentTip: 'Explain how feathers and wings help birds fly.',
      targetEmoji: '🐦',
      targetLabel: 'Bird + ?',
      options: [
        AttentionOption(emoji: '🛞', label: 'Wheel'),
        AttentionOption(emoji: '🪶', label: 'Feather / Wing'),
        AttentionOption(emoji: '⚓', label: 'Anchor'),
        AttentionOption(emoji: '🦴', label: 'Bone'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's3_pw_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.partWhole,
      prompt: 'What are the parts inside a book?',
      spokenPrompt: 'What parts make up a book?',
      parentTip: 'Flip the pages of a real book as a concrete example.',
      targetEmoji: '📚',
      targetLabel: 'Book + ?',
      options: [
        AttentionOption(emoji: '📄', label: 'Page'),
        AttentionOption(emoji: '🧱', label: 'Brick'),
        AttentionOption(emoji: '🛞', label: 'Wheel'),
        AttentionOption(emoji: '🎈', label: 'Balloon'),
      ],
      correctIndex: 0,
    ),

    // =========================================================================
    // 5. CORE CONCEPTS (Big-Small, More-Less, Over-Under, Long-Short)
    // =========================================================================
    AttentionQuestion(
      id: 's1_con_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.concepts,
      prompt: 'Tap the BIG ball!',
      spokenPrompt: 'Which one is big? Tap the big ball!',
      parentTip: 'Use your hands to gesture "big" and "small" as a visual cue.',
      options: [
        AttentionOption(emoji: '⚽', label: 'Big', scale: 1.55),
        AttentionOption(emoji: '⚽', label: 'Small', scale: 0.65),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's1_con_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.concepts,
      prompt: 'Find the SMALL bear!',
      spokenPrompt: 'Which one is small? Tap the small bear!',
      parentTip: 'Let your child visually compare the big and small sizes.',
      options: [
        AttentionOption(emoji: '🐻', label: 'Big', scale: 1.55),
        AttentionOption(emoji: '🐻', label: 'Small', scale: 0.65),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_con_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.concepts,
      prompt: 'Pick the box with MORE stars!',
      spokenPrompt: 'Which box has more stars? Tap it!',
      parentTip: 'Count the stars aloud together with your finger.',
      options: [
        AttentionOption(emoji: '⭐', label: 'Few', repeatCount: 1),
        AttentionOption(emoji: '⭐', label: 'Many', repeatCount: 5),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_con_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.concepts,
      prompt: 'Pick the bird ABOVE the line!',
      spokenPrompt: 'Which bird is above the line? Tap the one on top!',
      parentTip: 'Practice "above" and "under" using objects on and under a table.',
      options: [
        AttentionOption(emoji: '🐦', label: 'Above', spatialTag: 'top'),
        AttentionOption(emoji: '🐦', label: 'Under', spatialTag: 'bottom'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's3_con_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.concepts,
      prompt: 'Find the LONGEST bar!',
      spokenPrompt: 'Look at all three bars — which one is the longest?',
      parentTip: 'Compare the start and end points of each bar.',
      options: [
        AttentionOption(emoji: '📏', label: 'Short', barFraction: 0.35),
        AttentionOption(emoji: '📏', label: 'Medium', barFraction: 0.62),
        AttentionOption(emoji: '📏', label: 'Longest', barFraction: 0.95),
      ],
      correctIndex: 2,
    ),
    AttentionQuestion(
      id: 's3_con_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.concepts,
      prompt: 'Pick the basket with the FEWEST apples!',
      spokenPrompt: 'Careful! This time, find the box with the fewest apples!',
      parentTip: 'Emphasize "fewest" to strengthen flexible attention.',
      options: [
        AttentionOption(emoji: '🍎', label: '4 Apples', repeatCount: 4),
        AttentionOption(emoji: '🍎', label: '1 Apple', repeatCount: 1),
        AttentionOption(emoji: '🍎', label: '3 Apples', repeatCount: 3),
      ],
      correctIndex: 1,
    ),

    // =========================================================================
    // 6. PATTERN & SEQUENCE
    // =========================================================================
    AttentionQuestion(
      id: 's1_pat_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.patternSequence,
      prompt: 'Which fruit comes next?',
      spokenPrompt: 'Apple, banana, apple... Which one comes next?',
      parentTip: 'Read the pattern rhythmically like a song: "Apple, banana, apple, ...?"',
      sequenceItems: ['🍎', '🍌', '🍎', '?'],
      options: [
        AttentionOption(emoji: '🍌', label: 'Banana'),
        AttentionOption(emoji: '🍎', label: 'Apple'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's1_pat_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.patternSequence,
      prompt: 'Complete the next shape!',
      spokenPrompt: 'Star, heart, star... Which one comes next?',
      parentTip: 'Point to each shape in order as you read it aloud.',
      sequenceItems: ['⭐', '❤️', '⭐', '?'],
      options: [
        AttentionOption(emoji: '⭐', label: 'Star'),
        AttentionOption(emoji: '❤️', label: 'Heart'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_pat_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.patternSequence,
      prompt: 'Complete the color pattern!',
      spokenPrompt: 'Red, blue, yellow, red, blue... Which color is next?',
      parentTip: 'Repeat the 3-color rhythm out loud together.',
      sequenceItems: ['🔴', '🔵', '🟡', '🔴', '🔵', '?'],
      options: [
        AttentionOption(emoji: '🔴', label: 'Red'),
        AttentionOption(emoji: '🟡', label: 'Yellow'),
        AttentionOption(emoji: '🟢', label: 'Green'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_pat_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.patternSequence,
      prompt: 'Find the missing animal in the pattern!',
      spokenPrompt: 'Cat, dog, cat, dog... What comes next?',
      parentTip: 'Let your child discover the alternating pair rule.',
      sequenceItems: ['🐱', '🐶', '🐱', '🐶', '?'],
      options: [
        AttentionOption(emoji: '🐱', label: 'Cat'),
        AttentionOption(emoji: '🐶', label: 'Dog'),
        AttentionOption(emoji: '🐰', label: 'Rabbit'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's3_pat_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.patternSequence,
      prompt: 'First a seed, then a sprout — what comes next?',
      spokenPrompt: 'Complete the sequence: We plant a seed, a sprout grows, then what blooms?',
      parentTip: 'Reinforce time order with "first – next – last".',
      sequenceItems: ['🌰', '🌱', '?'],
      options: [
        AttentionOption(emoji: '🌻', label: 'Flower Blooms'),
        AttentionOption(emoji: '🚗', label: 'Car'),
        AttentionOption(emoji: '❄️', label: 'Snow'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's3_pat_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.patternSequence,
      prompt: 'Complete the repeating pattern!',
      spokenPrompt: 'Sun, sun, moon, sun, sun... Which one comes next?',
      parentTip: 'Give time to notice that one moon follows two suns.',
      sequenceItems: ['☀️', '☀️', '🌙', '☀️', '☀️', '?'],
      options: [
        AttentionOption(emoji: '☀️', label: 'Sun'),
        AttentionOption(emoji: '🌙', label: 'Moon'),
        AttentionOption(emoji: '⭐', label: 'Star'),
      ],
      correctIndex: 1,
    ),

    // =========================================================================
    // 7. PATH TRACING (Fine Motor & Hand-Eye Coordination)
    // =========================================================================
    AttentionQuestion(
      id: 's1_tr_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.pathTracing,
      prompt: 'Guide the bee to the flower with your finger!',
      spokenPrompt: 'Follow the line with your finger to bring the bee to the flower!',
      parentTip: 'On the first try, gently guide your child\'s hand along the path.',
      pathShape: TracePathShape.straight,
      startEmoji: '🐝',
      endEmoji: '🌸',
    ),
    AttentionQuestion(
      id: 's1_tr_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.pathTracing,
      prompt: 'Drive the car home along the road!',
      spokenPrompt: 'Follow the road with your finger to bring the car home!',
      parentTip: 'Encourage slow, steady tracing by saying "Nice and slow".',
      pathShape: TracePathShape.arc,
      startEmoji: '🚗',
      endEmoji: '🏠',
    ),
    AttentionQuestion(
      id: 's2_tr_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.pathTracing,
      prompt: 'Guide the rabbit along the wavy path to the carrot!',
      spokenPrompt: 'Trace the wavy line with your finger to help the rabbit reach the carrot!',
      parentTip: 'Encourage slowing down gently around each curve.',
      pathShape: TracePathShape.gentleWave,
      startEmoji: '🐰',
      endEmoji: '🥕',
    ),
    AttentionQuestion(
      id: 's2_tr_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.pathTracing,
      prompt: 'Guide the fish along the wavy path to the ocean!',
      spokenPrompt: 'Follow the wavy line with your finger to bring the fish to the water!',
      parentTip: 'Support tracing lightly with the index finger.',
      pathShape: TracePathShape.gentleWave,
      startEmoji: '🐟',
      endEmoji: '🌊',
    ),
    AttentionQuestion(
      id: 's3_tr_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.pathTracing,
      prompt: 'Fly the rocket along the zigzag path to the star!',
      spokenPrompt: 'Carefully follow the zigzag path to bring the rocket to the star!',
      parentTip: 'Pausing at corners to change direction greatly builds hand-eye control.',
      pathShape: TracePathShape.zigzag,
      startEmoji: '🚀',
      endEmoji: '⭐',
    ),
    AttentionQuestion(
      id: 's3_tr_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.pathTracing,
      prompt: 'Guide the butterfly along the curved path to the flower!',
      spokenPrompt: 'Stay on the curved line to bring the butterfly to the flower!',
      parentTip: 'Praise the effort upon completion to build confidence.',
      pathShape: TracePathShape.loopCurve,
      startEmoji: '🦋',
      endEmoji: '🌻',
    ),

    // =========================================================================
    // 8. AUDIO DIRECTIVES (Auditory Attention & Listening)
    // =========================================================================
    AttentionQuestion(
      id: 's1_aud_1',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.audioDirective,
      prompt: 'Listen and tap the SUN!',
      spokenPrompt: 'Listen carefully. Tap the sun!',
      parentTip: 'Tap the speaker button anytime to replay the audio prompt.',
      options: [
        AttentionOption(emoji: '☀️', label: 'Sun'),
        AttentionOption(emoji: '🌙', label: 'Moon'),
      ],
      correctIndex: 0,
    ),
    AttentionQuestion(
      id: 's1_aud_2',
      stage: AttentionStage.stage1,
      type: AttentionExerciseType.audioDirective,
      prompt: 'Listen and tap the BALLOON!',
      spokenPrompt: 'Listen closely and tap the red balloon!',
      parentTip: 'Gently encourage waiting until the full sentence finishes.',
      options: [
        AttentionOption(emoji: '🚗', label: 'Car'),
        AttentionOption(emoji: '🎈', label: 'Balloon'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_aud_1',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.audioDirective,
      prompt: 'Listen and find the GREEN frog!',
      spokenPrompt: 'Listen carefully. Tap the green frog!',
      parentTip: 'Combining color and object clues strengthens auditory working memory.',
      options: [
        AttentionOption(emoji: '🐥', label: 'Chick'),
        AttentionOption(emoji: '🐸', label: 'Frog'),
        AttentionOption(emoji: '🐞', label: 'Ladybug'),
      ],
      correctIndex: 1,
    ),
    AttentionQuestion(
      id: 's2_aud_2',
      stage: AttentionStage.stage2,
      type: AttentionExerciseType.audioDirective,
      prompt: 'Listen and pick the FLYING vehicle!',
      spokenPrompt: 'Tap the vehicle that flies in the sky!',
      parentTip: 'Encourage listening for descriptive clues rather than just names.',
      options: [
        AttentionOption(emoji: '🚂', label: 'Train'),
        AttentionOption(emoji: '⛵', label: 'Boat'),
        AttentionOption(emoji: '✈️', label: 'Airplane'),
      ],
      correctIndex: 2,
    ),
    AttentionQuestion(
      id: 's3_aud_1',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.audioDirective,
      prompt: 'Tap the SUN first, then the CLOUD!',
      spokenPrompt: 'Two-step challenge! Tap the sun first, then tap the cloud!',
      parentTip: 'Two-step directions strengthen short-term auditory memory.',
      options: [
        AttentionOption(emoji: '☀️', label: 'Sun'),
        AttentionOption(emoji: '☁️', label: 'Cloud'),
        AttentionOption(emoji: '⭐', label: 'Star'),
        AttentionOption(emoji: '🌈', label: 'Rainbow'),
      ],
      orderedTargetIndices: [0, 1],
    ),
    AttentionQuestion(
      id: 's3_aud_2',
      stage: AttentionStage.stage3,
      type: AttentionExerciseType.audioDirective,
      prompt: 'Tap the APPLE first, then the BANANA!',
      spokenPrompt: 'Listen carefully! Tap the apple first, then tap the banana!',
      parentTip: 'After the first tap, ask: "What was the second one?"',
      options: [
        AttentionOption(emoji: '🍇', label: 'Grapes'),
        AttentionOption(emoji: '🍎', label: 'Apple'),
        AttentionOption(emoji: '🍌', label: 'Banana'),
        AttentionOption(emoji: '🍓', label: 'Strawberry'),
      ],
      orderedTargetIndices: [1, 2],
    ),
  ];
}
