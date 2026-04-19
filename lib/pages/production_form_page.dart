import 'package:flutter/material.dart';
import '../data/db_helper.dart';
import '../models/production_item.dart';

class ProductionFormPage extends StatefulWidget {
  const ProductionFormPage({super.key});

  @override
  State<ProductionFormPage> createState() => _ProductionFormPageState();
}

class _ProductionFormPageState extends State<ProductionFormPage> {
  final customerCtrl = TextEditingController();
  final projectCtrl = TextEditingController();
  final sourceNoCtrl = TextEditingController();
  final qtyCtrl = TextEditingController(text: '1');
  final m2Ctrl = TextEditingController(text: '0');
  final routeCtrl = TextEditingController(text: 'Kesim>Rodaj>Yikama>Montaj>Sevke Hazir');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Yeni Uretim Kaydi')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(controller: customerCtrl, decoration: const InputDecoration(labelText: 'Musteri')),
          const SizedBox(height: 12),
          TextField(controller: projectCtrl, decoration: const InputDecoration(labelText: 'Proje')),
          const SizedBox(height: 12),
          TextField(controller: sourceNoCtrl, decoration: const InputDecoration(labelText: 'Belge No')),
          const SizedBox(height: 12),
          TextField(controller: qtyCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Toplam Adet')),
          const SizedBox(height: 12),
          TextField(controller: m2Ctrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Toplam M2')),
          const SizedBox(height: 12),
          TextField(controller: routeCtrl, decoration: const InputDecoration(labelText: 'Asama Rotasi')),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () async {
              final now = DateTime.now().toIso8601String();
              await DbHelper.instance.insertProduction(
                ProductionItem(
                  itemType: 'Siparis',
                  sourceId: DateTime.now().millisecondsSinceEpoch,
                  sourceNo: sourceNoCtrl.text.trim(),
                  customer: customerCtrl.text.trim(),
                  project: projectCtrl.text.trim(),
                  routeSteps: routeCtrl.text.trim(),
                  currentStepIndex: 0,
                  totalQty: int.tryParse(qtyCtrl.text) ?? 0,
                  totalM2: double.tryParse(m2Ctrl.text.replaceAll(',', '.')) ?? 0,
                  stage: 'Kesim',
                  status: 'in_progress',
                  createdAt: now,
                  updatedAt: now,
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
