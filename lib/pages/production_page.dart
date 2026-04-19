import 'package:flutter/material.dart';
import '../data/db_helper.dart';
import '../models/production_item.dart';
import '../widgets/brand_shell.dart';
import '../widgets/info_card.dart';
import 'home_page.dart';
import 'production_form_page.dart';
import 'stock_page.dart';

class ProductionPage extends StatefulWidget {
  const ProductionPage({super.key});

  @override
  State<ProductionPage> createState() => _ProductionPageState();
}

class _ProductionPageState extends State<ProductionPage> {
  void _nav(int i) {
    if (i == 0) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HomePage()));
    } else if (i == 1) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const StockPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BrandShell(
      title: 'Uretim Izle',
      subtitle: 'Uretim sirasindaki plakalar ve aktif siparisler',
      index: 2,
      onChanged: _nav,
      child: FutureBuilder<List<ProductionItem>>(
        future: DbHelper.instance.getProductionItems(),
        builder: (context, snapshot) {
          final items = snapshot.data ?? [];
          final waiting = items.where((e) => e.status == 'in_progress').length;
          final ready = items.where((e) => e.status == 'completed').length;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Expanded(child: InfoCard(label: 'Aktif', value: '$waiting')),
                  const SizedBox(width: 10),
                  Expanded(child: InfoCard(label: 'Hazir', value: '$ready')),
                ],
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                onPressed: () async {
                  await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProductionFormPage()));
                  setState(() {});
                },
                icon: const Icon(Icons.add_task),
                label: const Text('Yeni Uretim Kaydi'),
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
              ),
              const SizedBox(height: 14),
              ...items.map((item) {
                final completed = item.status == 'completed';
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(
                        children: [
                          Expanded(child: Text(item.customer, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800))),
                          Chip(
                            label: Text(completed ? 'Hazir' : item.stage),
                            backgroundColor: completed ? Colors.green.shade100 : Colors.blue.shade100,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(item.project.isEmpty ? '-' : item.project),
                      const SizedBox(height: 6),
                      Text('Belge: ${item.sourceNo}'),
                      const SizedBox(height: 6),
                      Text('Adet: ${item.totalQty}    M2: ${item.totalM2.toStringAsFixed(2)}'),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: completed
                                  ? null
                                  : () async {
                                      await DbHelper.instance.advanceProduction(item);
                                      setState(() {});
                                    },
                              child: const Text('Asama Ilerlet'),
                            ),
                          ),
                        ],
                      ),
                    ]),
                  ),
                );
              }),
              const SizedBox(height: 24),
              if (items.isEmpty)
                const Center(child: Padding(
                  padding: EdgeInsets.all(30),
                  child: Text('Henuz uretim kaydi yok.'),
                )),
            ],
          );
        },
      ),
    );
  }
}
