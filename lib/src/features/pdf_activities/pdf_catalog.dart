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
        return 'All';
      case PdfSubGroup.letters:
        return 'Letters';
      case PdfSubGroup.numbers:
        return 'Numbers';
      case PdfSubGroup.animals:
        return 'Animals';
      case PdfSubGroup.flowers:
        return 'Flowers';
      case PdfSubGroup.fruits:
        return 'Fruits';
      case PdfSubGroup.vegetables:
        return 'Vegetables';
      case PdfSubGroup.basicLines:
        return 'Basic Lines';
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
      title: 'Coloring Worksheets',
      subtitle: 'Letters, numbers, animals, flowers, fruits & vegetables',
      icon: Icons.palette_rounded,
      gradient: [Color(0xFFEC4899), Color(0xFFF472B6)],
      hasSubGroups: true,
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.dashedTrace,
      title: 'Dashed Line Tracing',
      subtitle: 'Connect the dashed lines to reveal the picture',
      icon: Icons.draw_rounded,
      gradient: [Color(0xFF7C3AED), Color(0xFFA78BFA)],
      hasSubGroups: true,
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.conceptsShadow,
      title: 'Concepts, Shadows & Patterns',
      subtitle: 'Shadow matching, big-small, more-less & patterns',
      icon: Icons.compare_rounded,
      gradient: [Color(0xFF0284C7), Color(0xFF38BDF8)],
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.literacy,
      title: 'Reading, Writing & Phonics',
      subtitle: 'Letter practice rows, phonics blending & first words',
      icon: Icons.menu_book_rounded,
      gradient: [Color(0xFF059669), Color(0xFF34D399)],
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.math,
      title: 'Early Math',
      subtitle: 'Numbers 1–20, counting, addition & subtraction',
      icon: Icons.calculate_rounded,
      gradient: [Color(0xFFD97706), Color(0xFFFBBF24)],
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.cutPaste,
      title: 'Cut, Paste & Scissors',
      subtitle: 'Straight, zigzag & wavy scissor skill sheets',
      icon: Icons.content_cut_rounded,
      gradient: [Color(0xFFEA580C), Color(0xFFFB923C)],
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.cardsRoutine,
      title: 'AAC Cards & Routine Board',
      subtitle: 'Cuttable communication/emotion cards & daily routine board',
      icon: Icons.view_agenda_rounded,
      gradient: [Color(0xFF0D9488), Color(0xFF2DD4BF)],
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.specialDays,
      title: 'Global Awareness Days',
      subtitle: 'April 2 World Autism Day & Dec 3 Disability Day',
      icon: Icons.public_rounded,
      gradient: [Color(0xFFE11D48), Color(0xFFFB7185)],
    ),
    PdfCategoryMeta(
      id: PdfCategoryId.certificateReward,
      title: 'Certificates & Reward Charts',
      subtitle: 'Personalized Achievement Certificate & Star Chart',
      icon: Icons.workspace_premium_rounded,
      gradient: [Color(0xFF4F46E5), Color(0xFF818CF8)],
    ),
  ];

  static const List<MapEntry<String, String>> _animals = [
    MapEntry('cat', 'Cat'),
    MapEntry('dog', 'Dog'),
    MapEntry('butterfly', 'Butterfly'),
    MapEntry('fish', 'Fish'),
    MapEntry('bird', 'Bird'),
    MapEntry('turtle', 'Turtle'),
    MapEntry('bee', 'Bee'),
    MapEntry('elephant', 'Elephant'),
  ];

  static const List<MapEntry<String, String>> _flowers = [
    MapEntry('daisy', 'Daisy'),
    MapEntry('tulip', 'Tulip'),
    MapEntry('sunflower', 'Sunflower'),
    MapEntry('rose', 'Rose'),
    MapEntry('clover', 'Clover'),
    MapEntry('potflower', 'Potted Flower'),
  ];

  static const List<MapEntry<String, String>> _fruits = [
    MapEntry('apple', 'Apple'),
    MapEntry('banana', 'Banana'),
    MapEntry('strawberry', 'Strawberry'),
    MapEntry('pear', 'Pear'),
    MapEntry('grapes', 'Grapes'),
    MapEntry('cherry', 'Cherry'),
    MapEntry('watermelon', 'Watermelon'),
    MapEntry('orange', 'Orange'),
  ];

  static const List<MapEntry<String, String>> _vegetables = [
    MapEntry('carrot', 'Carrot'),
    MapEntry('tomato', 'Tomato'),
    MapEntry('corn', 'Corn'),
    MapEntry('broccoli', 'Broccoli'),
    MapEntry('pepper', 'Pepper'),
    MapEntry('eggplant', 'Eggplant'),
    MapEntry('pumpkin', 'Pumpkin'),
    MapEntry('pea', 'Peas'),
  ];

  static const List<String> _englishLetters = [
    'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J',
    'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T',
    'U', 'V', 'W', 'X', 'Y', 'Z',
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

    // 1) COLORING WORKSHEETS
    for (final l in _englishLetters) {
      list.add(PdfWorksheetItem(
        id: 'col_let_$l',
        category: PdfCategoryId.coloring,
        subGroup: PdfSubGroup.letters,
        kind: PdfWorksheetKind.coloringLetter,
        title: 'Letter $l Coloring',
        instruction: 'Color the uppercase and lowercase letter "$l" with your favorite colors!',
        shapeKey: l,
      ));
    }
    for (var n = 0; n <= 9; n++) {
      list.add(PdfWorksheetItem(
        id: 'col_num_$n',
        category: PdfCategoryId.coloring,
        subGroup: PdfSubGroup.numbers,
        kind: PdfWorksheetKind.coloringNumber,
        title: 'Number $n Coloring',
        instruction: 'Color the number $n and count and color the matching shapes!',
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
        title: '${e.value} Coloring',
        instruction: 'Color the cute ${e.value.toLowerCase()} carefully inside the lines!',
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
        title: '${e.value} Coloring',
        instruction: 'Color the beautiful ${e.value.toLowerCase()} with bright colors!',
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
        title: '${e.value} Coloring',
        instruction: 'Color the delicious ${e.value.toLowerCase()}!',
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
        title: '${e.value} Coloring',
        instruction: 'Color the healthy ${e.value.toLowerCase()}!',
        shapeKey: e.key,
        extraText: e.value,
      ));
    }

    // 2) DASHED LINE TRACING
    list.addAll(const [
      PdfWorksheetItem(
        id: 'tr_line_straight',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.basicLines,
        kind: PdfWorksheetKind.basicLines,
        title: 'Straight & Horizontal Line Tracing',
        instruction: 'Trace carefully along the dashed lines from left to right!',
        shapeKey: 'straight',
      ),
      PdfWorksheetItem(
        id: 'tr_line_wave',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.basicLines,
        kind: PdfWorksheetKind.basicLines,
        title: 'Wavy Line Tracing',
        instruction: 'Follow the wavy dashed lines smoothly without lifting your pencil!',
        shapeKey: 'wave',
      ),
      PdfWorksheetItem(
        id: 'tr_line_zigzag',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.basicLines,
        kind: PdfWorksheetKind.basicLines,
        title: 'Zigzag Line Tracing',
        instruction: 'Pause at each corner as you complete the zigzag lines!',
        shapeKey: 'zigzag',
      ),
    ]);

    for (final l in _englishLetters) {
      list.add(PdfWorksheetItem(
        id: 'tr_let_$l',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.letters,
        kind: PdfWorksheetKind.dashedLetter,
        title: 'Letter $l Dashed Tracing',
        instruction: 'Connect the dashed lines to reveal the letter "$l"!',
        shapeKey: l,
      ));
    }
    for (var n = 0; n <= 9; n++) {
      list.add(PdfWorksheetItem(
        id: 'tr_num_$n',
        category: PdfCategoryId.dashedTrace,
        subGroup: PdfSubGroup.numbers,
        kind: PdfWorksheetKind.dashedNumber,
        title: 'Number $n Dashed Tracing',
        instruction: 'Trace over the dashed lines to complete the number "$n"!',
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
        title: '${e.value} Dashed Tracing',
        instruction: 'Trace the dashed lines to complete the ${e.value.toLowerCase()}, then color it!',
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
        title: '${e.value} Dashed Tracing',
        instruction: 'Trace the dashed lines to complete the ${e.value.toLowerCase()}!',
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
        title: '${e.value} Dashed Tracing',
        instruction: 'Trace the dashed lines to complete the ${e.value.toLowerCase()}!',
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
        title: '${e.value} Dashed Tracing',
        instruction: 'Trace the dashed lines to complete the ${e.value.toLowerCase()}!',
        shapeKey: e.key,
        extraText: e.value,
      ));
    }

    // 3) CONCEPTS, SHADOWS & PATTERNS
    list.addAll(const [
      PdfWorksheetItem(
        id: 'cs_shadow_1',
        category: PdfCategoryId.conceptsShadow,
        kind: PdfWorksheetKind.shadowMatchSheet,
        title: 'Shadow Matching – Animals & Fruits',
        instruction: 'Draw a line from each picture on the left to its matching black shadow on the right!',
        shapeKey: 'set1',
      ),
      PdfWorksheetItem(
        id: 'cs_shadow_2',
        category: PdfCategoryId.conceptsShadow,
        kind: PdfWorksheetKind.shadowMatchSheet,
        title: 'Shadow Matching – Flowers & Vegetables',
        instruction: 'Connect each object on the left with its matching black silhouette!',
        shapeKey: 'set2',
      ),
      PdfWorksheetItem(
        id: 'cs_big_small',
        category: PdfCategoryId.conceptsShadow,
        kind: PdfWorksheetKind.conceptSheet,
        title: 'Big – Small Concept',
        instruction: 'Circle the BIG shape in each row and color the SMALL one!',
        shapeKey: 'big_small',
      ),
      PdfWorksheetItem(
        id: 'cs_many_few',
        category: PdfCategoryId.conceptsShadow,
        kind: PdfWorksheetKind.conceptSheet,
        title: 'More – Less Concept',
        instruction: 'Check the box in each row that has MORE objects!',
        shapeKey: 'many_few',
      ),
      PdfWorksheetItem(
        id: 'cs_long_short',
        category: PdfCategoryId.conceptsShadow,
        kind: PdfWorksheetKind.conceptSheet,
        title: 'Long – Short Concept',
        instruction: 'Color the LONG bar and circle the SHORT bar!',
        shapeKey: 'long_short',
      ),
      PdfWorksheetItem(
        id: 'cs_pattern',
        category: PdfCategoryId.conceptsShadow,
        kind: PdfWorksheetKind.patternSheet,
        title: 'Complete the Shape Pattern',
        instruction: 'Follow the shape sequence in each row and draw the next shape in the empty box!',
        shapeKey: 'shapes',
      ),
    ]);

    // 4) READING, WRITING & PHONICS
    list.addAll(const [
      PdfWorksheetItem(
        id: 'lit_vowels',
        category: PdfCategoryId.literacy,
        kind: PdfWorksheetKind.letterPracticeRow,
        title: 'Vowel Writing Practice (A-E-I-O-U)',
        instruction: 'Trace the dashed vowels first, then write them on the empty lines!',
        shapeKey: 'A,E,I,O,U',
      ),
      PdfWorksheetItem(
        id: 'lit_group1',
        category: PdfCategoryId.literacy,
        kind: PdfWorksheetKind.letterPracticeRow,
        title: 'First Reading Letters (S-A-T-P-I-N)',
        instruction: 'Write each letter neatly along the guide lines!',
        shapeKey: 'S,A,T,P,I,N',
      ),
      PdfWorksheetItem(
        id: 'lit_syllables_1',
        category: PdfCategoryId.literacy,
        kind: PdfWorksheetKind.syllableSheet,
        title: 'Phonics Blending (BA-BE-CA-MA-PA-TA)',
        instruction: 'Blend the two letters, read the syllable aloud, and write it!',
        shapeKey: 'open',
      ),
      PdfWorksheetItem(
        id: 'lit_words_1',
        category: PdfCategoryId.literacy,
        kind: PdfWorksheetKind.syllableSheet,
        title: 'First Words Reading & Writing (CAT, DOG, MOM, DAD)',
        instruction: 'Sound out each word aloud and write it on the line below!',
        shapeKey: 'words',
      ),
    ]);

    // 5) EARLY MATH
    list.addAll(const [
      PdfWorksheetItem(
        id: 'math_1_5',
        category: PdfCategoryId.math,
        kind: PdfWorksheetKind.mathNumberWrite,
        title: 'Numbers 1–5 Tracing & Counting',
        instruction: 'Trace each number and count and color the matching circles!',
        shapeKey: '1-5',
      ),
      PdfWorksheetItem(
        id: 'math_6_10',
        category: PdfCategoryId.math,
        kind: PdfWorksheetKind.mathNumberWrite,
        title: 'Numbers 6–10 Tracing & Counting',
        instruction: 'Trace each number and color the matching number of shapes!',
        shapeKey: '6-10',
      ),
      PdfWorksheetItem(
        id: 'math_count_20',
        category: PdfCategoryId.math,
        kind: PdfWorksheetKind.mathCounting,
        title: 'Fill in Missing Numbers 1–20',
        instruction: 'Write the missing numbers from 1 to 20 in the empty boxes!',
        shapeKey: '1-20',
      ),
      PdfWorksheetItem(
        id: 'math_add',
        category: PdfCategoryId.math,
        kind: PdfWorksheetKind.mathAddSub,
        title: 'Visual Addition Practice',
        instruction: 'Count both groups of shapes together and write the total in the box!',
        shapeKey: 'add',
      ),
      PdfWorksheetItem(
        id: 'math_sub',
        category: PdfCategoryId.math,
        kind: PdfWorksheetKind.mathAddSub,
        title: 'Visual Subtraction Practice',
        instruction: 'Subtract the crossed-out shapes and write how many remain!',
        shapeKey: 'sub',
      ),
    ]);

    // 6) CUT, PASTE & SCISSORS
    list.addAll(const [
      PdfWorksheetItem(
        id: 'cut_straight',
        category: PdfCategoryId.cutPaste,
        kind: PdfWorksheetKind.cutPasteSheet,
        title: 'Straight Line Scissor Practice',
        instruction: 'With parent supervision, cut carefully along the straight dashed lines!',
        shapeKey: 'straight',
      ),
      PdfWorksheetItem(
        id: 'cut_zigzag',
        category: PdfCategoryId.cutPaste,
        kind: PdfWorksheetKind.cutPasteSheet,
        title: 'Zigzag Scissor Practice',
        instruction: 'Follow the zigzag dashed lines carefully with safety scissors!',
        shapeKey: 'zigzag',
      ),
      PdfWorksheetItem(
        id: 'cut_wave',
        category: PdfCategoryId.cutPaste,
        kind: PdfWorksheetKind.cutPasteSheet,
        title: 'Wavy Line Scissor Practice',
        instruction: 'Cut slowly along the curved paths to strengthen fine motor skills!',
        shapeKey: 'wave',
      ),
      PdfWorksheetItem(
        id: 'cut_shapes',
        category: PdfCategoryId.cutPaste,
        kind: PdfWorksheetKind.cutPasteSheet,
        title: 'Cut and Match the Shapes',
        instruction: 'Cut out the shapes at the bottom and paste them into the matching outlines above!',
        shapeKey: 'shapes',
      ),
    ]);

    // 7) AAC CARDS & ROUTINE BOARD
    list.addAll(const [
      PdfWorksheetItem(
        id: 'card_needs',
        category: PdfCategoryId.cardsRoutine,
        kind: PdfWorksheetKind.cuttableCards,
        title: 'Cuttable Basic Needs AAC Cards',
        instruction: 'Cut along the dashed lines to use as communication cards at home or school.',
        shapeKey: 'needs',
      ),
      PdfWorksheetItem(
        id: 'card_emotions',
        category: PdfCategoryId.cardsRoutine,
        kind: PdfWorksheetKind.cuttableCards,
        title: 'Cuttable Emotion Cards',
        instruction: 'Cut out Happy, Sad, Angry, Surprised, Calm, and Tired cards for emotion practice.',
        shapeKey: 'emotions',
      ),
      PdfWorksheetItem(
        id: 'routine_board',
        category: PdfCategoryId.cardsRoutine,
        kind: PdfWorksheetKind.dailyRoutineBoard,
        title: 'Printable Daily Routine Wall Board',
        instruction: 'Print and hang in your child\'s room; place a check or star on each completed step.',
        shapeKey: 'daily',
      ),
    ]);

    // 8) GLOBAL AWARENESS DAYS (International UN days only)
    list.addAll(const [
      PdfWorksheetItem(
        id: 'sp_2nisan',
        category: PdfCategoryId.specialDays,
        kind: PdfWorksheetKind.specialDayPoster,
        title: 'April 2 – World Autism Awareness Day Poster',
        instruction: 'Celebrate neurodiversity! Color the stars, puzzle pieces, and hearts in blue.',
        shapeKey: '2nisan',
        extraText: 'April 2 – World Autism Awareness Day',
      ),
      PdfWorksheetItem(
        id: 'sp_3aralik',
        category: PdfCategoryId.specialDays,
        kind: PdfWorksheetKind.specialDayPoster,
        title: 'December 3 – International Day of Persons with Disabilities',
        instruction: 'Inclusion and kindness for all! Color the hearts and flowers brightly.',
        shapeKey: '3aralik',
        extraText: 'December 3 – International Day of Persons with Disabilities',
      ),
    ]);

    // 9) PERSONALIZED CERTIFICATES & REWARD CHARTS
    list.addAll(const [
      PdfWorksheetItem(
        id: 'cert_aferin',
        category: PdfCategoryId.certificateReward,
        kind: PdfWorksheetKind.certificate,
        title: 'Personalized "Certificate of Achievement"',
        instruction: 'Enter your child\'s name above to instantly create a personalized A4 certificate!',
        shapeKey: 'certificate',
      ),
      PdfWorksheetItem(
        id: 'reward_stars',
        category: PdfCategoryId.certificateReward,
        kind: PdfWorksheetKind.rewardChart,
        title: 'Weekly Star Reward Chart (Token Board)',
        instruction: 'Hang on the fridge or wall; add a star sticker for each goal completed each day.',
        shapeKey: 'reward',
      ),
    ]);

    return list;
  }
}
