import 'dart:io';

class AdHelper {
  /// Returns the AdMob Banner Ad Unit ID.
  /// 
  /// Currently configured with Google's official Test Ad Unit IDs.
  /// Swap these with your real AdMob Banner Ad Unit IDs when ready for production.
  static String get bannerAdUnitId {
    if (Platform.isAndroid) {
      // Autintellect Android Production Banner Ad Unit ID
      return 'ca-app-pub-6555296619233151/2235307638';
    } else if (Platform.isIOS) {
      // Autintellect iOS Production Banner Ad Unit ID
      return 'ca-app-pub-6555296619233151/8711826894';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  /// Returns the AdMob Interstitial Ad Unit ID.
  /// 
  /// Currently configured with Google's official Test Ad Unit IDs.
  /// Swap these with your real AdMob Interstitial Ad Unit IDs when ready for production.
  static String get interstitialAdUnitId {
    if (Platform.isAndroid) {
      // Autintellect Android Production Interstitial Ad Unit ID
      return 'ca-app-pub-6555296619233151/4258835749';
    } else if (Platform.isIOS) {
      // Autintellect iOS Production Interstitial Ad Unit ID
      return 'ca-app-pub-6555296619233151/9331928940';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }
}
