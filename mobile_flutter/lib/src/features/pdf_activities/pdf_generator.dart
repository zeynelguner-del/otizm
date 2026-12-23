import 'dart:math' as math;
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import 'pdf_art_loader.dart';
import 'pdf_catalog.dart';
import 'pdf_trace_glyphs.dart';

class PdfWorksheetGenerator {
  static Future<pw.Font> _loadRegularFont() async {
    try {
      return await PdfGoogleFonts.nunitoRegular();
    } catch (_) {
      return pw.Font.helvetica();
    }
  }

  static Future<pw.Font> _loadBoldFont() async {
    try {
      return await PdfGoogleFonts.nunitoExtraBold();
    } catch (_) {
      return pw.Font.helveticaBold();
    }
  }

  static PdfColor _accentFor(PdfCategoryId cat) {
    switch (cat) {
      case PdfCategoryId.coloring:
        return PdfColor.fromHex('#EC4899');
      case PdfCategoryId.dashedTrace:
        return PdfColor.fromHex('#7C3AED');
      case PdfCategoryId.conceptsShadow:
        return PdfColor.fromHex('#0284C7');
      case PdfCategoryId.literacy:
        return PdfColor.fromHex('#059669');
      case PdfCategoryId.math:
        return PdfColor.fromHex('#D97706');
      case PdfCategoryId.cutPaste:
        return PdfColor.fromHex('#EA580C');
      case PdfCategoryId.cardsRoutine:
        return PdfColor.fromHex('#0D9488');
      case PdfCategoryId.specialDays:
        return PdfColor.fromHex('#E11D48');
      case PdfCategoryId.certificateReward:
        return PdfColor.fromHex('#4F46E5');
    }
  }

  static PdfColor _pastelFor(PdfCategoryId cat) {
    switch (cat) {
      case PdfCategoryId.coloring:
        return PdfColor.fromHex('#FDF2F8');
      case PdfCategoryId.dashedTrace:
        return PdfColor.fromHex('#F5F3FF');
      case PdfCategoryId.conceptsShadow:
        return PdfColor.fromHex('#F0F9FF');
      case PdfCategoryId.literacy:
        return PdfColor.fromHex('#ECFDF5');
      case PdfCategoryId.math:
        return PdfColor.fromHex('#FFFBEB');
      case PdfCategoryId.cutPaste:
        return PdfColor.fromHex('#FFF7ED');
      case PdfCategoryId.cardsRoutine:
        return PdfColor.fromHex('#F0FDFA');
      case PdfCategoryId.specialDays:
        return PdfColor.fromHex('#FFF1F2');
      case PdfCategoryId.certificateReward:
        return PdfColor.fromHex('#EEF2FF');
    }
  }

  /// Generates a single-page or multi-page colorful A4 PDF.
  static Future<Uint8List> generatePdf(
    List<PdfWorksheetItem> items, {
    String childName = '',
  }) async {
    final regular = await _loadRegularFont();
    final bold = await _loadBoldFont();

    // Preload all storybook PNG assets needed for these pages
    final keysToLoad = <String>{
      for (final item in items)
        if (item.shapeKey.isNotEmpty) item.shapeKey,
      'cat', 'butterfly', 'apple', 'fish', 'tulip', 'carrot', 'strawberry',
      'bee', 'banana', 'daisy', 'bird', 'turtle', 'dog',
    };
    await PdfArtLoader.preloadKeys(keysToLoad);

    final doc = pw.Document(
      title: items.length == 1 ? items.first.title : 'OtiZeka Etkinlik Paketi',
      author: 'OtiZeka - www.otizeka.com',
      theme: pw.ThemeData.withFont(base: regular, bold: bold),
    );

    for (final item in items) {
      doc.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.fromLTRB(28, 24, 28, 22),
          build: (ctx) => _buildPage(item, bold, regular, childName: childName),
        ),
      );
    }

    return doc.save();
  }

  static pw.Widget _buildPage(
    PdfWorksheetItem item,
    pw.Font bold,
    pw.Font regular, {
    required String childName,
  }) {
    if (item.kind == PdfWorksheetKind.certificate) {
      return _buildCertificatePage(bold, regular, childName);
    }
    final accent = _accentFor(item.category);
    final pastel = _pastelFor(item.category);
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.stretch,
      children: [
        _buildHeader(item, bold, regular, accent, pastel),
        pw.SizedBox(height: 14),
        pw.Expanded(child: _buildBody(item, bold, regular, accent, pastel)),
        pw.SizedBox(height: 10),
        _buildFooter(bold, regular, accent),
      ],
    );
  }

  static pw.Widget _buildHeader(
    PdfWorksheetItem item,
    pw.Font bold,
    pw.Font regular,
    PdfColor accent,
    PdfColor pastel,
  ) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: pw.BoxDecoration(
        borderRadius: pw.BorderRadius.circular(14),
        border: pw.Border.all(color: accent, width: 2.2),
        color: pastel,
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  item.title,
                  style: pw.TextStyle(
                    font: bold,
                    fontSize: 16,
                    color: accent,
                  ),
                ),
              ),
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  borderRadius: pw.BorderRadius.circular(8),
                  border: pw.Border.all(color: accent, width: 1),
                ),
                child: pw.Text(
                  'Ad Soyad: ........................',
                  style: pw.TextStyle(
                    font: regular,
                    fontSize: 9.5,
                    color: PdfColors.grey700,
                  ),
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 5),
          pw.Text(
            item.instruction,
            style: pw.TextStyle(
              font: regular,
              fontSize: 11,
              color: PdfColors.grey800,
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildFooter(
    pw.Font bold,
    pw.Font regular,
    PdfColor accent,
  ) {
    return pw.Container(
      padding: const pw.EdgeInsets.only(top: 6),
      decoration: pw.BoxDecoration(
        border: pw.Border(
          top: pw.BorderSide(color: accent, width: 1.2),
        ),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            'OtiZeka · Otizm Destek & Gelişim Uygulaması',
            style: pw.TextStyle(font: bold, fontSize: 9.5, color: accent),
          ),
          pw.Text(
            'www.otizeka.com  |  @otizeka.app',
            style: pw.TextStyle(font: regular, fontSize: 9.5, color: PdfColors.grey700),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildBody(
    PdfWorksheetItem item,
    pw.Font bold,
    pw.Font regular,
    PdfColor accent,
    PdfColor pastel,
  ) {
    switch (item.kind) {
      case PdfWorksheetKind.coloringShape:
      case PdfWorksheetKind.dashedShape:
        final isDashed = item.kind == PdfWorksheetKind.dashedShape;
        return pw.Container(
          padding: const pw.EdgeInsets.all(18),
          decoration: pw.BoxDecoration(
            borderRadius: pw.BorderRadius.circular(20),
            border: pw.Border.all(color: accent, width: 2.2),
            color: PdfColors.white,
          ),
          child: pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
            children: [
              // Small colorful reference badge at top-right so child sees example colors!
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.end,
                children: [
                  pw.Container(
                    padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: pw.BoxDecoration(
                      color: pastel,
                      borderRadius: pw.BorderRadius.circular(12),
                      border: pw.Border.all(color: accent, width: 1.2),
                    ),
                    child: pw.Row(
                      mainAxisSize: pw.MainAxisSize.min,
                      children: [
                        pw.Text(
                          'Örnek Renk:',
                          style: pw.TextStyle(font: bold, fontSize: 10, color: accent),
                        ),
                        pw.SizedBox(width: 6),
                        PdfArtLoader.build(
                          item.shapeKey,
                          width: 48,
                          height: 48,
                          colored: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              PdfArtLoader.build(
                item.shapeKey,
                width: 390,
                height: 390,
                dashed: isDashed,
                colored: false,
              ),
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                decoration: pw.BoxDecoration(
                  color: pastel,
                  borderRadius: pw.BorderRadius.circular(14),
                  border: pw.Border.all(color: accent, width: 1.5),
                ),
                child: pw.Text(
                  (item.extraText ?? item.title).toUpperCase(),
                  style: pw.TextStyle(
                    font: bold,
                    fontSize: 30,
                    color: accent,
                    letterSpacing: 3,
                  ),
                ),
              ),
            ],
          ),
        );

      case PdfWorksheetKind.coloringLetter:
        final upper = item.shapeKey;
        final lower = upper == 'İ'
            ? 'i'
            : upper == 'I'
                ? 'ı'
                : upper.toLowerCase();
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: [
            pw.Container(
              height: 300,
              alignment: pw.Alignment.center,
              decoration: pw.BoxDecoration(
                borderRadius: pw.BorderRadius.circular(20),
                border: pw.Border.all(color: accent, width: 2.2),
                color: pastel,
              ),
              child: pw.Text(
                '$upper  $lower',
                style: pw.TextStyle(
                  font: bold,
                  fontSize: 185,
                  color: PdfColors.black,
                  renderingMode: PdfTextRenderingMode.stroke,
                ),
              ),
            ),
            pw.SizedBox(height: 10),
            ...List.generate(
              4,
              (_) => _buildWritingLine('$upper   $lower   $upper   $lower', bold, accent),
            ),
          ],
        );

      case PdfWorksheetKind.dashedLetter:
        final upper = item.shapeKey;
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: [
            pw.Container(
              height: 290,
              alignment: pw.Alignment.center,
              decoration: pw.BoxDecoration(
                borderRadius: pw.BorderRadius.circular(20),
                border: pw.Border.all(color: accent, width: 2.2),
                color: pastel,
              ),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                children: [
                  PdfTraceGlyphs.buildDashedGlyph(
                    upper,
                    width: 210,
                    height: 245,
                    strokeWidth: 3.2,
                    showStartDot: true,
                  ),
                  PdfTraceGlyphs.buildDashedGlyph(
                    upper,
                    width: 210,
                    height: 245,
                    strokeWidth: 3.2,
                    showStartDot: true,
                  ),
                ],
              ),
            ),
            pw.Text(
              'Yeşil noktadan başlayarak kesik çizgilerin üzerinden geç!',
              style: pw.TextStyle(font: bold, fontSize: 12, color: accent),
            ),
            ...List.generate(3, (_) => PdfTraceGlyphs.buildPracticeRow(upper)),
          ],
        );

      case PdfWorksheetKind.coloringNumber:
        final n = item.numberValue ?? 0;
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: [
            pw.Container(
              height: 250,
              alignment: pw.Alignment.center,
              decoration: pw.BoxDecoration(
                borderRadius: pw.BorderRadius.circular(20),
                border: pw.Border.all(color: accent, width: 2.2),
                color: pastel,
              ),
              child: pw.Text(
                '$n',
                style: pw.TextStyle(
                  font: bold,
                  fontSize: 190,
                  color: PdfColors.black,
                  renderingMode: PdfTextRenderingMode.stroke,
                ),
              ),
            ),
            if (n > 0)
              pw.Container(
                padding: const pw.EdgeInsets.all(14),
                decoration: pw.BoxDecoration(
                  borderRadius: pw.BorderRadius.circular(14),
                  border: pw.Border.all(color: accent, width: 1.5),
                  color: PdfColors.white,
                ),
                child: pw.Column(
                  children: [
                    pw.Text(
                      '$n Tane Yıldızı Say ve Boya:',
                      style: pw.TextStyle(font: bold, fontSize: 13, color: accent),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Wrap(
                      spacing: 12,
                      runSpacing: 10,
                      alignment: pw.WrapAlignment.center,
                      children: List.generate(
                        n,
                        (_) => PdfArtLoader.build('star', width: 54, height: 54),
                      ),
                    ),
                  ],
                ),
              ),
            ...List.generate(
              3,
              (_) => _buildWritingLine('$n    $n    $n    $n    $n', bold, accent),
            ),
          ],
        );

      case PdfWorksheetKind.dashedNumber:
        final n = item.numberValue ?? 0;
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: [
            pw.Container(
              height: 255,
              alignment: pw.Alignment.center,
              decoration: pw.BoxDecoration(
                borderRadius: pw.BorderRadius.circular(20),
                border: pw.Border.all(color: accent, width: 2.2),
                color: pastel,
              ),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                children: [
                  PdfTraceGlyphs.buildDashedGlyph(
                    '$n',
                    width: 195,
                    height: 225,
                    strokeWidth: 3.2,
                    showStartDot: true,
                  ),
                  PdfTraceGlyphs.buildDashedGlyph(
                    '$n',
                    width: 195,
                    height: 225,
                    strokeWidth: 3.2,
                    showStartDot: true,
                  ),
                ],
              ),
            ),
            if (n > 0)
              pw.Container(
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  borderRadius: pw.BorderRadius.circular(14),
                  border: pw.Border.all(color: accent, width: 1.4),
                ),
                child: pw.Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  alignment: pw.WrapAlignment.center,
                  children: List.generate(
                    n,
                    (_) => PdfArtLoader.build(
                      'star',
                      width: 46,
                      height: 46,
                      colored: true,
                    ),
                  ),
                ),
              ),
            ...List.generate(3, (_) => PdfTraceGlyphs.buildPracticeRow('$n')),
          ],
        );

      case PdfWorksheetKind.basicLines:
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: List.generate(
            6,
            (rowIdx) => _buildTraceLineRow(item.shapeKey, rowIdx, accent),
          ),
        );

      case PdfWorksheetKind.shadowMatchSheet:
        final pairs = item.shapeKey == 'set1'
            ? const [
                MapEntry('cat', 'Kedi'),
                MapEntry('butterfly', 'Kelebek'),
                MapEntry('apple', 'Elma'),
                MapEntry('fish', 'Balık'),
              ]
            : const [
                MapEntry('tulip', 'Lale'),
                MapEntry('carrot', 'Havuç'),
                MapEntry('strawberry', 'Çilek'),
                MapEntry('bee', 'Arı'),
              ];
        final shuffled = [pairs[2], pairs[0], pairs[3], pairs[1]];
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: List.generate(pairs.length, (i) {
            return pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Container(
                  width: 122,
                  height: 118,
                  alignment: pw.Alignment.center,
                  decoration: pw.BoxDecoration(
                    color: pastel,
                    border: pw.Border.all(color: accent, width: 1.6),
                    borderRadius: pw.BorderRadius.circular(14),
                  ),
                  child: PdfArtLoader.build(
                    pairs[i].key,
                    width: 98,
                    height: 98,
                    colored: true,
                  ),
                ),
                pw.Container(
                  width: 14,
                  height: 14,
                  decoration: pw.BoxDecoration(
                    color: accent,
                    shape: pw.BoxShape.circle,
                  ),
                ),
                pw.Expanded(child: pw.SizedBox()),
                pw.Container(
                  width: 14,
                  height: 14,
                  decoration: const pw.BoxDecoration(
                    color: PdfColors.grey800,
                    shape: pw.BoxShape.circle,
                  ),
                ),
                pw.Container(
                  width: 122,
                  height: 118,
                  alignment: pw.Alignment.center,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.grey100,
                    border: pw.Border.all(color: PdfColors.grey500, width: 1.6),
                    borderRadius: pw.BorderRadius.circular(14),
                  ),
                  child: PdfArtLoader.build(
                    shuffled[i].key,
                    width: 98,
                    height: 98,
                    shadow: true,
                  ),
                ),
              ],
            );
          }),
        );

      case PdfWorksheetKind.conceptSheet:
        return _buildConceptBody(item.shapeKey, accent, pastel);

      case PdfWorksheetKind.patternSheet:
        const rows = [
          ['star', 'heart', 'star', 'heart'],
          ['apple', 'banana', 'apple', 'banana'],
          ['daisy', 'tulip', 'daisy', 'tulip'],
          ['cat', 'fish', 'cat', 'fish'],
        ];
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: rows.map((row) {
            return pw.Container(
              padding: const pw.EdgeInsets.all(12),
              decoration: pw.BoxDecoration(
                color: pastel,
                borderRadius: pw.BorderRadius.circular(16),
                border: pw.Border.all(color: accent, width: 1.5),
              ),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                children: [
                  ...row.map(
                    (s) => PdfArtLoader.build(s, width: 76, height: 76, colored: true),
                  ),
                  pw.Container(
                    width: 80,
                    height: 80,
                    alignment: pw.Alignment.center,
                    decoration: pw.BoxDecoration(
                      color: PdfColors.white,
                      borderRadius: pw.BorderRadius.circular(14),
                      border: pw.Border.all(
                        color: accent,
                        width: 2.2,
                        style: pw.BorderStyle.dashed,
                      ),
                    ),
                    child: pw.Text(
                      '?',
                      style: pw.TextStyle(font: bold, fontSize: 36, color: accent),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        );

      case PdfWorksheetKind.letterPracticeRow:
        final letters = item.shapeKey.split(',');
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: letters.map((l) => PdfTraceGlyphs.buildPracticeRow(l)).toList(),
        );

      case PdfWorksheetKind.syllableSheet:
        final rows = item.shapeKey == 'open'
            ? const [
                'L  +  A  =  LA',
                'L  +  E  =  LE',
                'K  +  A  =  KA',
                'K  +  E  =  KE',
                'M  +  A  =  MA',
                'M  +  E  =  ME',
              ]
            : const [
                'EL – MA   →   ELMA',
                'AN – NE   →   ANNE',
                'BA – BA   →   BABA',
                'A – RA – BA   →   ARABA',
                'KE – Dİ   →   KEDİ',
                'Çİ – ÇEK   →   ÇİÇEK',
              ];
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: rows.map((r) {
            return pw.Container(
              padding: const pw.EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: pw.BoxDecoration(
                color: pastel,
                borderRadius: pw.BorderRadius.circular(14),
                border: pw.Border.all(color: accent, width: 1.5),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(r, style: pw.TextStyle(font: bold, fontSize: 20, color: accent)),
                  pw.SizedBox(height: 12),
                  pw.Divider(color: accent, borderStyle: pw.BorderStyle.dashed),
                ],
              ),
            );
          }).toList(),
        );

      case PdfWorksheetKind.mathNumberWrite:
        final nums = item.shapeKey == '1-5' ? [1, 2, 3, 4, 5] : [6, 7, 8, 9, 10];
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: nums.map((n) {
            return pw.Container(
              padding: const pw.EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: pw.BoxDecoration(
                color: pastel,
                borderRadius: pw.BorderRadius.circular(14),
                border: pw.Border.all(color: accent, width: 1.5),
              ),
              child: pw.Row(
                children: [
                  pw.SizedBox(
                    width: 48,
                    child: pw.Text(
                      '$n',
                      style: pw.TextStyle(font: bold, fontSize: 34, color: accent),
                    ),
                  ),
                  pw.Expanded(
                    child: pw.Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: List.generate(
                        n,
                        (_) => PdfArtLoader.build('star', width: 26, height: 26, colored: true),
                      ),
                    ),
                  ),
                  PdfTraceGlyphs.buildDashedGlyph(
                    n < 10 ? '$n' : '1',
                    width: 38,
                    height: 46,
                    strokeWidth: 7,
                    showStartDot: false,
                  ),
                  if (n == 10)
                    PdfTraceGlyphs.buildDashedGlyph(
                      '0',
                      width: 38,
                      height: 46,
                      strokeWidth: 7,
                      showStartDot: false,
                    ),
                ],
              ),
            );
          }).toList(),
        );

      case PdfWorksheetKind.mathCounting:
        const missing = {2, 5, 7, 10, 12, 15, 18, 20};
        return pw.GridView(
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: List.generate(20, (idx) {
            final n = idx + 1;
            final isBlank = missing.contains(n);
            return pw.Container(
              alignment: pw.Alignment.center,
              decoration: pw.BoxDecoration(
                borderRadius: pw.BorderRadius.circular(14),
                border: pw.Border.all(
                  color: accent,
                  width: isBlank ? 2.2 : 1.5,
                  style: isBlank ? pw.BorderStyle.dashed : pw.BorderStyle.solid,
                ),
                color: isBlank ? PdfColors.white : pastel,
              ),
              child: pw.Text(
                isBlank ? '' : '$n',
                style: pw.TextStyle(font: bold, fontSize: 34, color: accent),
              ),
            );
          }),
        );

      case PdfWorksheetKind.mathAddSub:
        final isAdd = item.shapeKey == 'add';
        final problems = isAdd
            ? const [[1, 1], [2, 1], [2, 2], [3, 2], [4, 2]]
            : const [[3, 1], [4, 2], [5, 2], [5, 3], [6, 2]];
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: problems.map((p) {
            final a = p[0];
            final b = p[1];
            return pw.Container(
              padding: const pw.EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: pw.BoxDecoration(
                color: pastel,
                borderRadius: pw.BorderRadius.circular(14),
                border: pw.Border.all(color: accent, width: 1.5),
              ),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Row(
                    children: List.generate(
                      a,
                      (_) => pw.Padding(
                        padding: const pw.EdgeInsets.only(right: 4),
                        child: PdfArtLoader.build('apple', width: 34, height: 34, colored: true),
                      ),
                    ),
                  ),
                  pw.Text(
                    isAdd ? '+' : '-',
                    style: pw.TextStyle(font: bold, fontSize: 30, color: accent),
                  ),
                  pw.Row(
                    children: List.generate(
                      b,
                      (_) => pw.Padding(
                        padding: const pw.EdgeInsets.only(right: 4),
                        child: PdfArtLoader.build('apple', width: 34, height: 34, colored: true),
                      ),
                    ),
                  ),
                  pw.Text('=', style: pw.TextStyle(font: bold, fontSize: 30, color: accent)),
                  pw.Container(
                    width: 56,
                    height: 56,
                    decoration: pw.BoxDecoration(
                      color: PdfColors.white,
                      borderRadius: pw.BorderRadius.circular(12),
                      border: pw.Border.all(color: accent, width: 2.2),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        );

      case PdfWorksheetKind.cutPasteSheet:
        if (item.shapeKey == 'shapes') {
          const shapes = ['star', 'heart', 'apple', 'fish'];
          return pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text('YAPIŞTIRMA ALANI', style: pw.TextStyle(font: bold, fontSize: 13, color: accent)),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                children: shapes
                    .map(
                      (s) => pw.Container(
                        width: 112,
                        height: 112,
                        alignment: pw.Alignment.center,
                        decoration: pw.BoxDecoration(
                          color: pastel,
                          border: pw.Border.all(color: accent, width: 1.6),
                          borderRadius: pw.BorderRadius.circular(14),
                        ),
                        child: PdfArtLoader.build(s, width: 86, height: 86, dashed: true),
                      ),
                    )
                    .toList(),
              ),
              pw.Divider(color: accent, thickness: 2.2, borderStyle: pw.BorderStyle.dashed),
              pw.Text(
                'MAKASLA KESME ALANI (Alttan kes, yukarıya yapıştır)',
                style: pw.TextStyle(font: bold, fontSize: 12, color: accent),
              ),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                children: shapes.reversed
                    .map(
                      (s) => pw.Container(
                        width: 112,
                        height: 112,
                        alignment: pw.Alignment.center,
                        decoration: pw.BoxDecoration(
                          color: PdfColors.white,
                          border: pw.Border.all(
                            color: accent,
                            width: 1.8,
                            style: pw.BorderStyle.dashed,
                          ),
                          borderRadius: pw.BorderRadius.circular(14),
                        ),
                        child: PdfArtLoader.build(s, width: 86, height: 86, colored: true),
                      ),
                    )
                    .toList(),
              ),
            ],
          );
        }
        // First 3 scissor sheets: OPEN START & OPEN END (completely empty ends!)
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: List.generate(
            5,
            (i) => _buildOpenScissorLine(item.shapeKey, i),
          ),
        );

      case PdfWorksheetKind.cuttableCards:
        final cards = item.shapeKey == 'needs'
            ? const [
                _CardSpec('need_eat', 'ACIKTIM', '#FEF3C7', '#D97706'),
                _CardSpec('need_water', 'SU İSTİYORUM', '#E0F2FE', '#0284C7'),
                _CardSpec('need_toilet', 'TUVALET', '#CCFBF1', '#0D9488'),
                _CardSpec('need_sleep', 'UYKUM GELDİ', '#EDE9FE', '#6D28D9'),
                _CardSpec('need_help', 'SARILMAK / SEVGİ', '#FFE4E6', '#E11D48'),
                _CardSpec('need_play', 'OYUN OYNA', '#DCFCE7', '#16A34A'),
              ]
            : const [
                _CardSpec('emo_happy', 'MUTLU', '#FEF9C3', '#CA8A04'),
                _CardSpec('emo_sad', 'ÜZGÜN', '#DBEAFE', '#2563EB'),
                _CardSpec('emo_angry', 'KIZGIN', '#FEE2E2', '#DC2626'),
                _CardSpec('emo_surprised', 'ŞAŞKIN', '#EDE9FE', '#7C3AED'),
                _CardSpec('emo_calm', 'SAKİN', '#D1FAE5', '#059669'),
                _CardSpec('emo_tired', 'YORGUN', '#FFEDD5', '#EA580C'),
              ];
        return pw.GridView(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: cards.map((c) {
            final bg = PdfColor.fromHex(c.bgHex);
            final bd = PdfColor.fromHex(c.borderHex);
            return pw.Container(
              padding: const pw.EdgeInsets.all(12),
              decoration: pw.BoxDecoration(
                color: bg,
                borderRadius: pw.BorderRadius.circular(16),
                border: pw.Border.all(
                  color: bd,
                  width: 2.2,
                  style: pw.BorderStyle.dashed,
                ),
              ),
              child: pw.Column(
                mainAxisAlignment: pw.MainAxisAlignment.center,
                children: [
                  PdfArtLoader.build(c.artKey, width: 118, height: 118, colored: true),
                  pw.SizedBox(height: 10),
                  pw.Container(
                    padding: const pw.EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.white,
                      borderRadius: pw.BorderRadius.circular(10),
                      border: pw.Border.all(color: bd, width: 1.4),
                    ),
                    child: pw.Text(
                      c.label,
                      style: pw.TextStyle(font: bold, fontSize: 15, color: bd),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        );

      case PdfWorksheetKind.dailyRoutineBoard:
        const steps = [
          '1. Sabah Uyanma ve Yüz Yıkama',
          '2. Kahvaltı Yapma',
          '3. Diş Fırçalama',
          '4. Oyun & OtiZeka Dikkat Etkinliği',
          '5. Öğle Yemeği ve Dinlenme',
          '6. Açık Hava / Park Zamanı',
          '7. Akşam Yemeği ve Oyuncakları Toplama',
          '8. Hikaye Okuma ve Uyku Zamanı',
        ];
        final rowColors = [
          '#FEF3C7', '#DCFCE7', '#E0F2FE', '#EDE9FE',
          '#FFEDD5', '#D1FAE5', '#FCE7F3', '#E0E7FF',
        ];
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: steps.asMap().entries.map((e) {
            return pw.Container(
              padding: const pw.EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: pw.BoxDecoration(
                color: PdfColor.fromHex(rowColors[e.key % rowColors.length]),
                borderRadius: pw.BorderRadius.circular(14),
                border: pw.Border.all(color: accent, width: 1.5),
              ),
              child: pw.Row(
                children: [
                  pw.Container(
                    width: 28,
                    height: 28,
                    decoration: pw.BoxDecoration(
                      color: PdfColors.white,
                      borderRadius: pw.BorderRadius.circular(8),
                      border: pw.Border.all(color: accent, width: 2),
                    ),
                  ),
                  pw.SizedBox(width: 14),
                  pw.Expanded(
                    child: pw.Text(e.value, style: pw.TextStyle(font: bold, fontSize: 14)),
                  ),
                  PdfArtLoader.build('star', width: 30, height: 30, colored: true),
                ],
              ),
            );
          }).toList(),
        );

      case PdfWorksheetKind.specialDayPoster:
        final specialImg = PdfArtLoader.buildSpecial(
          item.shapeKey,
          width: 430,
          height: 450,
        );
        return pw.Container(
          padding: const pw.EdgeInsets.all(20),
          decoration: pw.BoxDecoration(
            color: PdfColors.white,
            borderRadius: pw.BorderRadius.circular(22),
            border: pw.Border.all(color: accent, width: 3.5),
          ),
          child: pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
            children: [
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: pw.BoxDecoration(
                  color: pastel,
                  borderRadius: pw.BorderRadius.circular(14),
                  border: pw.Border.all(color: accent, width: 1.6),
                ),
                child: pw.Text(
                  item.extraText ?? item.title,
                  textAlign: pw.TextAlign.center,
                  style: pw.TextStyle(font: bold, fontSize: 22, color: accent),
                ),
              ),
              if (specialImg != null)
                specialImg
              else
                PdfArtLoader.build('star', width: 310, height: 310, colored: true),
              pw.Text(
                'Her çocuk özeldir, birlikte daha güçlüyüz!',
                style: pw.TextStyle(font: bold, fontSize: 15, color: accent),
              ),
            ],
          ),
        );

      case PdfWorksheetKind.rewardChart:
        const days = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
        const goals = [
          'Dişlerimi fırçaladım',
          'Oyuncaklarımı topladım',
          'Dikkat etkinliğimi yaptım',
          'Yemeğimi güzelce yedim',
          'Güzelce uyudum',
        ];
        return pw.Column(
          children: [
            pw.SizedBox(height: 8),
            pw.Table(
              border: pw.TableBorder.all(color: accent, width: 1.4),
              children: [
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: pastel),
                  children: [
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(8),
                      child: pw.Text('Günlük Hedeflerim',
                          style: pw.TextStyle(font: bold, fontSize: 12, color: accent)),
                    ),
                    ...days.map(
                      (d) => pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Center(
                          child: pw.Text(d,
                              style: pw.TextStyle(font: bold, fontSize: 11, color: accent)),
                        ),
                      ),
                    ),
                  ],
                ),
                ...goals.map(
                  (g) => pw.TableRow(
                    children: [
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(10),
                        child: pw.Text(g, style: pw.TextStyle(font: bold, fontSize: 11)),
                      ),
                      ...days.map(
                        (_) => pw.Container(
                          height: 62,
                          alignment: pw.Alignment.center,
                          child: PdfArtLoader.build('star', width: 30, height: 30, dashed: true),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            pw.SizedBox(height: 22),
            pw.Container(
              padding: const pw.EdgeInsets.all(14),
              decoration: pw.BoxDecoration(
                color: PdfColor.fromHex('#FEF3C7'),
                borderRadius: pw.BorderRadius.circular(14),
                border: pw.Border.all(color: PdfColor.fromHex('#F59E0B'), width: 2),
              ),
              child: pw.Row(
                children: [
                  PdfArtLoader.build('star', width: 42, height: 42, colored: true),
                  pw.SizedBox(width: 12),
                  pw.Text(
                    'Haftalık Ödülüm: .....................................................................',
                    style: pw.TextStyle(font: bold, fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        );

      case PdfWorksheetKind.certificate:
        return pw.SizedBox();
    }
  }

  static pw.Widget _buildCertificatePage(
    pw.Font bold,
    pw.Font regular,
    String childName,
  ) {
    final displayName =
        childName.trim().isEmpty ? '........................................' : childName.trim();
    return pw.Container(
      padding: const pw.EdgeInsets.all(24),
      decoration: pw.BoxDecoration(
        borderRadius: pw.BorderRadius.circular(22),
        border: pw.Border.all(color: PdfColor.fromHex('#4F46E5'), width: 5),
        color: PdfColor.fromHex('#F5F3FF'),
      ),
      child: pw.Container(
        padding: const pw.EdgeInsets.all(24),
        decoration: pw.BoxDecoration(
          borderRadius: pw.BorderRadius.circular(16),
          border: pw.Border.all(color: PdfColor.fromHex('#F59E0B'), width: 3),
          color: PdfColors.white,
        ),
        child: pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
          children: [
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                PdfArtLoader.build('star', width: 52, height: 52, colored: true),
                pw.SizedBox(width: 14),
                PdfArtLoader.build('star', width: 72, height: 72, colored: true),
                pw.SizedBox(width: 14),
                PdfArtLoader.build('star', width: 52, height: 52, colored: true),
              ],
            ),
            pw.Text(
              'BAŞARI VE AFERİN SERTİFİKASI',
              textAlign: pw.TextAlign.center,
              style: pw.TextStyle(
                font: bold,
                fontSize: 28,
                color: PdfColor.fromHex('#4338CA'),
                letterSpacing: 1.5,
              ),
            ),
            pw.Text(
              'Sevgili',
              style: pw.TextStyle(font: regular, fontSize: 18, color: PdfColors.grey700),
            ),
            pw.Container(
              padding: const pw.EdgeInsets.symmetric(horizontal: 30, vertical: 14),
              decoration: pw.BoxDecoration(
                color: PdfColor.fromHex('#FEF3C7'),
                borderRadius: pw.BorderRadius.circular(16),
                border: pw.Border.all(color: PdfColor.fromHex('#F59E0B'), width: 2.2),
              ),
              child: pw.Text(
                displayName,
                style: pw.TextStyle(
                  font: bold,
                  fontSize: 32,
                  color: PdfColor.fromHex('#312E81'),
                ),
              ),
            ),
            pw.Text(
              'Gösterdiğin harika çaba, dikkat ve güzel adımların için seni yürekten tebrik ediyoruz!\nHer çocuk özeldir, seninle gurur duyuyoruz!',
              textAlign: pw.TextAlign.center,
              style: pw.TextStyle(
                font: regular,
                fontSize: 15,
                color: PdfColors.grey800,
                lineSpacing: 5,
              ),
            ),
            pw.SizedBox(height: 16),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(
                  children: [
                    pw.Text('Tarih', style: pw.TextStyle(font: bold, fontSize: 12)),
                    pw.SizedBox(height: 16),
                    pw.Text('.... / .... / 202..', style: pw.TextStyle(font: regular, fontSize: 12)),
                  ],
                ),
                pw.Column(
                  children: [
                    pw.Text('Ebeveyn / Öğretmen', style: pw.TextStyle(font: bold, fontSize: 12)),
                    pw.SizedBox(height: 16),
                    pw.Text('............................', style: pw.TextStyle(font: regular, fontSize: 12)),
                  ],
                ),
              ],
            ),
            pw.Text(
              'OtiZeka · www.otizeka.com · @otizeka.app',
              style: pw.TextStyle(font: bold, fontSize: 11, color: PdfColor.fromHex('#4F46E5')),
            ),
          ],
        ),
      ),
    );
  }

  static pw.Widget _buildConceptBody(
    String key,
    PdfColor accent,
    PdfColor pastel,
  ) {
    if (key == 'big_small') {
      const shapes = ['apple', 'cat', 'star', 'fish'];
      return pw.Column(
        mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
        children: shapes.asMap().entries.map((e) {
          final bigFirst = e.key.isEven;
          return pw.Container(
            padding: const pw.EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            decoration: pw.BoxDecoration(
              color: pastel,
              borderRadius: pw.BorderRadius.circular(14),
              border: pw.Border.all(color: accent, width: 1.5),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
              children: [
                PdfArtLoader.build(
                  e.value,
                  width: bigFirst ? 116 : 58,
                  height: bigFirst ? 116 : 58,
                  colored: true,
                ),
                PdfArtLoader.build(
                  e.value,
                  width: bigFirst ? 58 : 116,
                  height: bigFirst ? 58 : 116,
                  colored: true,
                ),
              ],
            ),
          );
        }).toList(),
      );
    }

    if (key == 'many_few') {
      const pairs = [
        [5, 1, 'star'],
        [2, 6, 'apple'],
        [4, 1, 'heart'],
        [1, 5, 'daisy'],
      ];
      return pw.Column(
        mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
        children: pairs.map((row) {
          final leftCount = row[0] as int;
          final rightCount = row[1] as int;
          final sh = row[2] as String;
          return pw.Row(
            children: [
              pw.Expanded(
                child: pw.Container(
                  height: 120,
                  padding: const pw.EdgeInsets.all(10),
                  decoration: pw.BoxDecoration(
                    color: pastel,
                    border: pw.Border.all(color: accent, width: 1.6),
                    borderRadius: pw.BorderRadius.circular(14),
                  ),
                  child: pw.Wrap(
                    alignment: pw.WrapAlignment.center,
                    runAlignment: pw.WrapAlignment.center,
                    spacing: 6,
                    runSpacing: 6,
                    children: List.generate(
                      leftCount,
                      (_) => PdfArtLoader.build(sh, width: 42, height: 42, colored: true),
                    ),
                  ),
                ),
              ),
              pw.SizedBox(width: 18),
              pw.Expanded(
                child: pw.Container(
                  height: 120,
                  padding: const pw.EdgeInsets.all(10),
                  decoration: pw.BoxDecoration(
                    color: pastel,
                    border: pw.Border.all(color: accent, width: 1.6),
                    borderRadius: pw.BorderRadius.circular(14),
                  ),
                  child: pw.Wrap(
                    alignment: pw.WrapAlignment.center,
                    runAlignment: pw.WrapAlignment.center,
                    spacing: 6,
                    runSpacing: 6,
                    children: List.generate(
                      rightCount,
                      (_) => PdfArtLoader.build(sh, width: 42, height: 42, colored: true),
                    ),
                  ),
                ),
              ),
            ],
          );
        }).toList(),
      );
    }

    // long_short (colorful bars!)
    const lengths = [
      [350.0, 140.0, '#3B82F6', '#93C5FD'],
      [130.0, 360.0, '#10B981', '#6EE7B7'],
      [330.0, 155.0, '#F59E0B', '#FCD34D'],
      [150.0, 355.0, '#EC4899', '#F9A8D4'],
    ];
    return pw.Column(
      mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
      children: lengths.map((pair) {
        return pw.Container(
          padding: const pw.EdgeInsets.all(16),
          decoration: pw.BoxDecoration(
            color: pastel,
            borderRadius: pw.BorderRadius.circular(14),
            border: pw.Border.all(color: accent, width: 1.5),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Container(
                width: pair[0] as double,
                height: 28,
                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  borderRadius: pw.BorderRadius.circular(8),
                  border: pw.Border.all(
                    color: PdfColor.fromHex(pair[2] as String),
                    width: 2.8,
                  ),
                ),
              ),
              pw.SizedBox(height: 16),
              pw.Container(
                width: pair[1] as double,
                height: 28,
                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  borderRadius: pw.BorderRadius.circular(8),
                  border: pw.Border.all(
                    color: PdfColor.fromHex(pair[2] as String),
                    width: 2.8,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  static pw.Widget _buildWritingLine(
    String sample,
    pw.Font bold,
    PdfColor accent,
  ) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: pw.BoxDecoration(
        borderRadius: pw.BorderRadius.circular(10),
        border: pw.Border.all(color: accent, width: 1),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            sample,
            style: pw.TextStyle(
              font: bold,
              fontSize: 22,
              color: PdfColors.grey400,
              letterSpacing: 3,
            ),
          ),
          pw.SizedBox(height: 6),
          pw.Divider(color: accent, borderStyle: pw.BorderStyle.dashed),
        ],
      ),
    );
  }

  /// Open-ended scissor cutting line (start and end completely empty!).
  static pw.Widget _buildOpenScissorLine(String kind, int rowIdx) {
    final lineColors = [
      PdfColor.fromHex('#EA580C'),
      PdfColor.fromHex('#0284C7'),
      PdfColor.fromHex('#10B981'),
      PdfColor.fromHex('#8B5CF6'),
      PdfColor.fromHex('#EC4899'),
    ];
    final color = lineColors[rowIdx % lineColors.length];
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(vertical: 14),
      child: pw.CustomPaint(
        size: const PdfPoint(520, 74),
        painter: (PdfGraphics canvas, PdfPoint size) {
          canvas
            ..setStrokeColor(color)
            ..setLineWidth(3.0)
            ..setLineCap(PdfLineCap.round)
            ..setLineDashPattern([10, 7]);
          final midY = size.y / 2;
          const steps = 32;
          for (var i = 0; i <= steps; i++) {
            final t = i / steps;
            final x = t * size.x;
            double y = midY;
            if (kind == 'wave') {
              y = midY + math.sin(t * math.pi * 4) * (size.y * 0.36);
            } else if (kind == 'zigzag') {
              final seg = t * 6;
              final frac = seg - seg.floor();
              final up = seg.floor().isEven;
              final amp = size.y * 0.36;
              y = up ? (midY - amp + 2 * amp * frac) : (midY + amp - 2 * amp * frac);
            }
            if (i == 0) {
              canvas.moveTo(x, y);
            } else {
              canvas.lineTo(x, y);
            }
          }
          canvas.strokePath();
        },
      ),
    );
  }

  static pw.Widget _buildTraceLineRow(
    String kind,
    int rowIdx,
    PdfColor accent,
  ) {
    const startShapes = ['bee', 'cat', 'fish', 'butterfly', 'bird', 'turtle'];
    const endShapes = ['daisy', 'apple', 'star', 'tulip', 'carrot', 'heart'];
    return pw.Row(
      children: [
        PdfArtLoader.build(
          startShapes[rowIdx % startShapes.length],
          width: 54,
          height: 54,
          colored: true,
        ),
        pw.SizedBox(width: 10),
        pw.Expanded(
          child: pw.CustomPaint(
            size: const PdfPoint(370, 64),
            painter: (PdfGraphics canvas, PdfPoint size) {
              canvas
                ..setStrokeColor(accent)
                ..setLineWidth(2.8)
                ..setLineDashPattern([8, 6]);
              final midY = size.y / 2;
              const steps = 28;
              for (var i = 0; i <= steps; i++) {
                final t = i / steps;
                final x = t * size.x;
                double y = midY;
                if (kind == 'wave') {
                  y = midY + math.sin(t * math.pi * 4) * (size.y * 0.34);
                } else if (kind == 'zigzag') {
                  final seg = t * 6;
                  final frac = seg - seg.floor();
                  final up = seg.floor().isEven;
                  final amp = size.y * 0.34;
                  y = up ? (midY - amp + 2 * amp * frac) : (midY + amp - 2 * amp * frac);
                }
                if (i == 0) {
                  canvas.moveTo(x, y);
                } else {
                  canvas.lineTo(x, y);
                }
              }
              canvas.strokePath();
            },
          ),
        ),
        pw.SizedBox(width: 10),
        PdfArtLoader.build(
          endShapes[rowIdx % endShapes.length],
          width: 54,
          height: 54,
          colored: true,
        ),
      ],
    );
  }
}

class _CardSpec {
  final String artKey;
  final String label;
  final String bgHex;
  final String borderHex;
  const _CardSpec(this.artKey, this.label, this.bgHex, this.borderHex);
}
