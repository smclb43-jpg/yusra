import 'package:flutter/material.dart';
import '../data/db_helper.dart';
import '../models/stock_item.dart';
import '../widgets/brand_shell.dart';
import '../widgets/info_card.dart';
import 'stock_form_page.dart';
import 'home_page.dart';
import 'production_page.dart';

class StockPage extends StatefulWidget {
  const StockPage({super.key});

  @override
  State<StockPage> createState() => _StockPageState();
}

class _StockPageState extends State<StockPage> {
  Future<List<StockItem>> _load() => DbHelper.instance.getStocks();

  double _m2(double w, double h, int q) => (w * h * q) / 1000000.0;
  double _kg(double m2, String glassType) {
    final digits = RegExp(r'(\d+)').firstMatch(glassType);
    final thickness = digits == null ? 4.0 : double.tryParse(digits.group(1)!) ?? 4.0;
    return m2 * thickness * 2.5;
  }

  void _nav(int i) {
    if (i == 0) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HomePage()));
    } else if (i == 2) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const ProductionPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BrandShell(
      title: 'Stok',
      subtitle: 'Cam stok girisi ve takip ekrani',
      index: 1,
      onChanged: _nav,
      child: FutureBuilder<List<StockItem>>(
        future: _load(),
        builder: (context, snapshot) {
          final items = snapshot.data ?? [];
          final totalQty = items.fold<int>(0, (sum, e) => sum + e.qty);
          final totalM2 = items.fold<double>(0, (sum, e) => sum + e.m2);
          final totalKg = items.fold<double>(0, (sum, e) => sum + e.kg);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Expanded(child: InfoCard(label: 'Kalem', value: '${items.length}')),
                  const SizedBox(width: 10),
                  Expanded(child: InfoCard(label: 'Toplam M2', value: totalM2.toStringAsFixed(2))),
                  const SizedBox(width: 10),
                  Expanded(child: InfoCard(label: 'Toplam KG', value: totalKg.toStringAsFixed(0))),
                ],
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                onPressed: () async {
                  await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const StockFormPage()));
                  setState(() {});
                },
                icon: const Icon(Icons.add),
                label: const Text('Stok Ekle'),
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
              ),
              const SizedBox(height: 14),
              ...items.map(
                (item) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(
                        children: [
                          Expanded(child: Text(item.glassType, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800))),
                          Chip(label: Text('${item.qty} adet')),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text('${item.widthMm.toStringAsFixed(0)} x ${item.heightMm.toStringAsFixed(0)} mm'),
                      const SizedBox(height: 6),
                      Text('Palet: ${item.palletNo.isEmpty ? '-' : item.palletNo}'),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: Text('M2: ${item.m2.toStringAsFixed(2)}')),
                          Expanded(child: Text('KG: ${item.kg.toStringAsFixed(2)}')),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () async {
                                final newQty = item.qty > 0 ? item.qty - 1 : 0;
                                final newM2 = _m2(item.widthMm, item.heightMm, newQty);
                                final newKg = _kg(newM2, item.glassType);
                                await DbHelper.instance.updateStock(
                                  StockItem(
                                    id: item.id,
                                    glassType: item.glassType,
                                    widthMm: item.widthMm,
                                    heightMm: item.heightMm,
                                    qty: newQty,
                                    m2: newM2,
                                    kg: newKg,
                                    palletNo: item.palletNo,
                                    createdAt: item.createdAt,
                                  ),
                                );
                                setState(() {});
                              },
                              child: const Text('1 Dus'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () async {
                                await DbHelper.instance.deleteStock(item.id!);
                                setState(() {});
                              },
                              child: const Text('Sil'),
                            ),
                          ),
                        ],
                      ),
                    ]),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (items.isEmpty)
                const Center(child: Padding(
                  padding: EdgeInsets.all(30),
                  child: Text('Henuz stok kaydi yok.'),
                )),
            ],
          );
        },
      ),
    );
  }
}
