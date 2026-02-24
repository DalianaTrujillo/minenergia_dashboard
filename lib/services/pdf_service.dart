import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PdfService {
  static Future<Uint8List> generateDailyLogPdf({
    required String processedQueries,
    required String resolvedAlerts,
    required String newUsers,
    required String failedLogins,
    required String observations,
  }) async {
    final pdf = pw.Document();

    // Define colors matching MinEnergía theme
    final primaryBlue = PdfColor.fromHex('#003876');
    final accentYellow = PdfColor.fromHex('#FDC82F');

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [
            // Header
            pw.Header(
              level: 0,
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Ministerio de Minas y Energía',
                        style: pw.TextStyle(
                          color: primaryBlue,
                          fontSize: 24,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        'Reporte de Constancia Diaria',
                        style: pw.TextStyle(
                          color: primaryBlue,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  pw.Container(
                    width: 50,
                    height: 50,
                    decoration: pw.BoxDecoration(
                      color: accentYellow,
                      shape: pw.BoxShape.circle,
                    ),
                    child: pw.Center(
                      child: pw.Text('MME', style: pw.TextStyle(color: PdfColors.white, fontWeight: pw.FontWeight.bold)),
                    ),
                  )
                ],
              ),
            ),
            pw.Divider(color: primaryBlue, thickness: 2),
            pw.SizedBox(height: 20),

            // Date & Metadata
            pw.Text(
              'Fecha de Generación: ${DateTime.now().toLocal().toString().split('.')[0]}',
              style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
            ),
            pw.Text(
              'Generado por: Sistema Integrado (admin@minenergia.gov.co)',
              style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
            ),
            pw.SizedBox(height: 30),

            // Summary section
            pw.Text('Resumen Automático', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold, color: primaryBlue)),
            pw.SizedBox(height: 10),
            _buildPdfRow('Consultas Procesadas', processedQueries),
            _buildPdfRow('Alertas Resueltas', resolvedAlerts),
            _buildPdfRow('Usuarios Nuevos Registrados', newUsers),
            _buildPdfRow('Intentos de Acceso Fallidos', failedLogins),
            pw.SizedBox(height: 30),

            // Observations section
            pw.Text('Observaciones Adicionales', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold, color: primaryBlue)),
            pw.SizedBox(height: 10),
            pw.Container(
              width: double.infinity,
              padding: const pw.EdgeInsets.all(12),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey400),
                borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
              ),
              child: pw.Text(
                observations.isEmpty ? 'Ninguna observación registrada.' : observations,
                style: const pw.TextStyle(fontSize: 12),
              ),
            ),
            
            pw.SizedBox(height: 80),
            // Footer Signature
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  children: [
                    pw.Container(width: 150, height: 1, color: PdfColors.black),
                    pw.SizedBox(height: 5),
                    pw.Text('Firma del Supervisor', style: const pw.TextStyle(fontSize: 12)),
                  ]
                ),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  children: [
                    pw.Container(width: 150, height: 1, color: PdfColors.black),
                    pw.SizedBox(height: 5),
                    pw.Text('Sello de Auditoría', style: const pw.TextStyle(fontSize: 12)),
                  ]
                ),
              ]
            )
          ];
        },
        footer: (pw.Context context) {
          return pw.Container(
            alignment: pw.Alignment.centerRight,
            margin: const pw.EdgeInsets.only(top: 10),
            child: pw.Text(
              'Página ${context.pageNumber} de ${context.pagesCount}',
              style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey),
            ),
          );
        },
      ),
    );

    return pdf.save();
  }

  static pw.Widget _buildPdfRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label, style: const pw.TextStyle(fontSize: 14)),
          pw.Text(value, style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
        ],
      ),
    );
  }

  static Future<void> printDailyLogPdf({
    required String processedQueries,
    required String resolvedAlerts,
    required String newUsers,
    required String failedLogins,
    required String observations,
  }) async {
    final pdfBytes = await generateDailyLogPdf(
      processedQueries: processedQueries,
      resolvedAlerts: resolvedAlerts,
      newUsers: newUsers,
      failedLogins: failedLogins,
      observations: observations,
    );
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdfBytes,
      name: 'Constancia_Diaria_MinEnergia.pdf',
    );
  }
}
