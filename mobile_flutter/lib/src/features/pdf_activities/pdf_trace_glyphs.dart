import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Renders true vector dashed-line (`stroke-dasharray`) Turkish letters (A–Z)
/// and numbers (0–9) with a green starting dot so children can trace over real
/// dashed strokes on A4 printed worksheets!
class PdfTraceGlyphs {
  static pw.Widget buildDashedGlyph(
    String glyph, {
    double width = 180,
    double height = 220,
    double strokeWidth = 3.2,
    bool showStartDot = true,
  }) {
    final def = _glyphDefs[glyph] ?? _glyphDefs['A']!;
    final dotSvg = showStartDot
        ? '<circle cx="${def.startX}" cy="${def.startY}" r="6.5" fill="#10B981" stroke="#FFFFFF" stroke-width="2"/>'
        : '';
    final svg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 180 220">
  <path d="${def.path}" fill="none" stroke="#64748B" stroke-width="$strokeWidth" stroke-linecap="round" stroke-linejoin="round" stroke-dasharray="8,8"/>
  $dotSvg
</svg>''';
    return pw.SvgImage(
      svg: svg,
      width: width,
      height: height,
      fit: pw.BoxFit.contain,
    );
  }

  /// Renders a row of 4 smaller truly-dashed practice glyphs for tracing lines.
  static pw.Widget buildPracticeRow(String glyph) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: pw.BoxDecoration(
        borderRadius: pw.BorderRadius.circular(10),
        border: pw.Border.all(color: const PdfColor(0.82, 0.85, 0.92)),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
        children: List.generate(
          5,
          (_) => buildDashedGlyph(
            glyph,
            width: 56,
            height: 68,
            strokeWidth: 3.4,
            showStartDot: false,
          ),
        ),
      ),
    );
  }

  static const Map<String, _GlyphDef> _glyphDefs = {
    // ==================== DIGITS 0-9 ====================
    '0': _GlyphDef('M 90 30 C 42 30, 36 190, 90 190 C 144 190, 138 30, 90 30 Z', 90, 30),
    '1': _GlyphDef('M 58 64 L 94 30 L 94 190 M 60 190 L 128 190', 58, 64),
    '2': _GlyphDef('M 48 68 C 48 26, 136 26, 134 72 C 132 108, 72 146, 46 190 L 138 190', 48, 68),
    '3': _GlyphDef('M 48 56 C 58 26, 134 28, 132 68 C 130 98, 96 106, 78 108 C 108 110, 138 126, 136 156 C 134 194, 58 196, 46 164', 48, 56),
    '4': _GlyphDef('M 116 190 L 116 32 L 42 140 L 142 140', 116, 32),
    '5': _GlyphDef('M 134 32 L 56 32 L 50 102 C 74 86, 138 92, 136 144 C 134 192, 62 198, 46 168', 134, 32),
    '6': _GlyphDef('M 128 42 C 92 22, 46 58, 46 132 C 46 196, 138 196, 136 140 C 134 94, 52 94, 48 138', 128, 42),
    '7': _GlyphDef('M 44 34 L 138 34 L 74 190', 44, 34),
    '8': _GlyphDef('M 90 106 C 48 102, 48 32, 90 32 C 132 32, 132 102, 90 106 C 42 110, 42 190, 90 190 C 138 190, 138 110, 90 106 Z', 90, 32),
    '9': _GlyphDef('M 132 82 C 132 28, 46 28, 46 82 C 46 128, 128 128, 132 82 L 132 132 C 132 182, 86 198, 54 176', 132, 82),

    // ==================== TURKISH ALPHABET A-Z ====================
    'A': _GlyphDef('M 38 190 L 90 32 L 142 190 M 56 138 L 124 138', 90, 32),
    'B': _GlyphDef('M 48 32 L 48 190 M 48 32 L 106 32 C 142 32, 142 106, 102 108 L 48 108 M 48 108 L 112 108 C 148 108, 148 190, 108 190 L 48 190', 48, 32),
    'C': _GlyphDef('M 138 62 C 118 24, 44 28, 44 110 C 44 192, 118 198, 138 158', 138, 62),
    'Ç': _GlyphDef('M 138 58 C 118 22, 44 26, 44 104 C 44 180, 118 184, 138 148 M 92 178 C 104 192, 96 206, 82 204', 138, 58),
    'D': _GlyphDef('M 48 32 L 48 190 M 48 32 L 94 32 C 152 32, 152 190, 94 190 L 48 190', 48, 32),
    'E': _GlyphDef('M 136 32 L 50 32 L 50 190 L 136 190 M 50 108 L 122 108', 50, 32),
    'F': _GlyphDef('M 136 32 L 50 32 L 50 190 M 50 110 L 122 110', 50, 32),
    'G': _GlyphDef('M 138 62 C 118 24, 44 28, 44 110 C 44 192, 124 196, 140 162 L 140 114 L 96 114', 138, 62),
    'Ğ': _GlyphDef('M 138 72 C 118 38, 44 42, 44 116 C 44 192, 124 196, 140 164 L 140 120 L 96 120 M 68 22 Q 90 42 112 22', 138, 72),
    'H': _GlyphDef('M 46 32 L 46 190 M 134 32 L 134 190 M 46 110 L 134 110', 46, 32),
    'I': _GlyphDef('M 90 32 L 90 190 M 64 32 L 116 32 M 64 190 L 116 190', 90, 32),
    'İ': _GlyphDef('M 90 56 L 90 190 M 66 56 L 114 56 M 66 190 L 114 190 M 90 22 L 90 32', 90, 56),
    'J': _GlyphDef('M 120 32 L 120 144 C 120 192, 54 196, 46 154', 120, 32),
    'K': _GlyphDef('M 48 32 L 48 190 M 136 32 L 52 112 L 138 190', 48, 32),
    'L': _GlyphDef('M 52 32 L 52 190 L 136 190', 52, 32),
    'M': _GlyphDef('M 36 190 L 36 32 L 90 128 L 144 32 L 144 190', 36, 190),
    'N': _GlyphDef('M 46 190 L 46 32 L 134 190 L 134 32', 46, 190),
    'O': _GlyphDef('M 90 32 C 36 32, 36 190, 90 190 C 144 190, 144 32, 90 32 Z', 90, 32),
    'Ö': _GlyphDef('M 90 52 C 38 52, 38 190, 90 190 C 142 190, 142 52, 90 52 Z M 68 24 L 68 32 M 112 24 L 112 32', 90, 52),
    'P': _GlyphDef('M 50 190 L 50 32 L 106 32 C 146 32, 146 116, 106 116 L 50 116', 50, 32),
    'R': _GlyphDef('M 50 190 L 50 32 L 106 32 C 144 32, 144 112, 106 112 L 50 112 M 96 112 L 138 190', 50, 32),
    'S': _GlyphDef('M 134 58 C 122 24, 50 24, 48 68 C 46 112, 138 106, 136 154 C 134 196, 56 196, 44 162', 134, 58),
    'Ş': _GlyphDef('M 134 52 C 122 20, 50 20, 48 62 C 46 102, 138 98, 136 144 C 134 182, 56 184, 44 152 M 92 178 C 102 192, 94 206, 80 204', 134, 52),
    'T': _GlyphDef('M 38 32 L 142 32 M 90 32 L 90 190', 38, 32),
    'U': _GlyphDef('M 48 32 L 48 136 C 48 194, 132 194, 132 136 L 132 32', 48, 32),
    'Ü': _GlyphDef('M 48 54 L 48 142 C 48 194, 132 194, 132 142 L 132 54 M 68 24 L 68 34 M 112 24 L 112 34', 48, 54),
    'V': _GlyphDef('M 40 32 L 90 190 L 140 32', 40, 32),
    'Y': _GlyphDef('M 42 32 L 90 112 L 138 32 M 90 112 L 90 190', 42, 32),
    'Z': _GlyphDef('M 44 34 L 136 34 L 44 188 L 138 188', 44, 34),
  };
}

class _GlyphDef {
  final String path;
  final double startX;
  final double startY;
  const _GlyphDef(this.path, this.startX, this.startY);
}
