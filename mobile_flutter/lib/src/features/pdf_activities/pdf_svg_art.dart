import 'package:pdf/widgets.dart' as pw;

/// Clean, cute, hand-drawn-style SVG illustrations for OtiZeka A4 PDFs.
/// Supports 3 rendering modes:
/// - Coloring mode (`colored: false, dashed: false`): white fill + thick crisp black line art
/// - Dashed trace mode (`colored: false, dashed: true`): white fill + dashed line art + green start dot
/// - Full-color mode (`colored: true`): vibrant kid-friendly colors for cards, math, concepts & posters
class PdfSvgArt {
  static pw.Widget build(
    String key, {
    double width = 320,
    double height = 320,
    bool dashed = false,
    bool colored = false,
    bool shadow = false,
  }) {
    final svg = _buildSvgString(
      key,
      dashed: dashed,
      colored: colored,
      shadow: shadow,
    );
    return pw.SvgImage(
      svg: svg,
      width: width,
      height: height,
      fit: pw.BoxFit.contain,
    );
  }

  static String _buildSvgString(
    String key, {
    required bool dashed,
    required bool colored,
    required bool shadow,
  }) {
    final stroke = shadow ? '#1E293B' : (dashed ? '#64748B' : '#111827');
    final sw = dashed ? '3.2' : '5.0';
    final dashAttr = dashed ? 'stroke-dasharray="9,8"' : '';
    final common =
        'stroke="$stroke" stroke-width="$sw" stroke-linecap="round" stroke-linejoin="round" $dashAttr';

    String f(String hex) {
      if (shadow) return '#1E293B';
      if (colored) return hex;
      return '#FFFFFF';
    }

    String detail(String content) => shadow ? '' : content;

    String body;
    switch (key) {
      // ==================== ANIMALS (8) ====================
      case 'cat':
        body = '''
          <!-- Tail -->
          <path d="M 195 210 C 245 205, 260 150, 232 135 C 216 126, 206 144, 218 156" fill="none" $common/>
          <!-- Body -->
          <ellipse cx="145" cy="198" rx="56" ry="52" fill="${f('#FDBA74')}" $common/>
          <!-- Paws -->
          <ellipse cx="118" cy="242" rx="18" ry="12" fill="${f('#FED7AA')}" $common/>
          <ellipse cx="172" cy="242" rx="18" ry="12" fill="${f('#FED7AA')}" $common/>
          <!-- Ears -->
          <path d="M 94 106 L 84 44 L 132 76 Z" fill="${f('#FDBA74')}" $common/>
          <path d="M 196 106 L 206 44 L 158 76 Z" fill="${f('#FDBA74')}" $common/>
          ${detail('<path d="M 98 94 L 94 60 L 122 80 Z" fill="${f('#FDA4AF')}" $common/>')}
          ${detail('<path d="M 192 94 L 196 60 L 168 80 Z" fill="${f('#FDA4AF')}" $common/>')}
          <!-- Head -->
          <ellipse cx="145" cy="116" rx="58" ry="50" fill="${f('#FDBA74')}" $common/>
          ${detail('''
            <circle cx="123" cy="108" r="7" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <circle cx="167" cy="108" r="7" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <path d="M 137 124 L 153 124 L 145 134 Z" fill="${f('#FB7185')}" $common/>
            <path d="M 145 134 Q 137 146 127 140 M 145 134 Q 153 146 163 140" fill="none" $common/>
            <path d="M 102 122 L 62 116 M 102 132 L 62 136 M 188 122 L 228 116 M 188 132 L 228 136" fill="none" $common/>
            <ellipse cx="145" cy="202" rx="28" ry="26" fill="${f('#FFF7ED')}" $common/>
          ''')}
        ''';
        break;

      case 'dog':
        body = '''
          <!-- Floppy Ears -->
          <path d="M 88 92 C 52 96, 46 156, 70 166 C 88 172, 98 140, 96 112 Z" fill="${f('#B45309')}" $common/>
          <path d="M 202 92 C 238 96, 244 156, 220 166 C 202 172, 192 140, 194 112 Z" fill="${f('#B45309')}" $common/>
          <!-- Body -->
          <path d="M 96 170 C 90 228, 108 248, 145 248 C 182 248, 200 228, 194 170 Z" fill="${f('#F59E0B')}" $common/>
          <!-- Collar -->
          <rect x="106" y="158" width="78" height="16" rx="8" fill="${f('#EF4444')}" $common/>
          <!-- Head -->
          <ellipse cx="145" cy="108" rx="58" ry="54" fill="${f('#FBBF24')}" $common/>
          ${detail('''
            <ellipse cx="145" cy="128" rx="28" ry="20" fill="${f('#FEF3C7')}" $common/>
            <circle cx="122" cy="96" r="7" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <circle cx="168" cy="96" r="7" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <ellipse cx="145" cy="120" rx="12" ry="8" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <path d="M 145 128 L 145 138 M 132 138 Q 145 148 158 138" fill="none" $common/>
            <circle cx="145" cy="176" r="8" fill="${f('#FDE047')}" $common/>
          ''')}
        ''';
        break;

      case 'butterfly':
        body = '''
          <!-- Upper Wings -->
          <path d="M 142 132 C 110 50, 32 54, 42 120 C 48 156, 98 158, 140 144 Z" fill="${f('#F472B6')}" $common/>
          <path d="M 148 132 C 180 50, 258 54, 248 120 C 242 156, 192 158, 150 144 Z" fill="${f('#F472B6')}" $common/>
          <!-- Lower Wings -->
          <path d="M 140 152 C 92 156, 56 202, 86 232 C 112 254, 140 216, 142 174 Z" fill="${f('#C084FC')}" $common/>
          <path d="M 150 152 C 198 156, 234 202, 204 232 C 178 254, 150 216, 148 174 Z" fill="${f('#C084FC')}" $common/>
          ${detail('''
            <circle cx="84" cy="112" r="18" fill="${f('#FDE047')}" $common/>
            <circle cx="206" cy="112" r="18" fill="${f('#FDE047')}" $common/>
            <circle cx="104" cy="198" r="13" fill="${f('#38BDF8')}" $common/>
            <circle cx="186" cy="198" r="13" fill="${f('#38BDF8')}" $common/>
          ''')}
          <!-- Body & Head -->
          <ellipse cx="145" cy="162" rx="14" ry="58" fill="${f('#4F46E5')}" $common/>
          <circle cx="145" cy="94" r="18" fill="${f('#4F46E5')}" $common/>
          <!-- Antennae -->
          <path d="M 136 78 Q 116 44 102 52 M 154 78 Q 174 44 188 52" fill="none" $common/>
          <circle cx="102" cy="52" r="5" fill="${f('#4F46E5')}" $common/>
          <circle cx="188" cy="52" r="5" fill="${f('#4F46E5')}" $common/>
        ''';
        break;

      case 'fish':
        body = '''
          <!-- Tail Fin -->
          <path d="M 196 146 L 256 96 C 262 128, 262 164, 256 196 Z" fill="${f('#38BDF8')}" $common/>
          <!-- Top & Bottom Fins -->
          <path d="M 102 98 C 122 58, 168 62, 178 102 Z" fill="${f('#FBBF24')}" $common/>
          <path d="M 118 194 C 134 226, 164 222, 168 192 Z" fill="${f('#FBBF24')}" $common/>
          <!-- Body -->
          <path d="M 38 146 C 64 82, 168 78, 204 146 C 168 214, 64 210, 38 146 Z" fill="${f('#0EA5E9')}" $common/>
          ${detail('''
            <path d="M 96 98 Q 112 146 96 194" fill="none" $common/>
            <path d="M 134 94 Q 150 146 134 198" fill="none" $common/>
            <path d="M 166 106 Q 178 146 166 186" fill="none" $common/>
            <circle cx="74" cy="134" r="9" fill="${f('#FFFFFF')}" $common/>
            <circle cx="72" cy="134" r="4" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <path d="M 46 156 Q 60 166 72 158" fill="none" $common/>
          ''')}
        ''';
        break;

      case 'bird':
        body = '''
          <!-- Legs -->
          <path d="M 132 212 L 132 248 M 120 248 L 144 248 M 164 212 L 164 248 M 152 248 L 176 248" fill="none" $common/>
          <!-- Tail -->
          <path d="M 202 154 L 256 124 L 244 176 Z" fill="${f('#0284C7')}" $common/>
          <!-- Body -->
          <ellipse cx="148" cy="166" rx="64" ry="48" fill="${f('#38BDF8')}" $common/>
          <!-- Head -->
          <circle cx="96" cy="112" r="38" fill="${f('#38BDF8')}" $common/>
          <!-- Beak -->
          <path d="M 58 106 L 30 116 L 60 126 Z" fill="${f('#F97316')}" $common/>
          ${detail('''
            <path d="M 122 154 C 148 134, 194 148, 184 178 C 166 196, 126 186, 122 154 Z" fill="${f('#7DD3FC')}" $common/>
            <circle cx="84" cy="104" r="7" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <path d="M 88 74 Q 96 54 108 74" fill="none" $common/>
          ''')}
        ''';
        break;

      case 'turtle':
        body = '''
          <!-- Legs -->
          <ellipse cx="94" cy="212" rx="22" ry="16" fill="${f('#4ADE80')}" $common/>
          <ellipse cx="176" cy="212" rx="22" ry="16" fill="${f('#4ADE80')}" $common/>
          <!-- Tail -->
          <path d="M 60 186 L 34 196 L 62 200 Z" fill="${f('#4ADE80')}" $common/>
          <!-- Head -->
          <ellipse cx="228" cy="162" rx="30" ry="26" fill="${f('#4ADE80')}" $common/>
          <!-- Shell -->
          <path d="M 58 194 C 58 102, 206 102, 206 194 Z" fill="${f('#16A34A')}" $common/>
          <!-- Belly Line -->
          <rect x="54" y="188" width="156" height="14" rx="7" fill="${f('#BBF7D0')}" $common/>
          ${detail('''
            <polygon points="132,126 160,144 150,174 114,174 104,144" fill="${f('#86EFAC')}" $common/>
            <circle cx="236" cy="154" r="6" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <path d="M 224 172 Q 238 180 250 172" fill="none" $common/>
          ''')}
        ''';
        break;

      case 'bee':
        body = '''
          <!-- Wings -->
          <ellipse cx="128" cy="92" rx="32" ry="42" fill="${f('#E0F2FE')}" $common/>
          <ellipse cx="174" cy="92" rx="32" ry="42" fill="${f('#E0F2FE')}" $common/>
          <!-- Stinger -->
          <path d="M 222 158 L 252 162 L 222 168 Z" fill="${f('#111827')}" $common/>
          <!-- Body -->
          <ellipse cx="148" cy="160" rx="78" ry="52" fill="${f('#FACC15')}" $common/>
          ${detail('''
            <path d="M 122 110 L 122 210 M 154 108 L 154 212 M 186 116 L 186 204" fill="none" stroke-width="${dashed ? '4' : '10'}" stroke="${dashed ? '#475569' : '#111827'}" $dashAttr/>
            <circle cx="94" cy="148" r="7" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <path d="M 78 168 Q 92 180 106 170" fill="none" $common/>
            <path d="M 96 116 Q 80 84 68 92 M 110 112 Q 102 78 90 82" fill="none" $common/>
          ''')}
        ''';
        break;

      case 'elephant':
        body = '''
          <!-- Big Ears -->
          <path d="M 96 92 C 36 74, 24 166, 74 184 C 94 190, 102 160, 100 132 Z" fill="${f('#93C5FD')}" $common/>
          <path d="M 194 92 C 254 74, 266 166, 216 184 C 196 190, 188 160, 190 132 Z" fill="${f('#93C5FD')}" $common/>
          <!-- Head -->
          <circle cx="145" cy="126" r="58" fill="${f('#60A5FA')}" $common/>
          <!-- Trunk -->
          <path d="M 128 148 C 126 204, 134 248, 168 242 C 186 238, 186 218, 170 218 C 156 218, 160 184, 162 148" fill="${f('#60A5FA')}" $common/>
          ${detail('''
            <circle cx="122" cy="116" r="7" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <circle cx="168" cy="116" r="7" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <path d="M 134 176 L 154 176 M 134 194 L 154 194" fill="none" $common/>
          ''')}
        ''';
        break;

      // ==================== FLOWERS (6) ====================
      case 'daisy':
      case 'sunflower':
        final petalColor = key == 'sunflower' ? '#FACC15' : '#FFFFFF';
        final centerColor = key == 'sunflower' ? '#92400E' : '#FACC15';
        body = '''
          <!-- Stem & Leaves -->
          <path d="M 145 150 L 145 262" fill="none" $common/>
          <path d="M 145 214 C 184 190, 212 204, 196 226 C 182 242, 156 232, 145 214 Z" fill="${f('#22C55E')}" $common/>
          <path d="M 145 224 C 106 200, 78 214, 94 236 C 108 252, 134 242, 145 224 Z" fill="${f('#22C55E')}" $common/>
          <!-- 8 Smooth Petals -->
          <ellipse cx="145" cy="54" rx="22" ry="34" fill="${f(petalColor)}" $common/>
          <ellipse cx="145" cy="166" rx="22" ry="34" fill="${f(petalColor)}" $common/>
          <ellipse cx="89" cy="110" rx="34" ry="22" fill="${f(petalColor)}" $common/>
          <ellipse cx="201" cy="110" rx="34" ry="22" fill="${f(petalColor)}" $common/>
          <ellipse cx="105" cy="70" rx="24" ry="24" fill="${f(petalColor)}" $common/>
          <ellipse cx="185" cy="70" rx="24" ry="24" fill="${f(petalColor)}" $common/>
          <ellipse cx="105" cy="150" rx="24" ry="24" fill="${f(petalColor)}" $common/>
          <ellipse cx="185" cy="150" rx="24" ry="24" fill="${f(petalColor)}" $common/>
          <!-- Center -->
          <circle cx="145" cy="110" r="34" fill="${f(centerColor)}" $common/>
        ''';
        break;

      case 'tulip':
        body = '''
          <path d="M 145 162 L 145 262" fill="none" $common/>
          <path d="M 145 236 C 98 212, 86 178, 108 176 C 128 176, 140 206, 145 236 Z" fill="${f('#22C55E')}" $common/>
          <path d="M 145 236 C 192 212, 204 178, 182 176 C 162 176, 150 206, 145 236 Z" fill="${f('#22C55E')}" $common/>
          <!-- Tulip Cup -->
          <path d="M 86 62 C 82 138, 104 170, 145 170 C 186 170, 208 138, 204 62 L 174 96 L 145 50 L 116 96 Z" fill="${f('#F43F5E')}" $common/>
        ''';
        break;

      case 'rose':
        body = '''
          <path d="M 145 162 L 145 262" fill="none" $common/>
          <path d="M 145 216 C 186 196, 206 212, 188 232 C 174 246, 154 232, 145 216 Z" fill="${f('#22C55E')}" $common/>
          <circle cx="145" cy="108" r="56" fill="${f('#FB7185')}" $common/>
          ${detail('''
            <path d="M 145 108 C 145 92, 165 92, 165 108 C 165 130, 125 134, 122 108 C 118 78, 174 72, 182 108 C 188 144, 114 152, 106 108" fill="none" $common/>
          ''')}
        ''';
        break;

      case 'clover':
        body = '''
          <path d="M 145 156 Q 145 224 128 262" fill="none" $common/>
          <path d="M 145 128 C 118 76, 172 76, 145 128 Z" fill="${f('#22C55E')}" $common/>
          <circle cx="145" cy="78" r="32" fill="${f('#22C55E')}" $common/>
          <circle cx="145" cy="166" r="32" fill="${f('#22C55E')}" $common/>
          <circle cx="101" cy="122" r="32" fill="${f('#22C55E')}" $common/>
          <circle cx="189" cy="122" r="32" fill="${f('#22C55E')}" $common/>
          ${detail('<circle cx="145" cy="122" r="10" fill="${f('#86EFAC')}" $common/>')}
        ''';
        break;

      case 'potflower':
        body = '''
          <!-- Pot -->
          <path d="M 94 176 L 196 176 L 180 256 L 110 256 Z" fill="${f('#EA580C')}" $common/>
          <rect x="84" y="160" width="122" height="22" rx="8" fill="${f('#F97316')}" $common/>
          <!-- Stem -->
          <path d="M 145 160 L 145 96" fill="none" $common/>
          <!-- Petals -->
          <circle cx="145" cy="54" r="22" fill="${f('#F472B6')}" $common/>
          <circle cx="110" cy="80" r="22" fill="${f('#F472B6')}" $common/>
          <circle cx="180" cy="80" r="22" fill="${f('#F472B6')}" $common/>
          <circle cx="122" cy="116" r="22" fill="${f('#F472B6')}" $common/>
          <circle cx="168" cy="116" r="22" fill="${f('#F472B6')}" $common/>
          <circle cx="145" cy="88" r="22" fill="${f('#FACC15')}" $common/>
        ''';
        break;

      // ==================== FRUITS (8) ====================
      case 'apple':
        body = '''
          <!-- Stem & Leaf -->
          <path d="M 145 84 Q 148 52 160 44" fill="none" $common/>
          <path d="M 154 66 C 182 44, 212 58, 198 78 C 184 92, 162 82, 154 66 Z" fill="${f('#22C55E')}" $common/>
          <!-- Smooth Apple Silhouette -->
          <path d="M 145 92 C 110 70, 56 96, 62 158 C 68 220, 112 254, 145 238 C 178 254, 222 220, 228 158 C 234 96, 180 70, 145 92 Z" fill="${f('#EF4444')}" $common/>
          ${detail('<path d="M 92 130 Q 86 154 96 172" fill="none" $common/>')}
        ''';
        break;

      case 'banana':
        body = '''
          <path d="M 60 198 C 102 252, 206 232, 232 134 C 242 96, 234 64, 220 52 L 204 64 C 206 116, 168 184, 72 182 Z" fill="${f('#FACC15')}" $common/>
          ${detail('<path d="M 218 52 L 228 42 M 96 198 Q 168 192 208 118" fill="none" $common/>')}
        ''';
        break;

      case 'strawberry':
        body = '''
          <!-- Berry Body -->
          <path d="M 145 248 C 96 226, 64 156, 78 106 C 90 74, 198 74, 212 106 C 226 156, 194 226, 145 248 Z" fill="${f('#F43F5E')}" $common/>
          <!-- Green Crown -->
          <path d="M 94 94 L 116 74 L 145 94 L 174 74 L 196 94 L 170 108 L 145 98 L 120 108 Z" fill="${f('#22C55E')}" $common/>
          <path d="M 145 78 L 145 50" fill="none" $common/>
          ${detail('''
            <ellipse cx="112" cy="134" rx="5" ry="8" fill="${f('#FDE047')}" $common/>
            <ellipse cx="145" cy="130" rx="5" ry="8" fill="${f('#FDE047')}" $common/>
            <ellipse cx="178" cy="134" rx="5" ry="8" fill="${f('#FDE047')}" $common/>
            <ellipse cx="126" cy="172" rx="5" ry="8" fill="${f('#FDE047')}" $common/>
            <ellipse cx="164" cy="172" rx="5" ry="8" fill="${f('#FDE047')}" $common/>
            <ellipse cx="145" cy="208" rx="5" ry="8" fill="${f('#FDE047')}" $common/>
          ''')}
        ''';
        break;

      case 'pear':
        body = '''
          <path d="M 145 64 L 152 38" fill="none" $common/>
          <path d="M 150 56 C 176 42, 198 54, 186 70 C 174 82, 158 72, 150 56 Z" fill="${f('#22C55E')}" $common/>
          <path d="M 145 66 C 118 66, 108 102, 102 132 C 94 166, 72 186, 82 222 C 92 254, 198 254, 208 222 C 218 186, 196 166, 188 132 C 182 102, 172 66, 145 66 Z" fill="${f('#A3E635')}" $common/>
        ''';
        break;

      case 'grapes':
        body = '''
          <path d="M 145 80 L 145 44" fill="none" $common/>
          <path d="M 145 60 C 176 42, 202 56, 188 74 C 174 86, 156 76, 145 60 Z" fill="${f('#22C55E')}" $common/>
          <circle cx="105" cy="108" r="24" fill="${f('#9333EA')}" $common/>
          <circle cx="145" cy="108" r="24" fill="${f('#9333EA')}" $common/>
          <circle cx="185" cy="108" r="24" fill="${f('#9333EA')}" $common/>
          <circle cx="122" cy="146" r="24" fill="${f('#A855F7')}" $common/>
          <circle cx="168" cy="146" r="24" fill="${f('#A855F7')}" $common/>
          <circle cx="145" cy="184" r="24" fill="${f('#9333EA')}" $common/>
          <circle cx="145" cy="222" r="22" fill="${f('#A855F7')}" $common/>
        ''';
        break;

      case 'cherry':
        body = '''
          <path d="M 96 164 Q 124 88 148 56 Q 172 88 194 164" fill="none" $common/>
          <path d="M 148 56 C 178 40, 212 56, 196 78 C 180 92, 158 76, 148 56 Z" fill="${f('#22C55E')}" $common/>
          <circle cx="96" cy="198" r="42" fill="${f('#DC2626')}" $common/>
          <circle cx="194" cy="198" r="42" fill="${f('#DC2626')}" $common/>
        ''';
        break;

      case 'watermelon':
        body = '''
          <!-- Green Rind -->
          <path d="M 40 166 C 56 242, 234 242, 250 166 L 145 66 Z" fill="${f('#16A34A')}" $common/>
          <!-- Red Flesh -->
          <path d="M 58 164 C 74 220, 216 220, 232 164 L 145 80 Z" fill="${f('#F43F5E')}" $common/>
          ${detail('''
            <ellipse cx="116" cy="156" rx="5" ry="9" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <ellipse cx="145" cy="140" rx="5" ry="9" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <ellipse cx="174" cy="156" rx="5" ry="9" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
            <ellipse cx="145" cy="180" rx="5" ry="9" fill="${colored ? '#111827' : '#FFFFFF'}" $common/>
          ''')}
        ''';
        break;

      case 'orange':
        body = '''
          <path d="M 145 78 L 145 48" fill="none" $common/>
          <path d="M 145 62 C 176 44, 206 58, 190 78 C 176 90, 156 78, 145 62 Z" fill="${f('#22C55E')}" $common/>
          <circle cx="145" cy="162" r="82" fill="${f('#FB923C')}" $common/>
          ${detail('''
            <circle cx="114" cy="134" r="4" fill="${f('#EA580C')}" $common/>
            <circle cx="104" cy="158" r="4" fill="${f('#EA580C')}" $common/>
            <circle cx="122" cy="168" r="4" fill="${f('#EA580C')}" $common/>
          ''')}
        ''';
        break;

      // ==================== VEGETABLES (8) ====================
      case 'carrot':
        body = '''
          <!-- Leafy Top -->
          <path d="M 145 92 C 122 44, 96 50, 114 86 M 145 92 C 145 38, 145 38, 145 86 M 145 92 C 168 44, 194 50, 176 86" fill="none" $common/>
          <!-- Carrot Body -->
          <path d="M 102 96 C 120 82, 170 82, 188 96 L 154 252 C 150 262, 140 262, 136 252 Z" fill="${f('#F97316')}" $common/>
          ${detail('''
            <path d="M 114 132 L 150 132 M 136 168 L 170 168 M 126 204 L 156 204" fill="none" $common/>
          ''')}
        ''';
        break;

      case 'tomato':
        body = '''
          <ellipse cx="145" cy="166" rx="84" ry="74" fill="${f('#EF4444')}" $common/>
          <path d="M 145 92 L 145 58 M 145 92 L 114 78 L 128 104 L 145 94 L 162 104 L 176 78 Z" fill="${f('#22C55E')}" $common/>
          ${detail('<path d="M 94 148 Q 92 174 108 192" fill="none" $common/>')}
        ''';
        break;

      case 'corn':
        body = '''
          <!-- Cob -->
          <ellipse cx="145" cy="134" rx="44" ry="86" fill="${f('#FACC15')}" $common/>
          ${detail('''
            <path d="M 122 70 L 122 200 M 145 54 L 145 212 M 168 70 L 168 200" fill="none" $common/>
            <path d="M 104 102 L 186 102 M 102 134 L 188 134 M 106 166 L 184 166" fill="none" $common/>
          ''')}
          <!-- Green Husks -->
          <path d="M 145 236 C 92 232, 66 178, 86 130 C 102 162, 114 198, 145 216 Z" fill="${f('#22C55E')}" $common/>
          <path d="M 145 236 C 198 232, 224 178, 204 130 C 188 162, 176 198, 145 216 Z" fill="${f('#22C55E')}" $common/>
        ''';
        break;

      case 'broccoli':
        body = '''
          <!-- Stalk -->
          <path d="M 118 156 L 172 156 L 164 252 L 126 252 Z" fill="${f('#86EFAC')}" $common/>
          <!-- Fluffy Crown -->
          <circle cx="96" cy="128" r="38" fill="${f('#16A34A')}" $common/>
          <circle cx="194" cy="128" r="38" fill="${f('#16A34A')}" $common/>
          <circle cx="122" cy="86" r="40" fill="${f('#22C55E')}" $common/>
          <circle cx="168" cy="86" r="40" fill="${f('#22C55E')}" $common/>
          <circle cx="145" cy="118" r="42" fill="${f('#16A34A')}" $common/>
        ''';
        break;

      case 'pepper':
        body = '''
          <path d="M 145 84 Q 148 54 162 46" fill="none" $common/>
          <path d="M 114 90 C 78 88, 72 150, 86 206 C 98 248, 132 252, 145 238 C 158 252, 192 248, 204 206 C 218 150, 212 88, 176 90 C 160 90, 152 100, 145 100 C 138 100, 130 90, 114 90 Z" fill="${f('#22C55E')}" $common/>
          ${detail('<path d="M 145 104 L 145 232" fill="none" $common/>')}
        ''';
        break;

      case 'eggplant':
        body = '''
          <path d="M 145 88 C 122 90, 108 128, 96 170 C 82 220, 112 254, 150 250 C 194 246, 210 202, 196 154 C 184 114, 168 88, 145 88 Z" fill="${f('#7E22CE')}" $common/>
          <path d="M 116 96 L 145 72 L 174 96 L 158 112 L 145 98 L 132 112 Z" fill="${f('#22C55E')}" $common/>
          <path d="M 145 72 L 145 46" fill="none" $common/>
        ''';
        break;

      case 'pumpkin':
        body = '''
          <rect x="134" y="48" width="22" height="36" rx="6" fill="${f('#15803D')}" $common/>
          <ellipse cx="96" cy="166" rx="46" ry="74" fill="${f('#F97316')}" $common/>
          <ellipse cx="194" cy="166" rx="46" ry="74" fill="${f('#F97316')}" $common/>
          <ellipse cx="145" cy="166" rx="48" ry="82" fill="${f('#FB923C')}" $common/>
        ''';
        break;

      case 'pea':
        body = '''
          <path d="M 46 152 C 86 92, 204 92, 244 152 C 204 212, 86 212, 46 152 Z" fill="${f('#22C55E')}" $common/>
          <circle cx="98" cy="152" r="22" fill="${f('#86EFAC')}" $common/>
          <circle cx="145" cy="152" r="22" fill="${f('#86EFAC')}" $common/>
          <circle cx="192" cy="152" r="22" fill="${f('#86EFAC')}" $common/>
        ''';
        break;

      // ==================== AAC NEED CARDS (FULL COLOR ORIGINAL) ====================
      case 'need_eat':
        body = '''
          <circle cx="145" cy="152" r="72" fill="${f('#FEF3C7')}" $common/>
          <circle cx="145" cy="152" r="48" fill="${f('#FDE68A')}" $common/>
          <!-- Fork left -->
          <path d="M 52 94 L 52 216 M 42 94 L 42 130 Q 52 142 62 130 L 62 94" fill="none" $common/>
          <!-- Spoon right -->
          <ellipse cx="238" cy="112" rx="14" ry="22" fill="${f('#CBD5E1')}" $common/>
          <path d="M 238 134 L 238 216" fill="none" $common/>
          <circle cx="132" cy="144" r="14" fill="${f('#EF4444')}" $common/>
          <circle cx="160" cy="158" r="14" fill="${f('#22C55E')}" $common/>
        ''';
        break;

      case 'need_water':
        body = '''
          <!-- Straw -->
          <path d="M 164 88 L 194 42 L 222 46" fill="none" stroke="#EF4444" stroke-width="8" stroke-linecap="round"/>
          <!-- Glass -->
          <path d="M 92 86 L 198 86 L 182 238 L 108 238 Z" fill="${f('#E0F2FE')}" $common/>
          <!-- Water -->
          <path d="M 98 132 L 192 132 L 182 234 L 108 234 Z" fill="${f('#38BDF8')}" $common/>
          <path d="M 145 154 C 128 178, 128 202, 145 202 C 162 202, 162 178, 145 154 Z" fill="${f('#0284C7')}" $common/>
        ''';
        break;

      case 'need_sleep':
        body = '''
          <!-- Bed -->
          <rect x="44" y="164" width="202" height="44" rx="10" fill="${f('#818CF8')}" $common/>
          <rect x="44" y="122" width="22" height="106" rx="6" fill="${f('#4F46E5')}" $common/>
          <rect x="224" y="154" width="22" height="74" rx="6" fill="${f('#4F46E5')}" $common/>
          <ellipse cx="94" cy="152" rx="28" ry="14" fill="${f('#FFFFFF')}" $common/>
          <!-- Moon & Stars -->
          <path d="M 206 60 C 178 66, 178 112, 212 116 C 194 102, 194 74, 206 60 Z" fill="${f('#FACC15')}" $common/>
        ''';
        break;

      case 'need_play':
        body = '''
          <rect x="64" y="148" width="76" height="76" rx="12" fill="${f('#F43F5E')}" $common/>
          <rect x="150" y="148" width="76" height="76" rx="12" fill="${f('#38BDF8')}" $common/>
          <rect x="108" y="68" width="76" height="76" rx="12" fill="${f('#FACC15')}" $common/>
        ''';
        break;

      case 'need_toilet':
        body = '''
          <rect x="86" y="62" width="118" height="74" rx="12" fill="${f('#E0F2FE')}" $common/>
          <path d="M 86 136 L 204 136 C 204 198, 178 214, 145 214 C 112 214, 86 198, 86 136 Z" fill="${f('#FFFFFF')}" $common/>
          <rect x="116" y="214" width="58" height="32" rx="6" fill="${f('#BAE6FD')}" $common/>
        ''';
        break;

      case 'need_help':
        body = '''
          <circle cx="145" cy="145" r="88" fill="${f('#FEF3C7')}" $common/>
          <path d="M 145 206 C 84 166, 76 96, 118 88 C 134 86, 145 104, 145 112 C 145 104, 156 86, 172 88 C 214 96, 206 166, 145 206 Z" fill="${f('#F43F5E')}" $common/>
        ''';
        break;

      // ==================== EMOTION FACES (6 FULL COLOR) ====================
      case 'emo_happy':
        body = '''
          <circle cx="145" cy="145" r="90" fill="${f('#FDE047')}" $common/>
          <circle cx="112" cy="126" r="10" fill="#111827"/>
          <circle cx="178" cy="126" r="10" fill="#111827"/>
          <path d="M 102 162 Q 145 204 188 162" fill="none" $common/>
        ''';
        break;

      case 'emo_sad':
        body = '''
          <circle cx="145" cy="145" r="90" fill="${f('#93C5FD')}" $common/>
          <circle cx="112" cy="126" r="10" fill="#111827"/>
          <circle cx="178" cy="126" r="10" fill="#111827"/>
          <path d="M 106 188 Q 145 154 184 188" fill="none" $common/>
          <path d="M 184 148 C 176 162, 176 174, 184 174 C 192 174, 192 162, 184 148 Z" fill="#0284C7"/>
        ''';
        break;

      case 'emo_angry':
        body = '''
          <circle cx="145" cy="145" r="90" fill="${f('#FCA5A5')}" $common/>
          <path d="M 96 106 L 128 118 M 194 106 L 162 118" fill="none" $common/>
          <circle cx="112" cy="130" r="10" fill="#111827"/>
          <circle cx="178" cy="130" r="10" fill="#111827"/>
          <path d="M 110 184 Q 145 162 180 184" fill="none" $common/>
        ''';
        break;

      case 'emo_surprised':
        body = '''
          <circle cx="145" cy="145" r="90" fill="${f('#DDD6FE')}" $common/>
          <circle cx="112" cy="122" r="11" fill="#111827"/>
          <circle cx="178" cy="122" r="11" fill="#111827"/>
          <ellipse cx="145" cy="176" rx="18" ry="24" fill="#FFFFFF" $common/>
        ''';
        break;

      case 'emo_calm':
        body = '''
          <circle cx="145" cy="145" r="90" fill="${f('#A7F3D0')}" $common/>
          <path d="M 96 130 Q 112 118 128 130 M 162 130 Q 178 118 194 130" fill="none" $common/>
          <path d="M 118 170 Q 145 186 172 170" fill="none" $common/>
        ''';
        break;

      case 'emo_tired':
        body = '''
          <circle cx="145" cy="145" r="90" fill="${f('#FDE68A')}" $common/>
          <path d="M 96 134 L 128 134 M 162 134 L 194 134" fill="none" $common/>
          <ellipse cx="145" cy="178" rx="14" ry="10" fill="#FFFFFF" $common/>
        ''';
        break;

      // ==================== STAR & HEART ====================
      case 'star':
        body = '''
          <polygon points="145,38 176,104 248,114 196,164 208,236 145,202 82,236 94,164 42,114 114,104" fill="${f('#FACC15')}" $common/>
        ''';
        break;

      case 'heart':
        body = '''
          <path d="M 145 236 C 58 182, 42 86, 102 68 C 128 60, 145 86, 145 98 C 145 86, 162 60, 188 68 C 248 86, 232 182, 145 236 Z" fill="${f('#F43F5E')}" $common/>
        ''';
        break;

      default:
        body = '<circle cx="145" cy="145" r="82" fill="${f('#38BDF8')}" $common/>';
    }

    return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 290 290">$body</svg>';
  }
}
