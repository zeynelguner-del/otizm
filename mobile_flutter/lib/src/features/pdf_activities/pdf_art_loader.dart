import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/widgets.dart' as pw;

import 'pdf_svg_art.dart';

/// Loads crisp pre-rendered kawaii storybook PNG illustrations from
/// `assets/pdf_art/{color,outline,dashed,shadow}/<key>.png` and falls back to
/// `PdfSvgArt` for non-sheet icons (AAC need cards, emotion faces, star, heart).
class PdfArtLoader {
  static const Set<String> _pngKeys = {
    // 8 Animals
    'cat', 'dog', 'butterfly', 'fish', 'bird', 'turtle', 'bee', 'elephant',
    // 8 Fruits
    'apple', 'banana', 'strawberry', 'pear', 'grapes', 'cherry', 'watermelon', 'orange',
    // 8 Vegetables
    'carrot', 'tomato', 'corn', 'broccoli', 'pepper', 'eggplant', 'pumpkin', 'pea',
    // 6 Flowers
    'daisy', 'tulip', 'sunflower', 'rose', 'clover', 'potflower',
  };

  static const Set<String> _specialKeys = {
    '2nisan', '23nisan', '29ekim', '10kasim', '3aralik',
  };

  static final Map<String, pw.MemoryImage> _cache = {};

  /// Preloads any PNG assets referenced by the current PDF batch.
  static Future<void> preloadKeys(Iterable<String> keys) async {
    for (final rawKey in keys) {
      if (_specialKeys.contains(rawKey)) {
        final cacheId = 'special/$rawKey';
        if (!_cache.containsKey(cacheId)) {
          try {
            final data = await rootBundle.load('assets/pdf_art/special/$rawKey.png');
            _cache[cacheId] = pw.MemoryImage(data.buffer.asUint8List());
          } catch (_) {}
        }
        continue;
      }
      if (!_pngKeys.contains(rawKey)) continue;
      for (final mode in const ['color', 'outline', 'dashed', 'shadow']) {
        final cacheId = '$mode/$rawKey';
        if (_cache.containsKey(cacheId)) continue;
        try {
          final data = await rootBundle.load('assets/pdf_art/$mode/$rawKey.png');
          _cache[cacheId] = pw.MemoryImage(data.buffer.asUint8List());
        } catch (_) {}
      }
    }
  }

  static pw.Widget? buildSpecial(
    String key, {
    double width = 420,
    double height = 430,
  }) {
    final img = _cache['special/$key'];
    if (img == null) return null;
    return pw.Image(
      img,
      width: width,
      height: height,
      fit: pw.BoxFit.contain,
    );
  }

  static pw.Widget build(
    String key, {
    double width = 320,
    double height = 320,
    bool dashed = false,
    bool colored = false,
    bool shadow = false,
  }) {
    // Always use crisp single-line vector SVG dashes for dashed tracing mode
    // (identical smooth dash quality to the 0-9 numbers and A-Z letters!)
    if (dashed) {
      return PdfSvgArt.build(
        key,
        width: width,
        height: height,
        dashed: true,
        colored: false,
        shadow: false,
      );
    }
    final mode = shadow ? 'shadow' : (colored ? 'color' : 'outline');
    final img = _cache['$mode/$key'];
    if (img != null) {
      return pw.Image(
        img,
        width: width,
        height: height,
        fit: pw.BoxFit.contain,
      );
    }
    return PdfSvgArt.build(
      key,
      width: width,
      height: height,
      dashed: false,
      colored: colored,
      shadow: shadow,
    );
  }
}
