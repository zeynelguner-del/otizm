import 'dart:math' as math;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Crisp, thick-outline, autism-friendly vector art renderer for A4 PDF worksheets.
/// Supports 3 modes:
/// - solid bold outline (Boyama Çalışmaları)
/// - dashed trace outline (Kesik Çizgi Tamamlama)
/// - solid dark silhouette fill (Gölge Eşleştirme)
class PdfVectorShapes {
  static pw.Widget drawShape(
    String shapeKey, {
    double width = 320,
    double height = 320,
    bool dashed = false,
    bool filledShadow = false,
  }) {
    return pw.CustomPaint(
      size: PdfPoint(width, height),
      painter: (PdfGraphics canvas, PdfPoint size) {
        canvas.saveContext();
        final strokeColor =
            filledShadow ? PdfColors.grey900 : (dashed ? PdfColors.grey700 : PdfColors.black);
        canvas
          ..setStrokeColor(strokeColor)
          ..setFillColor(PdfColors.grey900)
          ..setLineWidth(dashed ? 2.8 : 3.4)
          ..setLineCap(PdfLineCap.round)
          ..setLineJoin(PdfLineJoin.round);
        if (dashed) {
          canvas.setLineDashPattern([8, 6]);
        }

        final w = size.x;
        final h = size.y;
        final cx = w / 2;
        final cy = h / 2;
        final r = math.min(w, h) * 0.38;

        void commit() {
          if (filledShadow) {
            canvas.fillAndStrokePath();
          } else {
            canvas.strokePath();
          }
        }

        switch (shapeKey) {
          // ==================== ANIMALS ====================
          case 'cat':
            // Head
            canvas.drawEllipse(cx, cy - r * 0.08, r * 0.72, r * 0.65);
            commit();
            // Left ear
            canvas
              ..moveTo(cx - r * 0.62, cy + r * 0.28)
              ..lineTo(cx - r * 0.52, cy + r * 0.92)
              ..lineTo(cx - r * 0.12, cy + r * 0.50)
              ..closePath();
            commit();
            // Right ear
            canvas
              ..moveTo(cx + r * 0.62, cy + r * 0.28)
              ..lineTo(cx + r * 0.52, cy + r * 0.92)
              ..lineTo(cx + r * 0.12, cy + r * 0.50)
              ..closePath();
            commit();
            if (!filledShadow) {
              // Eyes
              canvas.drawEllipse(cx - r * 0.26, cy + r * 0.05, r * 0.09, r * 0.11);
              canvas.strokePath();
              canvas.drawEllipse(cx + r * 0.26, cy + r * 0.05, r * 0.09, r * 0.11);
              canvas.strokePath();
              // Nose triangle
              canvas
                ..moveTo(cx - r * 0.10, cy - r * 0.12)
                ..lineTo(cx + r * 0.10, cy - r * 0.12)
                ..lineTo(cx, cy - r * 0.24)
                ..closePath();
              canvas.strokePath();
              // Whiskers
              canvas
                ..moveTo(cx - r * 0.45, cy - r * 0.12)
                ..lineTo(cx - r * 0.95, cy - r * 0.05)
                ..moveTo(cx - r * 0.45, cy - r * 0.24)
                ..lineTo(cx - r * 0.95, cy - r * 0.28)
                ..moveTo(cx + r * 0.45, cy - r * 0.12)
                ..lineTo(cx + r * 0.95, cy - r * 0.05)
                ..moveTo(cx + r * 0.45, cy - r * 0.24)
                ..lineTo(cx + r * 0.95, cy - r * 0.28);
              canvas.strokePath();
            }
            break;

          case 'dog':
            // Head
            canvas.drawEllipse(cx, cy, r * 0.68, r * 0.68);
            commit();
            // Floppy ears
            canvas.drawEllipse(cx - r * 0.72, cy - r * 0.08, r * 0.24, r * 0.52);
            commit();
            canvas.drawEllipse(cx + r * 0.72, cy - r * 0.08, r * 0.24, r * 0.52);
            commit();
            if (!filledShadow) {
              canvas.drawEllipse(cx - r * 0.24, cy + r * 0.15, r * 0.09, r * 0.11);
              canvas.strokePath();
              canvas.drawEllipse(cx + r * 0.24, cy + r * 0.15, r * 0.09, r * 0.11);
              canvas.strokePath();
              canvas.drawEllipse(cx, cy - r * 0.12, r * 0.16, r * 0.12);
              canvas.strokePath();
              // Smile
              canvas
                ..moveTo(cx, cy - r * 0.24)
                ..lineTo(cx, cy - r * 0.38)
                ..moveTo(cx - r * 0.18, cy - r * 0.36)
                ..lineTo(cx, cy - r * 0.42)
                ..lineTo(cx + r * 0.18, cy - r * 0.36);
              canvas.strokePath();
            }
            break;

          case 'butterfly':
            // Upper wings
            canvas.drawEllipse(cx - r * 0.52, cy + r * 0.28, r * 0.46, r * 0.38);
            commit();
            canvas.drawEllipse(cx + r * 0.52, cy + r * 0.28, r * 0.46, r * 0.38);
            commit();
            // Lower wings
            canvas.drawEllipse(cx - r * 0.40, cy - r * 0.32, r * 0.34, r * 0.30);
            commit();
            canvas.drawEllipse(cx + r * 0.40, cy - r * 0.32, r * 0.34, r * 0.30);
            commit();
            // Body
            canvas.drawEllipse(cx, cy, r * 0.13, r * 0.65);
            commit();
            // Antennae
            canvas
              ..moveTo(cx - r * 0.06, cy + r * 0.62)
              ..lineTo(cx - r * 0.26, cy + r * 0.94)
              ..moveTo(cx + r * 0.06, cy + r * 0.62)
              ..lineTo(cx + r * 0.26, cy + r * 0.94);
            canvas.strokePath();
            break;

          case 'fish':
            // Body
            canvas.drawEllipse(cx - r * 0.12, cy, r * 0.72, r * 0.48);
            commit();
            // Tail
            canvas
              ..moveTo(cx + r * 0.55, cy)
              ..lineTo(cx + r * 1.02, cy + r * 0.42)
              ..lineTo(cx + r * 1.02, cy - r * 0.42)
              ..closePath();
            commit();
            // Top fin
            canvas
              ..moveTo(cx - r * 0.25, cy + r * 0.46)
              ..lineTo(cx + r * 0.05, cy + r * 0.78)
              ..lineTo(cx + r * 0.25, cy + r * 0.42)
              ..closePath();
            commit();
            if (!filledShadow) {
              canvas.drawEllipse(cx - r * 0.48, cy + r * 0.10, r * 0.09, r * 0.09);
              canvas.strokePath();
              // Scale stripes
              canvas
                ..moveTo(cx - r * 0.18, cy + r * 0.42)
                ..lineTo(cx - r * 0.18, cy - r * 0.42)
                ..moveTo(cx + r * 0.14, cy + r * 0.38)
                ..lineTo(cx + r * 0.14, cy - r * 0.38);
              canvas.strokePath();
            }
            break;

          case 'bird':
            // Body
            canvas.drawEllipse(cx, cy - r * 0.12, r * 0.62, r * 0.45);
            commit();
            // Head
            canvas.drawEllipse(cx - r * 0.48, cy + r * 0.36, r * 0.32, r * 0.32);
            commit();
            // Beak
            canvas
              ..moveTo(cx - r * 0.78, cy + r * 0.42)
              ..lineTo(cx - r * 1.05, cy + r * 0.32)
              ..lineTo(cx - r * 0.78, cy + r * 0.22)
              ..closePath();
            commit();
            // Tail
            canvas
              ..moveTo(cx + r * 0.58, cy - r * 0.05)
              ..lineTo(cx + r * 0.98, cy + r * 0.24)
              ..lineTo(cx + r * 0.88, cy - r * 0.25)
              ..closePath();
            commit();
            if (!filledShadow) {
              canvas.drawEllipse(cx + r * 0.05, cy - r * 0.10, r * 0.34, r * 0.20);
              canvas.strokePath();
              canvas.drawEllipse(cx - r * 0.54, cy + r * 0.42, r * 0.06, r * 0.06);
              canvas.strokePath();
            }
            break;

          case 'turtle':
            // Shell
            canvas.drawEllipse(cx, cy + r * 0.05, r * 0.68, r * 0.52);
            commit();
            // Head
            canvas.drawEllipse(cx + r * 0.82, cy + r * 0.08, r * 0.24, r * 0.22);
            commit();
            // Feet
            canvas.drawEllipse(cx - r * 0.40, cy - r * 0.52, r * 0.18, r * 0.14);
            commit();
            canvas.drawEllipse(cx + r * 0.36, cy - r * 0.52, r * 0.18, r * 0.14);
            commit();
            if (!filledShadow) {
              canvas.drawEllipse(cx, cy + r * 0.08, r * 0.32, r * 0.24);
              canvas.strokePath();
              canvas.drawEllipse(cx + r * 0.88, cy + r * 0.14, r * 0.05, r * 0.05);
              canvas.strokePath();
            }
            break;

          case 'bee':
            // Wings
            canvas.drawEllipse(cx - r * 0.14, cy + r * 0.52, r * 0.26, r * 0.32);
            commit();
            canvas.drawEllipse(cx + r * 0.22, cy + r * 0.52, r * 0.26, r * 0.32);
            commit();
            // Body
            canvas.drawEllipse(cx, cy - r * 0.05, r * 0.72, r * 0.46);
            commit();
            if (!filledShadow) {
              canvas
                ..moveTo(cx - r * 0.20, cy + r * 0.40)
                ..lineTo(cx - r * 0.20, cy - r * 0.50)
                ..moveTo(cx + r * 0.12, cy + r * 0.40)
                ..lineTo(cx + r * 0.12, cy - r * 0.50)
                ..moveTo(cx + r * 0.42, cy + r * 0.30)
                ..lineTo(cx + r * 0.42, cy - r * 0.40);
              canvas.strokePath();
              canvas.drawEllipse(cx - r * 0.46, cy + r * 0.05, r * 0.07, r * 0.07);
              canvas.strokePath();
            }
            break;

          case 'elephant':
            // Big ears
            canvas.drawEllipse(cx - r * 0.66, cy + r * 0.08, r * 0.36, r * 0.54);
            commit();
            canvas.drawEllipse(cx + r * 0.66, cy + r * 0.08, r * 0.36, r * 0.54);
            commit();
            // Head
            canvas.drawEllipse(cx, cy + r * 0.12, r * 0.56, r * 0.52);
            commit();
            // Trunk
            canvas.drawRect(cx - r * 0.14, cy - r * 0.82, r * 0.28, r * 0.62);
            commit();
            if (!filledShadow) {
              canvas.drawEllipse(cx - r * 0.22, cy + r * 0.22, r * 0.07, r * 0.07);
              canvas.strokePath();
              canvas.drawEllipse(cx + r * 0.22, cy + r * 0.22, r * 0.07, r * 0.07);
              canvas.strokePath();
            }
            break;

          // ==================== FLOWERS ====================
          case 'daisy':
          case 'sunflower':
          case 'rose':
            final petals = shapeKey == 'sunflower' ? 10 : 8;
            for (var i = 0; i < petals; i++) {
              final ang = (2 * math.pi * i) / petals;
              final px = cx + math.cos(ang) * r * 0.56;
              final py = (cy + r * 0.18) + math.sin(ang) * r * 0.56;
              canvas.drawEllipse(px, py, r * 0.24, r * 0.24);
              commit();
            }
            canvas.drawEllipse(cx, cy + r * 0.18, r * 0.34, r * 0.34);
            commit();
            // Stem + leaf
            canvas
              ..moveTo(cx, cy - r * 0.18)
              ..lineTo(cx, cy - r * 0.98);
            canvas.strokePath();
            canvas.drawEllipse(cx + r * 0.28, cy - r * 0.68, r * 0.26, r * 0.13);
            commit();
            break;

          case 'tulip':
            // Cup
            canvas
              ..moveTo(cx - r * 0.52, cy + r * 0.68)
              ..lineTo(cx - r * 0.52, cy + r * 0.08)
              ..curveTo(cx - r * 0.52, cy - r * 0.35, cx + r * 0.52, cy - r * 0.35, cx + r * 0.52, cy + r * 0.08)
              ..lineTo(cx + r * 0.52, cy + r * 0.68)
              ..lineTo(cx + r * 0.24, cy + r * 0.38)
              ..lineTo(cx, cy + r * 0.72)
              ..lineTo(cx - r * 0.24, cy + r * 0.38)
              ..closePath();
            commit();
            canvas
              ..moveTo(cx, cy - r * 0.26)
              ..lineTo(cx, cy - r * 0.96);
            canvas.strokePath();
            canvas.drawEllipse(cx - r * 0.28, cy - r * 0.66, r * 0.26, r * 0.12);
            commit();
            break;

          case 'clover':
            for (var i = 0; i < 4; i++) {
              final ang = (math.pi / 4) + (math.pi / 2) * i;
              final px = cx + math.cos(ang) * r * 0.42;
              final py = (cy + r * 0.15) + math.sin(ang) * r * 0.42;
              canvas.drawEllipse(px, py, r * 0.34, r * 0.34);
              commit();
            }
            canvas
              ..moveTo(cx, cy - r * 0.22)
              ..lineTo(cx, cy - r * 0.96);
            canvas.strokePath();
            break;

          case 'potflower':
            // Pot trapezoid
            canvas
              ..moveTo(cx - r * 0.46, cy - r * 0.22)
              ..lineTo(cx + r * 0.46, cy - r * 0.22)
              ..lineTo(cx + r * 0.32, cy - r * 0.92)
              ..lineTo(cx - r * 0.32, cy - r * 0.92)
              ..closePath();
            commit();
            // Stem + flower on top
            canvas
              ..moveTo(cx, cy - r * 0.22)
              ..lineTo(cx, cy + r * 0.36);
            canvas.strokePath();
            for (var i = 0; i < 6; i++) {
              final ang = (2 * math.pi * i) / 6;
              canvas.drawEllipse(
                cx + math.cos(ang) * r * 0.34,
                cy + r * 0.56 + math.sin(ang) * r * 0.34,
                r * 0.18,
                r * 0.18,
              );
              commit();
            }
            canvas.drawEllipse(cx, cy + r * 0.56, r * 0.20, r * 0.20);
            commit();
            break;

          // ==================== FRUITS ====================
          case 'apple':
            canvas.drawEllipse(cx - r * 0.20, cy - r * 0.08, r * 0.52, r * 0.62);
            commit();
            canvas.drawEllipse(cx + r * 0.20, cy - r * 0.08, r * 0.52, r * 0.62);
            commit();
            canvas
              ..moveTo(cx, cy + r * 0.48)
              ..lineTo(cx + r * 0.08, cy + r * 0.88);
            canvas.strokePath();
            canvas.drawEllipse(cx + r * 0.30, cy + r * 0.72, r * 0.24, r * 0.12);
            commit();
            break;

          case 'banana':
            canvas
              ..moveTo(cx - r * 0.68, cy - r * 0.42)
              ..curveTo(cx - r * 0.10, cy - r * 0.85, cx + r * 0.78, cy - r * 0.15, cx + r * 0.62, cy + r * 0.74)
              ..curveTo(cx + r * 0.35, cy + r * 0.10, cx - r * 0.20, cy - r * 0.30, cx - r * 0.68, cy - r * 0.42)
              ..closePath();
            commit();
            break;

          case 'strawberry':
            canvas
              ..moveTo(cx, cy - r * 0.84)
              ..curveTo(cx - r * 0.85, cy - r * 0.10, cx - r * 0.72, cy + r * 0.66, cx, cy + r * 0.56)
              ..curveTo(cx + r * 0.72, cy + r * 0.66, cx + r * 0.85, cy - r * 0.10, cx, cy - r * 0.84)
              ..closePath();
            commit();
            // Crown leaves
            canvas
              ..moveTo(cx - r * 0.38, cy + r * 0.60)
              ..lineTo(cx, cy + r * 0.90)
              ..lineTo(cx + r * 0.38, cy + r * 0.60);
            canvas.strokePath();
            if (!filledShadow) {
              for (final pt in [
                [-0.25, 0.18], [0.25, 0.18], [0.0, 0.0],
                [-0.22, -0.22], [0.22, -0.22], [0.0, -0.45],
              ]) {
                canvas.drawEllipse(cx + r * pt[0], cy + r * pt[1], r * 0.04, r * 0.06);
                canvas.strokePath();
              }
            }
            break;

          case 'pear':
            canvas.drawEllipse(cx, cy - r * 0.24, r * 0.56, r * 0.54);
            commit();
            canvas.drawEllipse(cx, cy + r * 0.34, r * 0.34, r * 0.36);
            commit();
            canvas
              ..moveTo(cx, cy + r * 0.70)
              ..lineTo(cx + r * 0.08, cy + r * 0.96);
            canvas.strokePath();
            break;

          case 'grapes':
            final rows = [
              [-0.36, 0.36], [0.0, 0.36], [0.36, 0.36],
              [-0.18, 0.04], [0.18, 0.04],
              [0.0, -0.28], [0.0, -0.60],
            ];
            for (final pt in rows) {
              canvas.drawEllipse(cx + r * pt[0], cy + r * pt[1], r * 0.20, r * 0.20);
              commit();
            }
            canvas
              ..moveTo(cx, cy + r * 0.56)
              ..lineTo(cx, cy + r * 0.92);
            canvas.strokePath();
            break;

          case 'cherry':
            canvas.drawEllipse(cx - r * 0.42, cy - r * 0.42, r * 0.34, r * 0.34);
            commit();
            canvas.drawEllipse(cx + r * 0.42, cy - r * 0.42, r * 0.34, r * 0.34);
            commit();
            canvas
              ..moveTo(cx - r * 0.42, cy - r * 0.08)
              ..lineTo(cx, cy + r * 0.78)
              ..lineTo(cx + r * 0.42, cy - r * 0.08);
            canvas.strokePath();
            canvas.drawEllipse(cx + r * 0.24, cy + r * 0.68, r * 0.24, r * 0.12);
            commit();
            break;

          case 'watermelon':
            // Slice triangle + arc
            canvas
              ..moveTo(cx - r * 0.82, cy - r * 0.25)
              ..lineTo(cx + r * 0.82, cy - r * 0.25)
              ..lineTo(cx, cy + r * 0.76)
              ..closePath();
            commit();
            if (!filledShadow) {
              canvas
                ..moveTo(cx - r * 0.74, cy - r * 0.12)
                ..lineTo(cx + r * 0.74, cy - r * 0.12);
              canvas.strokePath();
              for (final pt in [[-0.24, 0.06], [0.0, 0.12], [0.24, 0.06], [0.0, 0.38]]) {
                canvas.drawEllipse(cx + r * pt[0], cy + r * pt[1], r * 0.04, r * 0.07);
                canvas.strokePath();
              }
            }
            break;

          case 'orange':
          case 'tomato':
            canvas.drawEllipse(cx, cy - r * 0.06, r * 0.68, r * 0.64);
            commit();
            canvas
              ..moveTo(cx, cy + r * 0.58)
              ..lineTo(cx, cy + r * 0.88);
            canvas.strokePath();
            canvas.drawEllipse(cx + r * 0.24, cy + r * 0.74, r * 0.24, r * 0.12);
            commit();
            break;

          // ==================== VEGETABLES ====================
          case 'carrot':
            canvas
              ..moveTo(cx - r * 0.38, cy + r * 0.46)
              ..lineTo(cx + r * 0.38, cy + r * 0.46)
              ..lineTo(cx, cy - r * 0.88)
              ..closePath();
            commit();
            // Leafy top
            canvas
              ..moveTo(cx, cy + r * 0.46)
              ..lineTo(cx - r * 0.28, cy + r * 0.92)
              ..moveTo(cx, cy + r * 0.46)
              ..lineTo(cx, cy + r * 0.96)
              ..moveTo(cx, cy + r * 0.46)
              ..lineTo(cx + r * 0.28, cy + r * 0.92);
            canvas.strokePath();
            break;

          case 'corn':
            canvas.drawEllipse(cx, cy + r * 0.08, r * 0.38, r * 0.74);
            commit();
            // Husks
            canvas
              ..moveTo(cx - r * 0.38, cy - r * 0.62)
              ..lineTo(cx - r * 0.64, cy + r * 0.18)
              ..lineTo(cx - r * 0.24, cy - r * 0.45)
              ..moveTo(cx + r * 0.38, cy - r * 0.62)
              ..lineTo(cx + r * 0.64, cy + r * 0.18)
              ..lineTo(cx + r * 0.24, cy - r * 0.45);
            canvas.strokePath();
            break;

          case 'broccoli':
            canvas.drawRect(cx - r * 0.20, cy - r * 0.82, r * 0.40, r * 0.68);
            commit();
            for (final pt in [[-0.42, 0.18], [0.0, 0.38], [0.42, 0.18], [-0.22, 0.42], [0.22, 0.42]]) {
              canvas.drawEllipse(cx + r * pt[0], cy + r * pt[1], r * 0.28, r * 0.26);
              commit();
            }
            break;

          case 'pepper':
          case 'eggplant':
            canvas.drawEllipse(cx, cy - r * 0.12, r * 0.46, r * 0.68);
            commit();
            canvas
              ..moveTo(cx - r * 0.24, cy + r * 0.54)
              ..lineTo(cx, cy + r * 0.92)
              ..lineTo(cx + r * 0.24, cy + r * 0.54);
            canvas.strokePath();
            break;

          case 'pumpkin':
            canvas.drawEllipse(cx - r * 0.34, cy - r * 0.08, r * 0.42, r * 0.58);
            commit();
            canvas.drawEllipse(cx + r * 0.34, cy - r * 0.08, r * 0.42, r * 0.58);
            commit();
            canvas.drawEllipse(cx, cy - r * 0.08, r * 0.40, r * 0.62);
            commit();
            canvas.drawRect(cx - r * 0.08, cy + r * 0.52, r * 0.16, r * 0.30);
            commit();
            break;

          case 'pea':
            canvas.drawEllipse(cx, cy, r * 0.84, r * 0.34);
            commit();
            if (!filledShadow) {
              for (final dx in [-0.46, -0.15, 0.15, 0.46]) {
                canvas.drawEllipse(cx + r * dx, cy, r * 0.15, r * 0.15);
                canvas.strokePath();
              }
            }
            break;

          // ==================== BASIC GEOMETRIC / STAR / HEART ====================
          case 'star':
            for (var i = 0; i < 10; i++) {
              final rad = i.isEven ? r * 0.88 : r * 0.38;
              final ang = (math.pi / 2) + (i * math.pi / 5);
              final x = cx + math.cos(ang) * rad;
              final y = cy + math.sin(ang) * rad;
              if (i == 0) {
                canvas.moveTo(x, y);
              } else {
                canvas.lineTo(x, y);
              }
            }
            canvas.closePath();
            commit();
            break;

          case 'heart':
            canvas
              ..moveTo(cx, cy - r * 0.72)
              ..curveTo(cx - r * 0.95, cy - r * 0.05, cx - r * 0.85, cy + r * 0.82, cx, cy + r * 0.36)
              ..curveTo(cx + r * 0.85, cy + r * 0.82, cx + r * 0.95, cy - r * 0.05, cx, cy - r * 0.72)
              ..closePath();
            commit();
            break;

          default:
            canvas.drawEllipse(cx, cy, r * 0.70, r * 0.70);
            commit();
        }
        canvas.restoreContext();
      },
    );
  }
}
