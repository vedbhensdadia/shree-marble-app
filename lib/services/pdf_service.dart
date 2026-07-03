import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

import '../models/order.dart';

class PdfService {
  static String formatNumber(double value) {
    if (value == value.toInt()) {
      return value.toInt().toString();
    }

    return value
        .toStringAsFixed(2)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  static Future<void> shareOrderPdf(Order order) async {
    final pdf = pw.Document();

    final totalRunning = order.runningEntries.fold(
      0.0,
      (sum, item) => sum + item.totalFeet,
    );

    final totalSquare = order.squareEntries.fold(
      0.0,
      (sum, item) => sum + item.squareFeet,
    );

    final totalSide = order.sideSquareEntries.fold(
      0.0,
      (sum, item) => sum + item.total,
    );

    pdf.addPage(
      pw.MultiPage(
        build: (context) => [
          pw.Center(
            child: pw.Text(
              'SHREE MARBLE',
              style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
            ),
          ),

          pw.SizedBox(height: 15),

          pw.Text(
            'Customer: ${order.customerName}',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),

          if (order.mobileNumber.isNotEmpty)
            pw.Text('Mobile: ${order.mobileNumber}'),

          if (order.address.isNotEmpty) pw.Text('Address: ${order.address}'),

          pw.SizedBox(height: 15),

          // RUNNING FEET
          pw.Text(
            'RUNNING FEET',
            style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold),
          ),

          pw.SizedBox(height: 8),

          ...order.runningEntries
              .where((e) => e.length > 0 || e.width > 0 || e.qty > 0)
              .map(
                (e) => pw.Text(
                  '${formatNumber(e.length)} × '
                  '${formatNumber(e.width)} × '
                  '${formatNumber(e.qty)} = '
                  '${formatNumber(e.totalFeet)}',
                ),
              ),

          pw.SizedBox(height: 8),

          pw.Text(
            'Total Running Feet : ${formatNumber(totalRunning)}',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),

          pw.Divider(),

          // SQUARE FEET
          pw.Text(
            'SQUARE FEET',
            style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold),
          ),

          pw.SizedBox(height: 8),

          ...order.squareEntries
              .where((e) => e.length > 0 || e.width > 0 || e.qty > 0)
              .map(
                (e) => pw.Text(
                  '${formatNumber(e.length)} × '
                  '${formatNumber(e.width)} × '
                  '${formatNumber(e.qty)} = '
                  '${formatNumber(e.squareFeet)}',
                ),
              ),

          pw.SizedBox(height: 8),

          pw.Text(
            'Total Square Feet : ${formatNumber(totalSquare)}',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),

          pw.Divider(),

          // SIDE SQUARE FEET
          pw.Text(
            'SIDE SQUARE FEET',
            style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold),
          ),

          pw.SizedBox(height: 8),

          ...order.sideSquareEntries
              .where((e) => e.length > 0 || e.qty > 0)
              .map(
                (e) => pw.Text(
                  '${formatNumber(e.length)} × '
                  '${formatNumber(e.width)} × '
                  '${formatNumber(e.qty)} × '
                  'Side ${e.side ?? 1} = '
                  '${formatNumber(e.total)}',
                ),
              ),

          pw.SizedBox(height: 8),

          pw.Text(
            'Total Side Square Feet : ${formatNumber(totalSide)}',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
        ],
      ),
    );

    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/${order.customerName}.pdf');

    await file.writeAsBytes(await pdf.save());

    await Share.shareXFiles([XFile(file.path)], text: 'Measurement Sheet');
  }
}
