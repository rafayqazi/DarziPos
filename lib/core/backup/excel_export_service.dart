import 'dart:io';

import 'package:archive/archive.dart';
import 'package:path/path.dart' as p;

import '../database/app_database.dart';
import '../database/app_repository.dart';

class ExcelExportService {
  Future<File> exportMonth({
    required DateTime month,
    required List<LedgerEntry> ledgerEntries,
    required List<OrderRecord> orders,
    required Directory outputDirectory,
  }) async {
    final monthlyEntries =
        ledgerEntries
            .where(
              (entry) =>
                  entry.entryDate.year == month.year &&
                  entry.entryDate.month == month.month,
            )
            .toList()
          ..sort(
            (first, second) => first.entryDate.compareTo(second.entryDate),
          );
    final monthlyOrders =
        orders
            .where(
              (record) =>
                  record.order.bookingDate.year == month.year &&
                  record.order.bookingDate.month == month.month,
            )
            .toList()
          ..sort(
            (first, second) =>
                first.order.bookingDate.compareTo(second.order.bookingDate),
          );

    final archive = Archive()
      ..addFile(ArchiveFile.string('[Content_Types].xml', _contentTypes))
      ..addFile(ArchiveFile.string('_rels/.rels', _rootRelationships))
      ..addFile(ArchiveFile.string('xl/workbook.xml', _workbook))
      ..addFile(
        ArchiveFile.string(
          'xl/_rels/workbook.xml.rels',
          _workbookRelationships,
        ),
      )
      ..addFile(
        ArchiveFile.string(
          'xl/worksheets/sheet1.xml',
          _worksheet([
            const [
              'Date',
              'Type',
              'Category',
              'Amount (PKR)',
              'Note',
              'Reference',
            ],
            for (final entry in monthlyEntries)
              [
                entry.entryDate.toIso8601String(),
                entry.entryType,
                entry.category,
                entry.amount,
                entry.note ?? '',
                entry.refId ?? '',
              ],
          ]),
        ),
      )
      ..addFile(
        ArchiveFile.string(
          'xl/worksheets/sheet2.xml',
          _worksheet([
            const [
              'Order',
              'Customer',
              'Phone',
              'Booking Date',
              'Delivery Date',
              'Status',
              'Garments',
              'Total (PKR)',
              'Paid (PKR)',
              'Balance (PKR)',
            ],
            for (final record in monthlyOrders)
              [
                record.order.orderNumber,
                record.customer.fullName,
                record.customer.phone,
                record.order.bookingDate.toIso8601String(),
                record.order.dueDate.toIso8601String(),
                record.order.status,
                record.items
                    .map((item) => '${item.garmentName} x ${item.quantity}')
                    .join(', '),
                record.order.totalAmount,
                record.order.paidAmount,
                record.order.balanceDue,
              ],
          ]),
        ),
      );

    await outputDirectory.create(recursive: true);
    final file = File(
      p.join(
        outputDirectory.path,
        'DarziPOS-${month.year}-${month.month.toString().padLeft(2, '0')}.xlsx',
      ),
    );
    await file.writeAsBytes(ZipEncoder().encode(archive), flush: true);
    return file;
  }

  String _worksheet(List<List<Object?>> rows) {
    final output = StringBuffer(
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
      '<sheetData>',
    );
    for (var rowIndex = 0; rowIndex < rows.length; rowIndex++) {
      final rowNumber = rowIndex + 1;
      output.write('<row r="$rowNumber">');
      final row = rows[rowIndex];
      for (var columnIndex = 0; columnIndex < row.length; columnIndex++) {
        final cellRef = '${_columnName(columnIndex + 1)}$rowNumber';
        final value = row[columnIndex];
        if (value is num) {
          output.write('<c r="$cellRef"><v>$value</v></c>');
        } else {
          output
            ..write(
              '<c r="$cellRef" t="inlineStr"><is><t xml:space="preserve">',
            )
            ..write(_xmlEscape(value?.toString() ?? ''))
            ..write('</t></is></c>');
        }
      }
      output.write('</row>');
    }
    output.write('</sheetData></worksheet>');
    return output.toString();
  }

  String _columnName(int column) {
    var current = column;
    final letters = StringBuffer();
    while (current > 0) {
      final remainder = (current - 1) % 26;
      letters.writeCharCode(65 + remainder);
      current = (current - 1) ~/ 26;
    }
    return String.fromCharCodes(letters.toString().codeUnits.reversed);
  }

  String _xmlEscape(String value) {
    final validXml = String.fromCharCodes(
      value.runes.where(
        (rune) =>
            rune == 0x9 ||
            rune == 0xa ||
            rune == 0xd ||
            (rune >= 0x20 &&
                rune <= 0xd7ff &&
                rune != 0xfffe &&
                rune != 0xffff) ||
            (rune >= 0xe000 && rune <= 0xfffd) ||
            (rune >= 0x10000 && rune <= 0x10ffff),
      ),
    );
    return validXml
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&apos;');
  }

  static const _contentTypes =
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
      '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
      '<Default Extension="xml" ContentType="application/xml"/>'
      '<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
      '<Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
      '<Override PartName="/xl/worksheets/sheet2.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
      '</Types>';

  static const _rootRelationships =
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
      '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>'
      '</Relationships>';

  static const _workbook =
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" '
      'xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
      '<sheets><sheet name="Khata" sheetId="1" r:id="rId1"/>'
      '<sheet name="Orders" sheetId="2" r:id="rId2"/></sheets>'
      '</workbook>';

  static const _workbookRelationships =
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
      '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/>'
      '<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet2.xml"/>'
      '</Relationships>';
}
