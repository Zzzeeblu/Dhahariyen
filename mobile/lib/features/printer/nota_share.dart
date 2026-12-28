import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/models/models.dart';
import '../../core/utils/formatters.dart';

List<String> _baris(OrderModel o, String warung) {
  final total = o.grossAmount - o.diskonAmount + (o.delivery?.biayaAntar ?? 0);
  return [
    warung,
    'Nota ${o.nomorOrder}',
    'Waktu: ${formatWibDateTime(o.waktuPesan)}',
    '--------------------',
    for (final i in o.items)
      '${i.qty}x ${i.menu?.namaMenu ?? 'Menu'}${i.varian != null ? ' (${i.varian!.namaVarian})' : ''} = ${formatRupiah(i.subtotal)}',
    '--------------------',
    if (o.diskonAmount > 0) 'Diskon: -${formatRupiah(o.diskonAmount)}',
    if ((o.delivery?.biayaAntar ?? 0) > 0) 'Biaya Antar: ${formatRupiah(o.delivery!.biayaAntar)}',
    'TOTAL: ${formatRupiah(total)}',
    if (o.payments.isNotEmpty)
      'Bayar: ${o.payments.last.metodePembayaran.toUpperCase()} (${o.payments.last.statusPembayaran})',
  ];
}

Future<void> _bagikanPdf(OrderModel o, String warung) async {
  final doc = pw.Document();
  doc.addPage(pw.Page(
    pageFormat: PdfPageFormat.roll80,
    build: (_) => pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [for (final b in _baris(o, warung)) pw.Text(b, style: const pw.TextStyle(fontSize: 9))],
    ),
  ));
  await Printing.sharePdf(bytes: await doc.save(), filename: 'nota-${o.nomorOrder}.pdf');
}

Future<void> _chatWa(BuildContext context, OrderModel o, String warung) async {
  final ctrl = TextEditingController(text: o.pelanggan?.noTelepon ?? '');
  final nomor = await showDialog<String>(
    context: context,
    builder: (c) => AlertDialog(
      title: const Text('Nomor WhatsApp pelanggan'),
      content: TextField(controller: ctrl, keyboardType: TextInputType.phone),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c), child: const Text('Batal')),
        FilledButton(onPressed: () => Navigator.pop(c, ctrl.text), child: const Text('Buka WhatsApp')),
      ],
    ),
  );
  if (nomor == null) return;
  var p = nomor.replaceAll(RegExp(r'\D'), '');
  if (p.startsWith('0')) p = '62${p.substring(1)}';
  if (p.startsWith('8')) p = '62$p';
  var ok = false;
  if (p.length >= 9) {
    ok = await launchUrl(
      Uri.parse('https://wa.me/$p?text=${Uri.encodeComponent(_baris(o, warung).join('\n'))}'),
      mode: LaunchMode.externalApplication,
    );
  }
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('WhatsApp tidak bisa dibuka. Periksa nomornya.')));
  }
}

Future<void> kirimNota(BuildContext context, OrderModel order, String namaWarung) async {
  final pilihan = await showModalBottomSheet<String>(
    context: context,
    builder: (c) => SafeArea(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        ListTile(
          leading: const Icon(Icons.picture_as_pdf_outlined),
          title: const Text('Bagikan PDF'),
          subtitle: const Text('Pilih WhatsApp lalu kontak pelanggan'),
          onTap: () => Navigator.pop(c, 'pdf'),
        ),
        ListTile(
          leading: const Icon(Icons.chat_outlined),
          title: const Text('Chat ke nomor pelanggan'),
          subtitle: const Text('Nota berupa teks'),
          onTap: () => Navigator.pop(c, 'wa'),
        ),
      ]),
    ),
  );
  if (!context.mounted) return;
  if (pilihan == 'pdf') await _bagikanPdf(order, namaWarung);
  if (pilihan == 'wa' && context.mounted) await _chatWa(context, order, namaWarung);
}
