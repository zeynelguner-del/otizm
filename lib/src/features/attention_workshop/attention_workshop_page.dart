import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'attention_models.dart';

class AttentionWorkshopBody extends StatefulWidget {
  const AttentionWorkshopBody({super.key});

  @override
  State<AttentionWorkshopBody> createState() => _AttentionWorkshopBodyState();
}

class _AttentionWorkshopBodyState extends State<AttentionWorkshopBody> {
  AttentionStage _selectedStage = AttentionStage.stage1;
  int _completedStars = 0;

  void _openSession(String title, List<AttentionQuestion> questions) {
    if (questions.isEmpty) return;
    Navigator.of(context)
        .push<int>(
      MaterialPageRoute(
        builder: (_) => _AttentionSessionPage(
          title: title,
          stage: _selectedStage,
          questions: questions,
        ),
      ),
    )
        .then((earned) {
      if (earned != null && earned > 0 && mounted) {
        setState(() {
          _completedStars += earned;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final stageColor = _selectedStage.color;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      physics: const BouncingScrollPhysics(),
      children: [
        // Stage Selector Banner
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [stageColor, stageColor.withOpacity(0.78)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: stageColor.withOpacity(0.26),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.22),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.psychology_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '3-Stage Attention & Focus Builder',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _selectedStage.subtitle,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.92),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_completedStars > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.22),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: Color(0xFFFFE055),
                            size: 18,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '$_completedStars',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              // 3 Stage Chips
              Row(
                children: AttentionStage.values.map((st) {
                  final selected = st == _selectedStage;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: st == AttentionStage.stage3 ? 0 : 8,
                      ),
                      child: InkWell(
                        onTap: () => setState(() => _selectedStage = st),
                        borderRadius: BorderRadius.circular(14),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 6,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? Colors.white
                                : Colors.white.withOpacity(0.18),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            children: [
                              Text(
                                st.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 13,
                                  color: selected ? st.color : Colors.white,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                st == AttentionStage.stage1
                                    ? 'Ages 2–3'
                                    : st == AttentionStage.stage2
                                        ? 'Ages 3–4'
                                        : 'Ages 4–6',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 11,
                                  color: selected
                                      ? st.color.withOpacity(0.8)
                                      : Colors.white.withOpacity(0.88),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Daily Mixed Session CTA Card (Alternating Easy/Hard Pacing)
        Card(
          margin: EdgeInsets.zero,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () {
              final session =
                  AttentionContentBank.buildDailyMixedSession(_selectedStage);
              _openSession(
                '${_selectedStage.title} · Daily Mixed Session',
                session,
              );
            },
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF3D25A8), Color(0xFF6D28D9)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF4F46E5).withOpacity(0.28),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE055).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.play_circle_fill_rounded,
                      color: Color(0xFFFFE055),
                      size: 36,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFE055),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'RECOMMENDED · 5–7 MIN · 8 ACTIVITIES',
                            style: TextStyle(
                              color: Color(0xFF1D1252),
                              fontSize: 9.5,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${_selectedStage.title} Daily Mixed Session',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 16.5,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Alternates easy and challenging tasks so children stay focused and motivated.',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.88),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        Row(
          children: [
            const Icon(Icons.grid_view_rounded,
                size: 20, color: Color(0xFF374151)),
            const SizedBox(width: 8),
            Text(
              '8 Skill Areas (${_selectedStage.ageRange})',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: Color(0xFF111827),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // 8 Exercise Type Cards Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: AttentionExerciseType.values.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.18,
          ),
          itemBuilder: (context, index) {
            final exType = AttentionExerciseType.values[index];
            final pool =
                AttentionContentBank.questionsFor(_selectedStage, exType);
            return InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => _openSession(
                '${exType.title} (${_selectedStage.title})',
                pool,
              ),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: exType.gradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: exType.gradient.first.withOpacity(0.24),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.24),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            exType.icon,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.22),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '${pool.length} tasks',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          exType.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 14.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          exType.shortDesc,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _AttentionSessionPage extends StatefulWidget {
  final String title;
  final AttentionStage stage;
  final List<AttentionQuestion> questions;

  const _AttentionSessionPage({
    required this.title,
    required this.stage,
    required this.questions,
  });

  @override
  State<_AttentionSessionPage> createState() => _AttentionSessionPageState();
}

class _AttentionSessionPageState extends State<_AttentionSessionPage> {
  final FlutterTts _tts = FlutterTts();
  int _index = 0;
  int _stars = 0;
  bool _solved = false;
  bool _finished = false;
  String? _feedbackText;
  bool _feedbackPositive = true;
  int? _wrongIndex;
  // For multi-step Stage 3 audio directives
  final List<int> _tappedSteps = [];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('en-US');
      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.05);
      _speakCurrent();
    } catch (_) {}
  }

  Future<void> _speak(String text) async {
    try {
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {}
  }

  void _speakCurrent() {
    if (_index < widget.questions.length) {
      _speak(widget.questions[_index].spokenPrompt);
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  void _onOptionTap(int tappedIdx) {
    if (_solved) return;
    final q = widget.questions[_index];

    // Two-step ordered audio directive
    if (q.orderedTargetIndices != null && q.orderedTargetIndices!.isNotEmpty) {
      final expectedIdx = q.orderedTargetIndices![_tappedSteps.length];
      if (tappedIdx == expectedIdx) {
        setState(() {
          _tappedSteps.add(tappedIdx);
          _wrongIndex = null;
        });
        if (_tappedSteps.length == q.orderedTargetIndices!.length) {
          _markCorrect();
        } else {
          setState(() {
            _feedbackPositive = true;
            _feedbackText = 'Awesome! Now tap the 2nd item!';
          });
          _speak('Awesome! Now tap the second one!');
        }
      } else {
        _markWrong(tappedIdx);
      }
      return;
    }

    if (tappedIdx == q.correctIndex) {
      _markCorrect();
    } else {
      _markWrong(tappedIdx);
    }
  }

  void _markCorrect() {
    final praises = [
      'Wonderful! Great job!',
      'You did it so well!',
      'Awesome, you got it right!',
      'Bravo! Amazing focus!',
    ];
    final praise = praises[_index % praises.length];
    setState(() {
      _solved = true;
      _stars++;
      _wrongIndex = null;
      _feedbackPositive = true;
      _feedbackText = '⭐ $praise';
    });
    _speak(praise);
  }

  void _markWrong(int tappedIdx) {
    setState(() {
      _wrongIndex = tappedIdx;
      _feedbackPositive = false;
      _feedbackText = 'Let\'s try again — you can do it!';
    });
    _speak('Let\'s try again, you can do it!');
  }

  void _next() {
    if (_index + 1 >= widget.questions.length) {
      setState(() => _finished = true);
      _speak('Congratulations! You completed all attention tasks!');
      return;
    }
    setState(() {
      _index++;
      _solved = false;
      _wrongIndex = null;
      _feedbackText = null;
      _tappedSteps.clear();
    });
    _speakCurrent();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.stage.color;
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: color),
        title: Text(
          widget.title,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w900,
            fontSize: 16.5,
          ),
        ),
        actions: [
          if (!_finished)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '${_index + 1} / ${widget.questions.length}',
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w900,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      body: _finished ? _buildSummary(color) : _buildQuestionBody(color),
    );
  }

  Widget _buildSummary(Color color) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🎉', style: TextStyle(fontSize: 64)),
              const SizedBox(height: 12),
              const Text(
                'Session Complete!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'You earned $_stars stars! Short daily sessions quickly build lasting focus.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4B5563),
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 6,
                children: List.generate(
                  math.min(_stars, 8),
                  (_) => const Icon(
                    Icons.star_rounded,
                    color: Color(0xFFF59E0B),
                    size: 34,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).pop(_stars),
                  icon: const Icon(Icons.check_circle_rounded),
                  label: const Text(
                    'Back to Workshop',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuestionBody(Color color) {
    final q = widget.questions[_index];
    final progress = (_index + (_solved ? 1 : 0)) / widget.questions.length;

    return Column(
      children: [
        LinearProgressIndicator(
          value: progress,
          minHeight: 6,
          backgroundColor: color.withOpacity(0.14),
          color: color,
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Parent Mini Tip
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFFDE68A)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.lightbulb_rounded,
                        color: Color(0xFFD97706),
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Parent Tip: ${q.parentTip}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF92400E),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Exercise Type Pill + Prompt + Speak Button
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: q.type.gradient.first.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                q.type.title,
                                style: TextStyle(
                                  color: q.type.gradient.first,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              q.prompt,
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF111827),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Material(
                        color: color,
                        borderRadius: BorderRadius.circular(16),
                        child: InkWell(
                          onTap: _speakCurrent,
                          borderRadius: BorderRadius.circular(16),
                          child: const Padding(
                            padding: EdgeInsets.all(12),
                            child: Icon(
                              Icons.volume_up_rounded,
                              color: Colors.white,
                              size: 26,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Question Visual Area
                if (q.type == AttentionExerciseType.pathTracing)
                  _FingerTraceBoard(
                    key: ValueKey(q.id),
                    shape: q.pathShape ?? TracePathShape.straight,
                    startEmoji: q.startEmoji ?? '🐝',
                    endEmoji: q.endEmoji ?? '🌸',
                    accentColor: color,
                    completed: _solved,
                    onCompleted: _markCorrect,
                  )
                else ...[
                  if (q.targetEmoji != null) _buildTargetCard(q, color),
                  if (q.sequenceItems != null) _buildSequenceStrip(q, color),
                  if (q.targetEmoji != null || q.sequenceItems != null)
                    const SizedBox(height: 16),
                  _buildOptionsGrid(q, color),
                ],

                if (_feedbackText != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: _feedbackPositive
                          ? const Color(0xFFDCFCE7)
                          : const Color(0xFFFEE2E2),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _feedbackPositive
                            ? const Color(0xFF86EFAC)
                            : const Color(0xFFFCA5A5),
                      ),
                    ),
                    child: Text(
                      _feedbackText!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: _feedbackPositive
                            ? const Color(0xFF166534)
                            : const Color(0xFF991B1B),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (_solved)
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 14),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _next,
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: Text(
                    _index + 1 >= widget.questions.length
                        ? 'Finish Session'
                        : 'Next Task',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTargetCard(AttentionQuestion q, Color color) {
    final isShadow = q.type == AttentionExerciseType.shadowMatch;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withOpacity(0.22), width: 2),
      ),
      child: Column(
        children: [
          isShadow
              ? ColorFiltered(
                  colorFilter: const ColorFilter.mode(
                    Color(0xFF1E293B),
                    BlendMode.srcIn,
                  ),
                  child: Text(
                    q.targetEmoji!,
                    style: const TextStyle(fontSize: 78),
                  ),
                )
              : Text(
                  q.targetEmoji!,
                  style: const TextStyle(fontSize: 74),
                ),
          if (q.targetLabel != null) ...[
            const SizedBox(height: 8),
            Text(
              q.targetLabel!,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSequenceStrip(AttentionQuestion q, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withOpacity(0.22), width: 2),
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 8,
        runSpacing: 8,
        children: q.sequenceItems!.map((item) {
          final isMissing = item == '?';
          return Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isMissing
                  ? const Color(0xFFFEF3C7)
                  : const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isMissing
                    ? const Color(0xFFF59E0B)
                    : const Color(0xFFE2E8F0),
                width: isMissing ? 2.5 : 1.5,
              ),
            ),
            child: Text(
              isMissing && _solved ? q.options[q.correctIndex].emoji : item,
              style: TextStyle(
                fontSize: isMissing && !_solved ? 26 : 30,
                fontWeight: FontWeight.w900,
                color: const Color(0xFFD97706),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildOptionsGrid(AttentionQuestion q, Color color) {
    final cols = q.options.length == 2
        ? 2
        : q.options.length == 3
            ? 3
            : 2;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: q.options.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: cols == 3 ? 0.88 : 1.12,
      ),
      itemBuilder: (context, i) {
        final opt = q.options[i];
        final isCorrectSelected =
            _solved && (i == q.correctIndex || _tappedSteps.contains(i));
        final isStepDone = _tappedSteps.contains(i);
        final isWrong = _wrongIndex == i;

        Color borderColor = const Color(0xFFE2E8F0);
        Color bgColor = Colors.white;
        if (isCorrectSelected || isStepDone) {
          borderColor = const Color(0xFF10B981);
          bgColor = const Color(0xFFECFDF5);
        } else if (isWrong) {
          borderColor = const Color(0xFFEF4444);
          bgColor = const Color(0xFFFEF2F2);
        }

        return InkWell(
          onTap: () => _onOptionTap(i),
          borderRadius: BorderRadius.circular(22),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: borderColor, width: 2.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Center(
                    child: _buildOptionVisual(opt),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  opt.label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOptionVisual(AttentionOption opt) {
    // Length bar visualization (long vs short)
    if (opt.barFraction != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Align(
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: opt.barFraction,
            child: Container(
              height: 24,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2563EB), Color(0xFF38BDF8)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      );
    }

    // Spatial above/below visualization
    if (opt.spatialTag != null) {
      final isTop = opt.spatialTag == 'top';
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isTop) Text(opt.emoji, style: const TextStyle(fontSize: 40)),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
            height: 5,
            decoration: BoxDecoration(
              color: const Color(0xFF475569),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          if (!isTop) Text(opt.emoji, style: const TextStyle(fontSize: 40)),
        ],
      );
    }

    // Quantity visualization (many vs few)
    if (opt.repeatCount > 1) {
      return Wrap(
        alignment: WrapAlignment.center,
        spacing: 4,
        runSpacing: 4,
        children: List.generate(
          opt.repeatCount,
          (_) => Text(opt.emoji, style: const TextStyle(fontSize: 28)),
        ),
      );
    }

    // Scaled or standard emoji
    return Text(
      opt.emoji,
      style: TextStyle(fontSize: 48 * opt.scale),
    );
  }
}

/// Interactive finger-tracing canvas for El-Göz Koordinasyonu & İnce Motor.
class _FingerTraceBoard extends StatefulWidget {
  final TracePathShape shape;
  final String startEmoji;
  final String endEmoji;
  final Color accentColor;
  final bool completed;
  final VoidCallback onCompleted;

  const _FingerTraceBoard({
    super.key,
    required this.shape,
    required this.startEmoji,
    required this.endEmoji,
    required this.accentColor,
    required this.completed,
    required this.onCompleted,
  });

  @override
  State<_FingerTraceBoard> createState() => _FingerTraceBoardState();
}

class _FingerTraceBoardState extends State<_FingerTraceBoard> {
  final List<Offset> _drawnPoints = [];
  final Set<int> _hitCheckpoints = {};
  bool _firedComplete = false;

  List<Offset> _computeCheckpoints(Size size) {
    final pts = <Offset>[];
    const count = 16;
    final left = 56.0;
    final right = size.width - 56.0;
    final midY = size.height / 2;
    for (var i = 0; i <= count; i++) {
      final t = i / count;
      final x = left + (right - left) * t;
      double y = midY;
      switch (widget.shape) {
        case TracePathShape.straight:
          y = midY;
          break;
        case TracePathShape.arc:
          y = midY - math.sin(t * math.pi) * (size.height * 0.28);
          break;
        case TracePathShape.gentleWave:
          y = midY - math.sin(t * math.pi * 2) * (size.height * 0.24);
          break;
        case TracePathShape.zigzag:
          final seg = (t * 4);
          final frac = seg - seg.floor();
          final goingUp = seg.floor().isEven;
          final amp = size.height * 0.24;
          y = goingUp
              ? (midY + amp) - (2 * amp * frac)
              : (midY - amp) + (2 * amp * frac);
          break;
        case TracePathShape.loopCurve:
          y = midY - math.sin(t * math.pi * 3) * (size.height * 0.25);
          break;
      }
      pts.add(Offset(x, y));
    }
    return pts;
  }

  void _handlePoint(Offset localPos, Size size) {
    if (_firedComplete || widget.completed) return;
    final checkpoints = _computeCheckpoints(size);
    setState(() {
      _drawnPoints.add(localPos);
      for (var i = 0; i < checkpoints.length; i++) {
        if ((checkpoints[i] - localPos).distance <= 38) {
          _hitCheckpoints.add(i);
        }
      }
    });
    final reachedEnd = _hitCheckpoints.contains(checkpoints.length - 1) ||
        (checkpoints.last - localPos).distance <= 42;
    if (reachedEnd &&
        _hitCheckpoints.length >= (checkpoints.length * 0.80).ceil()) {
      _firedComplete = true;
      widget.onCompleted();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 290,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: widget.completed
              ? const Color(0xFF10B981)
              : widget.accentColor.withOpacity(0.28),
          width: 2.5,
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);
          final checkpoints = _computeCheckpoints(size);
          return Stack(
            children: [
              GestureDetector(
                onPanStart: (d) => _handlePoint(d.localPosition, size),
                onPanUpdate: (d) => _handlePoint(d.localPosition, size),
                child: CustomPaint(
                  size: size,
                  painter: _TracePathPainter(
                    checkpoints: checkpoints,
                    drawnPoints: _drawnPoints,
                    accentColor: widget.completed
                        ? const Color(0xFF10B981)
                        : widget.accentColor,
                  ),
                ),
              ),
              Positioned(
                left: checkpoints.first.dx - 24,
                top: checkpoints.first.dy - 24,
                child: IgnorePointer(
                  child: Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCFCE7),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF10B981),
                        width: 2.5,
                      ),
                    ),
                    child: Text(
                      widget.startEmoji,
                      style: const TextStyle(fontSize: 26),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: checkpoints.last.dx - 24,
                top: checkpoints.last.dy - 24,
                child: IgnorePointer(
                  child: Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFF59E0B),
                        width: 2.5,
                      ),
                    ),
                    child: Text(
                      widget.endEmoji,
                      style: const TextStyle(fontSize: 26),
                    ),
                  ),
                ),
              ),
              if (!widget.completed && _drawnPoints.isNotEmpty)
                Positioned(
                  right: 10,
                  top: 10,
                  child: TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _drawnPoints.clear();
                        _hitCheckpoints.clear();
                      });
                    },
                    icon: const Icon(Icons.refresh_rounded, size: 16),
                    label: const Text('Clear'),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _TracePathPainter extends CustomPainter {
  final List<Offset> checkpoints;
  final List<Offset> drawnPoints;
  final Color accentColor;

  _TracePathPainter({
    required this.checkpoints,
    required this.drawnPoints,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (checkpoints.length < 2) return;

    // Soft wide guide road
    final roadPaint = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 30
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final path = Path()..moveTo(checkpoints.first.dx, checkpoints.first.dy);
    for (var i = 1; i < checkpoints.length; i++) {
      path.lineTo(checkpoints[i].dx, checkpoints[i].dy);
    }
    canvas.drawPath(path, roadPaint);

    // Dashed inner center line
    final dashPaint = Paint()
      ..color = const Color(0xFF94A3B8)
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    for (var i = 0; i < checkpoints.length - 1; i++) {
      final a = checkpoints[i];
      final b = checkpoints[i + 1];
      final mid = Offset.lerp(a, b, 0.55)!;
      canvas.drawLine(a, mid, dashPaint);
    }

    // User's drawn glowing finger trail
    if (drawnPoints.length >= 2) {
      final userPaint = Paint()
        ..color = accentColor
        ..strokeWidth = 14
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;
      final userPath = Path()
        ..moveTo(drawnPoints.first.dx, drawnPoints.first.dy);
      for (var i = 1; i < drawnPoints.length; i++) {
        if ((drawnPoints[i] - drawnPoints[i - 1]).distance < 80) {
          userPath.lineTo(drawnPoints[i].dx, drawnPoints[i].dy);
        } else {
          userPath.moveTo(drawnPoints[i].dx, drawnPoints[i].dy);
        }
      }
      canvas.drawPath(userPath, userPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TracePathPainter oldDelegate) => true;
}
