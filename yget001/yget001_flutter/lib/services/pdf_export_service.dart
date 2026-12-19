import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:yget001_client/yget001_client.dart';

import '../widgets/glass/heritage_badges.dart';

/// Generates an official PDF heritage brief from a `PlaceExportDto`.
/// Every claim retains its cited source, date, and verification note.
class PdfExportService {
  PdfExportService._();

  static Future<void> exportAndPreview(PlaceExportDto export) async {
    final doc = pw.Document();
    final dateFmt = DateFormat('yyyy-MM-dd HH:mm');
    final generated = dateFmt.format(export.generatedAt.toLocal());

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          pw.Header(
            level: 0,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'FOOTSTEPS OF TIME — HERITAGE AUTHORITY SUMMARY',
                  style: pw.TextStyle(
                    fontSize: 10,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.grey700,
                  ),
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  export.place.name,
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  '${export.place.areaName} • Era: ${export.place.era} (${export.place.yearBuiltLabel}) • Generated: $generated',
                  style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 12),
          pw.Text('Condition Record', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 4),
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey400),
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'Status: ${export.conditionRecord != null ? HeritageLabels.conditionText(export.conditionRecord!.status) : "Unknown"}',
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                ),
                pw.SizedBox(height: 4),
                pw.Text(export.conditionRecord?.summary ?? 'No cited condition record.'),
                pw.SizedBox(height: 4),
                pw.Text(
                  'Source: ${export.conditionRecord?.sourceName ?? "None"} (${export.conditionRecord?.assessedDate ?? "Unassessed"})',
                  style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 16),
          pw.Text('Prevention Measures Checklist (${export.preventionMeasures.length})',
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          ...export.preventionMeasures.map(
            (m) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 6),
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey300),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    '${m.title}  [${m.priority.name.toUpperCase()} • ${m.status.name}]',
                    style: pw.TextStyle(fontSize: 10.5, fontWeight: pw.FontWeight.bold),
                  ),
                  pw.Text(m.description, style: const pw.TextStyle(fontSize: 9.5)),
                  pw.Text(
                    'Dept: ${m.responsibleDepartment} | Source: ${m.sourceName} | Review: ${m.reviewState.name}',
                    style: const pw.TextStyle(fontSize: 8.5, color: PdfColors.grey700),
                  ),
                ],
              ),
            ),
          ),
          pw.SizedBox(height: 16),
          pw.Text('Citizen Damage Reports (${export.reports.length})',
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          if (export.reports.isEmpty)
            pw.Text('No citizen damage reports logged yet.', style: const pw.TextStyle(fontSize: 10))
          else
            ...export.reports.map(
              (r) => pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 4),
                child: pw.Text(
                  '• [${HeritageLabels.reportStatusText(r.status)}] ${HeritageLabels.damageCategoryText(r.category)}: ${r.description}',
                  style: const pw.TextStyle(fontSize: 9.5),
                ),
              ),
            ),
          pw.SizedBox(height: 16),
          pw.Text('Sourced Historical Assets (${export.assets.length})',
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          ...export.assets.map(
            (a) => pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 4),
              child: pw.Text(
                '• (${a.yearLabel}) ${a.title} — ${HeritageLabels.assetBadgeText(a.assetBadge)}. ${a.attributionText}',
                style: const pw.TextStyle(fontSize: 8.8),
              ),
            ),
          ),
          pw.SizedBox(height: 18),
          pw.Divider(),
          pw.Text(
            export.disclaimer,
            style: const pw.TextStyle(fontSize: 8.5, color: PdfColors.grey700),
          ),
        ],
      ),
    );

    final Uint8List bytes = await doc.save();
    await Printing.layoutPdf(
      name: 'footsteps_${export.place.slug}_summary.pdf',
      onLayout: (_) async => bytes,
    );
  }
}
