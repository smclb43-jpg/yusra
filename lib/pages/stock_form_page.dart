import 'package:flutter/material.dart';
import '../data/db_helper.dart';
import '../models/stock_item.dart';

class StockFormPage extends StatefulWidget {
  const StockFormPage({super.key});

  @override
  State<StockFormPage> createState() => _StockFormPageState();
}

class _StockFormPageState extends State<StockFormPage> {
  final glassCtrl = TextEditingController();
  final widthCtrl = TextEditingController();
  final heightCtrl = TextEditingController();
  final qtyCtrl = TextEditingController(text: '1');
  final palletCtrl = TextEditingController();

  double get m2 {
    final w = double.tryParse(widthCtrl.text.replaceAll(',', '.')) ?? 0;
    final h = double.tryParse(heightCtrl.text.replaceAll(',', '.')) ?? 0;
    final q = int.tryParse(qtyCtrl.text) ?? 0;
    return (w * h * q) / 1000000.0;
  }

  double get kg {
    final digits = RegExp(r'(\d+)').firstMatch(glassCtrl.text);
    final thickness = digits == null ? 4.0 : double.tryParse(digits.group(1)!) ?? 4.0;
    return m2 * thickness * 2.5;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stok Ekle')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(controller: glassCtrl, decoration: const InputDecoration(labelText: 'Cam Turu')),
          const SizedBox(height: 12),
          TextField(controller: widthCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'En (mm)')),
          const SizedBox(height: 12),
          TextField(controller: heightCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Boy (mm)')),
          const SizedBox(height: 12),
          TextField(controller: qtyCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Adet')),
          const SizedBox(height: 12),
          TextField(controller: palletCtrl, decoration: const InputDecoration(labelText: 'Palet No')),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Hesaplanan M2: ${m2.toStringAsFixed(2)}'),
                const SizedBox(height: 6),
                Text('Hesaplanan KG: ${kg.toStringAsFixed(2)}'),
              ]),
            ),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () async {
              final now = DateTime.now().toIso8601String();
              await DbHelper.instance.insertStock(
                StockItem(
                  glassType: glassCtrl.text.trim(),
                  widthMm: double.tryParse(widthCtrl.text.replaceAll(',', '.')) ?? 0,
                  heightMm: double.tryParse(heightCtrl.text.replaceAll(',', '.')) ?? 0,
                  qty: int.tryParse(qtyCtrl.text) ?? 0,
                  m2: m2,
                  kg: kg,
                  palletNo: palletCtrl.text.trim(),
                  createdAt: now,
                ),
              );
              if (!mounted) return;
              Navigator.pop(context);
            },
            child: const Text('Kaydet'),
          )
        ],
      ),
    );
  }
}
