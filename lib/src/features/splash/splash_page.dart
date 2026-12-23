import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/config.dart';
import '../../state/api_client_provider.dart';
import '../../state/session_controller.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<double> _bannerOpacity;
  late final Animation<Offset> _bannerSlide;

  late final Animation<double> _iconScale;
  late final Animation<double> _iconOpacity;

  late final Animation<double> _textOpacity;
  late final Animation<Offset> _textSlide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _bannerOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.45, curve: Curves.easeIn),
    );
    _bannerSlide = Tween<Offset>(
      begin: const Offset(0.0, -0.18),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOutCubic),
    ));

    _iconScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.25, 0.75, curve: Curves.easeOutBack),
    );
    _iconOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.25, 0.65, curve: Curves.easeIn),
    );

    _textOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.5, 0.9, curve: Curves.easeIn),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0.0, 0.22),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.5, 0.9, curve: Curves.easeOutCubic),
    ));

    _controller.forward().then((_) => _navigateToNextScreen());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _navigateToNextScreen() async {
    if (!mounted) return;

    try {
      final api = await ref.read(apiClientProvider.future);
      final versionData = await api.getAppVersion();

      final minAndroid = (versionData['autintellectMinAndroidVersion'] ??
              versionData['minAndroidVersion']) as String? ??
          '1.0.0';
      final minIos = (versionData['autintellectMinIosVersion'] ??
              versionData['minIosVersion']) as String? ??
          '1.0.0';
      final rawAndroidUrl = (versionData['autintellectAndroidUrl'] ??
              versionData['androidUrl']) as String? ??
          '';
      final rawIosUrl = (versionData['autintellectIosUrl'] ??
              versionData['iosUrl']) as String? ??
          '';
      final androidUrl = (rawAndroidUrl.isEmpty || rawAndroidUrl.contains('otizmdestekapp'))
          ? 'https://play.google.com/store/apps/details?id=com.autintellect.app'
          : rawAndroidUrl;
      final iosUrl = rawIosUrl;

      final isAndroid = Platform.isAndroid;
      final minVersion = isAndroid ? minAndroid : minIos;
      final storeUrl = isAndroid ? androidUrl : iosUrl;

      if (_isVersionOlder(appVersion, minVersion)) {
        if (!mounted) return;
        _showUpdateDialog(storeUrl);
        return;
      }
    } catch (e) {
      debugPrint('Version check failed: $e');
    }

    if (!mounted) return;
    final session = await ref.read(sessionControllerProvider.future);
    if (!mounted) return;
    if (session.email != null) {
      context.go('/home');
    } else {
      context.go('/auth');
    }
  }

  bool _isVersionOlder(String current, String minimum) {
    try {
      final currentClean = current.split('+').first.trim();
      final minClean = minimum.split('+').first.trim();
      final List<int> currentParts = currentClean.split('.').map(int.parse).toList();
      final List<int> minParts = minClean.split('.').map(int.parse).toList();

      final maxLen = currentParts.length > minParts.length ? currentParts.length : minParts.length;
      for (int i = 0; i < maxLen; i++) {
        final int currentPart = i < currentParts.length ? currentParts[i] : 0;
        final int minPart = i < minParts.length ? minParts[i] : 0;
        if (currentPart < minPart) return true;
        if (currentPart > minPart) return false;
      }
    } catch (_) {}
    return false;
  }

  void _showUpdateDialog(String storeUrl) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PopScope(
          canPop: false,
          child: AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: const Row(
              children: [
                Icon(Icons.system_update_alt, color: Color(0xFF0284C7)),
                SizedBox(width: 10),
                Text('Update Required', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            content: const Text(
              'A new version has been released so you can continue using the application. Please update before continuing.',
              style: TextStyle(height: 1.4),
            ),
            actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            actions: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0284C7),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  minimumSize: const Size(double.infinity, 48),
                ),
                onPressed: () async {
                  final uri = Uri.parse(storeUrl);
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  }
                },
                child: const Text('Update', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              FadeTransition(
                opacity: _bannerOpacity,
                child: SlideTransition(
                  position: _bannerSlide,
                  child: Container(
                    width: double.infinity,
                    height: 185,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0284C7).withOpacity(0.14),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.asset(
                        'assets/splash_banner.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              FadeTransition(
                opacity: _iconOpacity,
                child: ScaleTransition(
                  scale: _iconScale,
                  child: Container(
                    width: 152,
                    height: 152,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(36),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0284C7).withOpacity(0.22),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(36),
                      child: Image.asset(
                        'assets/splash_logo.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              FadeTransition(
                opacity: _textOpacity,
                child: SlideTransition(
                  position: _textSlide,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.8,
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
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE0F2FE),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'AAC SPEECH • IEP GOALS • SENSORY HUB',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.8,
                              color: Color(0xFF0369A1),
                            ),
                          ),
                        ),
                      ],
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
}
