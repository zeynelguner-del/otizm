import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

import 'pdf_catalog.dart';
import 'pdf_generator.dart';

class PdfActivitiesBody extends StatelessWidget {
  const PdfActivitiesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      physics: const BouncingScrollPhysics(),
      children: [
        // Hero Banner
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF4F46E5).withOpacity(0.25),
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
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.picture_as_pdf_rounded,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Yazdırılabilir A4 PDF Kütüphanesi',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 16.5,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Evde yazdırın veya WhatsApp\'tan kırtasiyeye tek tıkla gönderin! 9 kategori, 150+ çalışma sayfası.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // 9 Category Cards
        ...PdfCatalog.categories.map((cat) {
          final count = PdfCatalog.itemsFor(cat.id).length;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              borderRadius: BorderRadius.circular(22),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => _PdfCategoryListPage(category: cat),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: cat.gradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: cat.gradient.first.withOpacity(0.24),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.24),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(cat.icon, color: Colors.white, size: 28),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            cat.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            cat.subtitle,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.92),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.24),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '$count PDF',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 11.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _PdfCategoryListPage extends StatefulWidget {
  final PdfCategoryMeta category;
  const _PdfCategoryListPage({required this.category});

  @override
  State<_PdfCategoryListPage> createState() => _PdfCategoryListPageState();
}

class _PdfCategoryListPageState extends State<_PdfCategoryListPage> {
  PdfSubGroup _selectedSub = PdfSubGroup.all;
  final TextEditingController _childNameCtrl = TextEditingController();

  @override
  void dispose() {
    _childNameCtrl.dispose();
    super.dispose();
  }

  List<PdfSubGroup> get _subGroups {
    if (widget.category.id == PdfCategoryId.coloring) {
      return const [
        PdfSubGroup.all,
        PdfSubGroup.letters,
        PdfSubGroup.numbers,
        PdfSubGroup.animals,
        PdfSubGroup.flowers,
        PdfSubGroup.fruits,
        PdfSubGroup.vegetables,
      ];
    }
    if (widget.category.id == PdfCategoryId.dashedTrace) {
      return const [
        PdfSubGroup.all,
        PdfSubGroup.basicLines,
        PdfSubGroup.letters,
        PdfSubGroup.numbers,
        PdfSubGroup.animals,
        PdfSubGroup.flowers,
        PdfSubGroup.fruits,
        PdfSubGroup.vegetables,
      ];
    }
    return const [PdfSubGroup.all];
  }

  void _openPdfPreview(String title, List<PdfWorksheetItem> items) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _PdfPreviewScreen(
          title: title,
          items: items,
          accentColor: widget.category.gradient.first,
          childName: _childNameCtrl.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.category.gradient.first;
    final items = PdfCatalog.itemsFor(
      widget.category.id,
      subGroup: _selectedSub,
    );
    final isCertCategory =
        widget.category.id == PdfCategoryId.certificateReward;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: color),
        title: Text(
          widget.category.title,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w900,
            fontSize: 17,
          ),
        ),
        actions: [
          if (items.length > 1 && items.length <= 15)
            TextButton.icon(
              onPressed: () => _openPdfPreview(
                '${widget.category.title} (${items.length} Sayfa)',
                items,
              ),
              icon: Icon(Icons.library_books_rounded, color: color, size: 18),
              label: Text(
                'Toplu PDF',
                style: TextStyle(color: color, fontWeight: FontWeight.w800),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          if (widget.category.hasSubGroups)
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _subGroups.map((sg) {
                    final sel = sg == _selectedSub;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(
                          sg.label,
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: sel ? Colors.white : const Color(0xFF374151),
                          ),
                        ),
                        selected: sel,
                        selectedColor: color,
                        backgroundColor: const Color(0xFFF1F5F9),
                        onSelected: (_) => setState(() => _selectedSub = sg),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          if (isCertCategory)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: TextField(
                controller: _childNameCtrl,
                decoration: InputDecoration(
                  labelText: 'Çocuğunuzun Adı (Sertifikaya yazılır)',
                  hintText: 'Örn: Almina, Ali, Zeynep...',
                  prefixIcon: Icon(Icons.child_care_rounded, color: color),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          if (items.length > 1 && _selectedSub != PdfSubGroup.all)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 2),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    final pack = items.take(12).toList();
                    _openPdfPreview(
                      '${_selectedSub.label} Paketi (${pack.length} Sayfa)',
                      pack,
                    );
                  },
                  icon: Icon(Icons.download_for_offline_rounded, color: color),
                  label: Text(
                    '${_selectedSub.label} Toplu PDF Oluştur (${items.length > 12 ? "İlk 12" : items.length} Sayfa)',
                    style: TextStyle(color: color, fontWeight: FontWeight.w800),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: color, width: 1.5),
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              itemCount: items.length,
              itemBuilder: (context, i) {
                final item = items[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  elevation: 0,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    leading: Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.picture_as_pdf_rounded,
                        color: color,
                        size: 24,
                      ),
                    ),
                    title: Text(
                      item.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 14.5,
                        color: Color(0xFF111827),
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(
                        item.instruction,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6B7280),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'A4 Aç',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    onTap: () => _openPdfPreview(item.title, [item]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PdfPreviewScreen extends StatelessWidget {
  final String title;
  final List<PdfWorksheetItem> items;
  final Color accentColor;
  final String childName;

  const _PdfPreviewScreen({
    required this.title,
    required this.items,
    required this.accentColor,
    required this.childName,
  });

  @override
  Widget build(BuildContext context) {
    final safeFileName = title
        .replaceAll(RegExp(r'[^a-zA-Z0-9_\-ğüşöçıİĞÜŞÖÇ ]'), '')
        .trim()
        .replaceAll(' ', '_');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: accentColor),
        title: Text(
          title,
          style: TextStyle(
            color: accentColor,
            fontWeight: FontWeight.w900,
            fontSize: 15.5,
          ),
        ),
      ),
      body: PdfPreview(
        pdfFileName: 'OtiZeka_$safeFileName.pdf',
        initialPageFormat: PdfPageFormat.a4,
        canChangePageFormat: false,
        canChangeOrientation: false,
        canDebug: false,
        allowPrinting: true,
        allowSharing: true,
        loadingWidget: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 12),
              Text(
                'A4 PDF hazırlanıyor...',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
        build: (format) => PdfWorksheetGenerator.generatePdf(
          items,
          childName: childName,
        ),
      ),
    );
  }
}
