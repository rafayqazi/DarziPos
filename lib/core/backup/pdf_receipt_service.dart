import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'dart:typed_data';

import '../database/app_database.dart';
import '../database/app_repository.dart';

class PdfReceiptService {
  Future<Uint8List> buildReceipt({
    required OrderRecord record,
    required ShopSetting? settings,
  }) async {
    final document = pw.Document();
    final order = record.order;
    document.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => pw.Center(
          child: pw.Container(
            width: 320,
            padding: const pw.EdgeInsets.all(20),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey400),
              borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
            ),
            child: pw.Column(
              mainAxisSize: pw.MainAxisSize.min,
              crossAxisAlignment: pw.CrossAxisAlignment.stretch,
              children: [
                pw.Text(
                  settings?.shopName.trim().isNotEmpty == true
                      ? settings!.shopName
                      : 'DarziPOS',
                  textAlign: pw.TextAlign.center,
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                if (settings?.city.trim().isNotEmpty == true)
                  pw.Text(settings!.city, textAlign: pw.TextAlign.center),
                if (settings?.phone.trim().isNotEmpty == true)
                  pw.Text(settings!.phone, textAlign: pw.TextAlign.center),
                pw.Divider(),
                _line('Order', order.orderNumber),
                _line('Customer', record.customer.fullName),
                if (record.customer.phone.trim().isNotEmpty)
                  _line('Phone', record.customer.phone),
                _line('Delivery date', _date(order.dueDate)),
                pw.SizedBox(height: 10),
                for (final item in record.items)
                  _line(
                    '${item.quantity} x ${item.garmentName}',
                    _money(item.quantity * item.unitPrice),
                  ),
                if (order.discount > 0)
                  _line('Discount', '- ${_money(order.discount)}'),
                pw.Divider(),
                _line('Total', _money(order.totalAmount), bold: true),
                _line('Advance paid', _money(order.paidAmount)),
                _line('Balance due', _money(order.balanceDue), bold: true),
                pw.SizedBox(height: 14),
                pw.Center(
                  child: pw.BarcodeWidget(
                    barcode: pw.Barcode.qrCode(),
                    data: 'DARZIPOS:${order.orderNumber}',
                    width: 90,
                    height: 90,
                  ),
                ),
                if (settings?.slipTerms.trim().isNotEmpty == true) ...[
                  pw.SizedBox(height: 12),
                  pw.Text(
                    settings!.slipTerms,
                    textAlign: pw.TextAlign.center,
                    style: const pw.TextStyle(fontSize: 9),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
    return document.save();
  }

  pw.Widget _line(String label, String value, {bool bold = false}) {
    final style = pw.TextStyle(
      fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
      fontSize: 10,
    );
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 3),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Expanded(child: pw.Text(label, style: style)),
          pw.SizedBox(width: 8),
          pw.Text(value, style: style, textAlign: pw.TextAlign.right),
        ],
      ),
    );
  }

  String _money(num amount) =>
      'Rs. ${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => ',')}';

  String _date(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
}
