import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:go_router/go_router.dart';
import 'package:autintellect_core/l10n/app_localizations.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';

import '../../core/ads/ad_helper.dart';
import '../../core/storage/local_store.dart';
import '../../core/utils/photo_data_url.dart';
import '../../state/api_client_provider.dart';
import '../../state/session_controller.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  BannerAd? _bannerAd;
  bool _isAdLoaded = false;
  InterstitialAd? _interstitialAd;
  int _clickCount = 0;
  int _selectedCategoryIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        final status = await AppTrackingTransparency.trackingAuthorizationStatus;
        if (status == TrackingStatus.notDetermined) {
          await Future.delayed(const Duration(milliseconds: 1000));
          await AppTrackingTransparency.requestTrackingAuthorization();
        }
      } catch (e) {
        debugPrint('AppTrackingTransparency error: $e');
      }
    });
    _loadBannerAd();
    _loadInterstitialAd();
  }

  void _loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: AdHelper.bannerAdUnitId,
      request: const AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          setState(() {
            _isAdLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, err) {
          debugPrint('Failed to load a banner ad: ${err.message}');
          ad.dispose();
        },
      ),
    )..load();
  }

  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: AdHelper.interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (err) {
          debugPrint('Failed to load an interstitial ad: ${err.message}');
          _interstitialAd = null;
        },
      ),
    );
  }

  void _showInterstitialAd(VoidCallback onAdDismissed) {
    _clickCount++;
    if (_clickCount % 3 == 0 && _interstitialAd != null) {
      _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _loadInterstitialAd();
          onAdDismissed();
        },
        onAdFailedToShowFullScreenContent: (ad, err) {
          ad.dispose();
          _loadInterstitialAd();
          onAdDismissed();
        },
      );
      _interstitialAd!.show();
      _interstitialAd = null;
    } else {
      onAdDismissed();
    }
  }

  void _navigateToModule(String keyName) {
    _showInterstitialAd(() {
      if (mounted) {
        context.push('/module/$keyName');
      }
    });
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    _interstitialAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionControllerProvider);
    final loc = AppLocalizations.of(context)!;

    final showComm = _selectedCategoryIndex == 0 || _selectedCategoryIndex == 1;
    final showTherapy = _selectedCategoryIndex == 0 || _selectedCategoryIndex == 2;
    final showClinical = _selectedCategoryIndex == 0 || _selectedCategoryIndex == 3;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF),
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: const Color(0xFFE0F2FE),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFBAE6FD), width: 1.5),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(9),
                child: Image.asset(
                  'assets/autintellect-logo.png',
                  height: 32,
                  width: 32,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                    ),
                    children: [
                      TextSpan(
                        text: 'Aut',
                        style: TextStyle(color: Color(0xFF1E3A8A)),
                      ),
                      TextSpan(
                        text: 'intellect',
                        style: TextStyle(color: Color(0xFF0284C7)),
                      ),
                    ],
                  ),
                ),
                const Text(
                  'AAC & IEP Clinical Companion',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0369A1),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => context.push('/family'),
            icon: const Icon(Icons.tune_outlined, color: Color(0xFF0F172A)),
            tooltip: loc.profileSettings,
          ),
          IconButton(
            onPressed: () async {
              await ref.read(sessionControllerProvider.notifier).logout();
            },
            icon: const Icon(Icons.power_settings_new_rounded, color: Color(0xFFE11D48)),
            tooltip: loc.logout,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: session.when(
        data: (s) {
          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ref.watch(userMetaProvider).when(
                            data: (meta) {
                              final displayName = (meta?.userFullName != null && meta!.userFullName.isNotEmpty)
                                  ? meta.userFullName.split(' ').first
                                  : loc.homeGreetingParent;
                              return Text(
                                loc.helloUser(displayName),
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFF0F172A),
                                  letterSpacing: -0.5,
                                ),
                              );
                            },
                            loading: () => Text(
                              loc.greeting(loc.homeGreetingParent),
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF0F172A),
                                letterSpacing: -0.5,
                              ),
                            ),
                            error: (_, __) => Text(
                              loc.greeting(loc.homeGreetingParent),
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF0F172A),
                                letterSpacing: -0.5,
                              ),
                            ),
                          ),
                      const SizedBox(height: 4),
                      Text(
                        loc.welcomeSubtitle,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF475569),
                        ),
                      ),
                      const SizedBox(height: 14),
                      _ProfileSummary(email: s.email ?? '-'),
                      const SizedBox(height: 16),
                      const _AacSentenceBuilderCard(),
                      const SizedBox(height: 16),
                      const _DailyIepGoalTrackerCard(),
                      const SizedBox(height: 16),
                      _CategoryFilterBar(
                        selectedIndex: _selectedCategoryIndex,
                        onSelected: (idx) {
                          setState(() {
                            _selectedCategoryIndex = idx;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),

              if (showComm) ...[
                SliverToBoxAdapter(
                  child: _SectionHeader(
                    title: loc.catZeka,
                    subtitle: loc.catZekaSub,
                    icon: Icons.psychology_rounded,
                    iconColor: const Color(0xFF0284C7),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 140,
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      children: [
                        _ModuleCarouselTile(
                          title: loc.modObjects,
                          keyName: 'objects',
                          icon: Icons.category_rounded,
                          gradientColors: const [Color(0xFF0284C7), Color(0xFF38BDF8)],
                          onTap: () => _navigateToModule('objects'),
                        ),
                        _ModuleCarouselTile(
                          title: loc.modImitation,
                          keyName: 'imitation',
                          icon: Icons.accessibility_new_rounded,
                          gradientColors: const [Color(0xFF0D9488), Color(0xFF2DD4BF)],
                          onTap: () => _navigateToModule('imitation'),
                        ),
                        _ModuleCarouselTile(
                          title: loc.modSentence,
                          keyName: 'sentence_sounds',
                          icon: Icons.record_voice_over_rounded,
                          gradientColors: const [Color(0xFF2563EB), Color(0xFF60A5FA)],
                          onTap: () => _navigateToModule('sentence_sounds'),
                        ),
                        _ModuleCarouselTile(
                          title: loc.modEduReminder,
                          keyName: 'education_reminder',
                          icon: Icons.alarm_rounded,
                          gradientColors: const [Color(0xFF059669), Color(0xFF34D399)],
                          onTap: () => _navigateToModule('education_reminder'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 18)),
              ],

              if (showTherapy) ...[
                SliverToBoxAdapter(
                  child: _SectionHeader(
                    title: loc.catTherapy,
                    subtitle: loc.catTherapySub,
                    icon: Icons.extension_rounded,
                    iconColor: const Color(0xFF0D9488),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 140,
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      children: [
                        _ModuleCarouselTile(
                          title: 'Attention Workshop',
                          keyName: 'attention_workshop',
                          icon: Icons.psychology_rounded,
                          gradientColors: const [Color(0xFF6D28D9), Color(0xFFA78BFA)],
                          onTap: () => _navigateToModule('attention_workshop'),
                        ),
                        _ModuleCarouselTile(
                          title: 'PDF Worksheets',
                          keyName: 'pdf_activities',
                          icon: Icons.picture_as_pdf_rounded,
                          gradientColors: const [Color(0xFF4F46E5), Color(0xFF818CF8)],
                          onTap: () => _navigateToModule('pdf_activities'),
                        ),
                        _ModuleCarouselTile(
                          title: loc.modEduGames,
                          keyName: 'games',
                          icon: Icons.sports_esports_rounded,
                          gradientColors: const [Color(0xFF0369A1), Color(0xFF0EA5E9)],
                          onTap: () => _navigateToModule('games'),
                        ),
                        _ModuleCarouselTile(
                          title: loc.modSensory,
                          keyName: 'sensory',
                          icon: Icons.waves_rounded,
                          gradientColors: const [Color(0xFF0891B2), Color(0xFF22D3EE)],
                          onTap: () => _navigateToModule('sensory'),
                        ),
                        _ModuleCarouselTile(
                          title: loc.modMusic,
                          keyName: 'music',
                          icon: Icons.music_note_rounded,
                          gradientColors: const [Color(0xFF1D4ED8), Color(0xFF60A5FA)],
                          onTap: () => _navigateToModule('music'),
                        ),
                        _ModuleCarouselTile(
                          title: loc.modStories,
                          keyName: 'stories',
                          icon: Icons.auto_stories_rounded,
                          gradientColors: const [Color(0xFF0F766E), Color(0xFF14B8A6)],
                          onTap: () => _navigateToModule('stories'),
                        ),
                        _ModuleCarouselTile(
                          title: loc.modEmotions,
                          keyName: 'emotions',
                          icon: Icons.favorite_rounded,
                          gradientColors: const [Color(0xFFE11D48), Color(0xFFFB7185)],
                          onTap: () => _navigateToModule('emotions'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 18)),
              ],

              if (showClinical) ...[
                SliverToBoxAdapter(
                  child: _SectionHeader(
                    title: loc.catGuidance,
                    subtitle: loc.catGuidanceSub,
                    icon: Icons.menu_book_rounded,
                    iconColor: const Color(0xFF1E3A8A),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Card(
                      margin: EdgeInsets.zero,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: InkWell(
                        onTap: () => _navigateToModule('guides'),
                        borderRadius: BorderRadius.circular(24),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xFF1E3A8A),
                                Color(0xFF0284C7),
                                Color(0xFF0D9488),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF0284C7).withOpacity(0.24),
                                blurRadius: 12,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(18),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: const Icon(
                                  Icons.library_books_rounded,
                                  color: Colors.white,
                                  size: 30,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.22),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Text(
                                        '8 CLINICAL & IEP HANDBOOKS',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 0.6,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    const Text(
                                      'Autism & IEP Clinical Library',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                        color: Colors.white,
                                        fontSize: 16.5,
                                        height: 1.15,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      'Evidence-based articles: DSM-5, ABA, TEACCH, PECS, sensory diet & family roadmap',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white.withOpacity(0.92),
                                        fontSize: 11.5,
                                        height: 1.25,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                width: 36,
                                height: 36,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.arrow_forward_rounded,
                                  color: Color(0xFF0284C7),
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.45,
                    ),
                    delegate: SliverChildListDelegate(
                      [
                        _ModuleGridTile(
                          title: loc.modAcc,
                          keyName: 'acc',
                          icon: Icons.chat_bubble_rounded,
                          gradientColors: const [Color(0xFF0284C7), Color(0xFF38BDF8)],
                          onTap: () => _navigateToModule('acc'),
                        ),
                        _ModuleGridTile(
                          title: loc.modCalendar,
                          keyName: 'calendar',
                          icon: Icons.calendar_month_rounded,
                          gradientColors: const [Color(0xFF0D9488), Color(0xFF2DD4BF)],
                          onTap: () => _navigateToModule('calendar'),
                        ),
                        _ModuleGridTile(
                          title: loc.modInfo,
                          keyName: 'info',
                          icon: Icons.info_rounded,
                          gradientColors: const [Color(0xFF1D4ED8), Color(0xFF60A5FA)],
                          onTap: () => _navigateToModule('info'),
                        ),
                        _ModuleGridTile(
                          title: loc.modOsb,
                          keyName: 'osb',
                          icon: Icons.help_rounded,
                          gradientColors: const [Color(0xFF0891B2), Color(0xFF22D3EE)],
                          onTap: () => _navigateToModule('osb'),
                        ),
                        _ModuleGridTile(
                          title: loc.modEduGuide,
                          keyName: 'education',
                          icon: Icons.menu_book_rounded,
                          gradientColors: const [Color(0xFF0369A1), Color(0xFF0EA5E9)],
                          onTap: () => _navigateToModule('education'),
                        ),
                        _ModuleGridTile(
                          title: loc.modResearch,
                          keyName: 'osb_research',
                          icon: Icons.public_rounded,
                          gradientColors: const [Color(0xFF0F766E), Color(0xFF14B8A6)],
                          onTap: () => _navigateToModule('osb_research'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],

              const SliverToBoxAdapter(child: SizedBox(height: 32)),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text(loc.homeErrorPrefix(e.toString()))),
      ),
      bottomNavigationBar: _isAdLoaded
          ? SafeArea(
              child: SizedBox(
                width: _bannerAd!.size.width.toDouble(),
                height: _bannerAd!.size.height.toDouble(),
                child: Center(
                  child: AdWidget(ad: _bannerAd!),
                ),
              ),
            )
          : null,
    );
  }
}

class _CategoryFilterBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const _CategoryFilterBar({
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    const categories = [
      ('All Tools', Icons.grid_view_rounded),
      ('AAC & Speech', Icons.record_voice_over_rounded),
      ('Sensory & Play', Icons.waves_rounded),
      ('IEP & Clinical', Icons.library_books_rounded),
    ];

    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isSelected = selectedIndex == index;
          final item = categories[index];
          return InkWell(
            onTap: () => onSelected(index),
            borderRadius: BorderRadius.circular(20),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF0284C7) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? const Color(0xFF0284C7) : const Color(0xFFBAE6FD),
                  width: 1.5,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: const Color(0xFF0284C7).withOpacity(0.25),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                children: [
                  Icon(
                    item.$2,
                    size: 16,
                    color: isSelected ? Colors.white : const Color(0xFF0369A1),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    item.$1,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: isSelected ? Colors.white : const Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AacSentenceBuilderCard extends StatefulWidget {
  const _AacSentenceBuilderCard();

  @override
  State<_AacSentenceBuilderCard> createState() => _AacSentenceBuilderCardState();
}

class _AacSentenceBuilderCardState extends State<_AacSentenceBuilderCard> {
  final FlutterTts _tts = FlutterTts();
  final List<String> _selectedWords = ['I want', 'Water'];

  static const List<(String, String)> _wordBank = [
    ('🗣️', 'I want'),
    ('💭', 'I feel'),
    ('🙋', 'I need'),
    ('💧', 'Water'),
    ('🍎', 'Food'),
    ('🧸', 'Play'),
    ('🚻', 'Bathroom'),
    ('🎧', 'Quiet Break'),
    ('🤝', 'Help Please'),
    ('😊', 'Happy'),
    ('😴', 'Tired'),
    ('🤗', 'Hug'),
  ];

  Future<void> _speakSentence() async {
    if (_selectedWords.isEmpty) return;
    final sentence = _selectedWords.join(' ');
    try {
      await _tts.setLanguage('en-US');
      await _tts.setSpeechRate(0.45);
      await _tts.speak(sentence);
    } catch (e) {
      debugPrint('TTS error: $e');
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFBAE6FD), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0284C7).withOpacity(0.08),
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
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2FE),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.record_voice_over_rounded, color: Color(0xFF0284C7), size: 20),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Instant AAC Sentence Strip',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    Text(
                      'Tap PECS words below to build & speak a phrase aloud',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              if (_selectedWords.isNotEmpty)
                IconButton(
                  onPressed: () {
                    setState(() {
                      _selectedWords.clear();
                    });
                  },
                  icon: const Icon(Icons.backspace_outlined, size: 18, color: Color(0xFF64748B)),
                  tooltip: 'Clear strip',
                ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 50),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F9FF),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF7DD3FC)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _selectedWords.isEmpty
                      ? const Text(
                          'Tap words below to construct a sentence...',
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      : Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: _selectedWords.asMap().entries.map((entry) {
                            return InkWell(
                              onTap: () {
                                setState(() {
                                  _selectedWords.removeAt(entry.key);
                                });
                              },
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0284C7),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  entry.value,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: _selectedWords.isEmpty ? null : _speakSentence,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0D9488),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  icon: const Icon(Icons.volume_up_rounded, size: 18),
                  label: const Text(
                    'Speak',
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12.5),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _wordBank.length,
              separatorBuilder: (_, __) => const SizedBox(width: 6),
              itemBuilder: (context, idx) {
                final item = _wordBank[idx];
                return ActionChip(
                  backgroundColor: const Color(0xFFF8FAFC),
                  side: const BorderSide(color: Color(0xFFCBD5E1)),
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  label: Text(
                    '${item.$1} ${item.$2}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  onPressed: () {
                    if (_selectedWords.length < 6) {
                      setState(() {
                        _selectedWords.add(item.$2);
                      });
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyIepGoalTrackerCard extends StatefulWidget {
  const _DailyIepGoalTrackerCard();

  @override
  State<_DailyIepGoalTrackerCard> createState() => _DailyIepGoalTrackerCardState();
}

class _DailyIepGoalTrackerCardState extends State<_DailyIepGoalTrackerCard> {
  static const String _storageKey = 'daily_iep_goals.json';
  final Map<String, bool> _goals = {
    'Morning Visual Routine Check-in': true,
    '3 AAC Phrase Building Exercises': false,
    '10-Min Sensory Calming Session': false,
    'Cognitive Object Matching Practice': false,
  };

  @override
  void initState() {
    super.initState();
    _loadGoals();
  }

  Future<void> _loadGoals() async {
    final data = await LocalStore.instance.readJson(_storageKey);
    if (data is Map && mounted) {
      setState(() {
        for (final key in _goals.keys.toList()) {
          if (data[key] is bool) {
            _goals[key] = data[key] as bool;
          }
        }
      });
    }
  }

  Future<void> _toggleGoal(String key) async {
    setState(() {
      _goals[key] = !(_goals[key] ?? false);
    });
    await LocalStore.instance.writeJson(_storageKey, _goals);
  }

  @override
  Widget build(BuildContext context) {
    final completed = _goals.values.where((v) => v).length;
    final total = _goals.length;
    final ratio = total == 0 ? 0.0 : completed / total;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFCCFBF1), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0D9488).withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFCCFBF1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.task_alt_rounded, color: Color(0xFF0F766E), size: 20),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daily IEP & Therapy Milestones',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    Text(
                      'Track structured home therapy completion',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D9488),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$completed/$total Done',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 7,
              backgroundColor: const Color(0xFFF1F5F9),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF0D9488)),
            ),
          ),
          const SizedBox(height: 8),
          ..._goals.entries.map((entry) {
            return InkWell(
              onTap: () => _toggleGoal(entry.key),
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Icon(
                      entry.value ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                      size: 20,
                      color: entry.value ? const Color(0xFF0D9488) : const Color(0xFF94A3B8),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        entry.key,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: entry.value ? const Color(0xFF64748B) : const Color(0xFF1E293B),
                          decoration: entry.value ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;

  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF0F172A),
                    letterSpacing: -0.3,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF475569),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileSummary extends ConsumerWidget {
  final String email;
  const _ProfileSummary({required this.email});

  DateTime? _parseFlexibleDate(String dateStr) {
    dateStr = dateStr.trim();
    if (dateStr.isEmpty) return null;

    final isoParse = DateTime.tryParse(dateStr);
    if (isoParse != null) return isoParse;

    final separators = ['.', '/', '-'];
    for (final sep in separators) {
      if (dateStr.contains(sep)) {
        final parts = dateStr.split(sep);
        if (parts.length == 3) {
          if (parts[0].length <= 2 && parts[2].length == 4) {
            final day = int.tryParse(parts[0]);
            final month = int.tryParse(parts[1]);
            final year = int.tryParse(parts[2]);
            if (day != null && month != null && year != null) {
              return DateTime(year, month, day);
            }
          } else if (parts[0].length == 4 && parts[2].length <= 2) {
            final year = int.tryParse(parts[0]);
            final month = int.tryParse(parts[1]);
            final day = int.tryParse(parts[2]);
            if (day != null && month != null && year != null) {
              return DateTime(year, month, day);
            }
          }
        }
      }
    }
    return null;
  }

  String _calculateAge(String birthDateStr, BuildContext context) {
    if (birthDateStr.isEmpty) return AppLocalizations.of(context)!.homeAgeLabel;
    try {
      final birthDate = _parseFlexibleDate(birthDateStr);
      if (birthDate == null) {
        return AppLocalizations.of(context)!.homeAgeLabel;
      }
      final now = DateTime.now();
      if (birthDate.isAfter(now)) {
        return AppLocalizations.of(context)!.homeAgeNewborn;
      }

      int years = now.year - birthDate.year;
      int months = now.month - birthDate.month;
      int days = now.day - birthDate.day;

      if (days < 0) {
        final prevMonth = DateTime(now.year, now.month, 0);
        days += prevMonth.day;
        months -= 1;
      }

      if (months < 0) {
        months += 12;
        years -= 1;
      }

      final List<String> parts = [];
      final loc = AppLocalizations.of(context)!;
      if (years > 0) {
        parts.add(loc.homeAgeYears(years));
      }
      if (months > 0) {
        parts.add(loc.homeAgeMonths(months));
      }
      if (days > 0 || parts.isEmpty) {
        parts.add(loc.homeAgeDays(days));
      }

      return parts.join(' ');
    } catch (e) {
      return AppLocalizations.of(context)!.homeAgeLabel;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0F172A),
            Color(0xFF0369A1),
            Color(0xFF0D9488),
          ],
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0369A1).withOpacity(0.22),
            blurRadius: 15,
            spreadRadius: 1,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ref.watch(profileProvider).when(
            data: (env) {
              if (env == null) {
                return const Padding(
                  padding: EdgeInsets.all(20),
                  child: Center(
                    child: Text(
                      'No Profile Information Found',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              }
              final active = env.profiles.where((p) => p.id == env.activeProfileId).cast().toList();
              final profile = active.isNotEmpty ? active.first : (env.profiles.isNotEmpty ? env.profiles.first : null);
              if (profile == null) {
                return Padding(
                  padding: const EdgeInsets.all(20),
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context)!.homeNoActiveProfile,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              }
              final bytes = decodeDataUrlImage(profile.photoDataUrl);
              return Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: Colors.white24, width: 2.5),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: bytes != null
                                ? Image.memory(bytes, width: 58, height: 58, fit: BoxFit.cover)
                                : Container(
                                    width: 58,
                                    height: 58,
                                    color: Colors.white10,
                                    alignment: Alignment.center,
                                    child: const Icon(Icons.child_care_rounded, color: Colors.white70, size: 30),
                                  ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                profile.name.isEmpty ? AppLocalizations.of(context)!.homeUnnamed : profile.name,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                _calculateAge(profile.birthDate, context),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white70,
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.14),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.verified_rounded, color: Color(0xFF38BDF8), size: 15),
                              const SizedBox(width: 4),
                              Text(
                                AppLocalizations.of(context)!.activeProfile,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
            loading: () => const Padding(
              padding: EdgeInsets.all(20),
              child: Center(child: CircularProgressIndicator(color: Colors.white)),
            ),
            error: (err, _) => Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Text(
                  'Failed to load profile: $err',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
    );
  }
}

class _ModuleCarouselTile extends StatelessWidget {
  final String title;
  final String keyName;
  final IconData icon;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const _ModuleCarouselTile({
    required this.title,
    required this.keyName,
    required this.icon,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 156,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: gradientColors,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: gradientColors.first.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: Colors.white, size: 24),
                ),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    fontSize: 14,
                    height: 1.15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ModuleGridTile extends StatelessWidget {
  final String title;
  final String keyName;
  final IconData icon;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const _ModuleGridTile({
    required this.title,
    required this.keyName,
    required this.icon,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: gradientColors.first.withOpacity(0.15),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.white, size: 22),
              ),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  fontSize: 13.5,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
