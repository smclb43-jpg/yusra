import 'package:flutter/material.dart';
import '../data/db_helper.dart';
import '../widgets/brand_shell.dart';
import '../widgets/info_card.dart';
import 'production_page.dart';
import 'stock_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;

  void _go(int i) {
    if (i == 1) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const StockPage()));
      return;
    }
    if (i == 2) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProductionPage()));
      return;
    }
    setState(() => index = i);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Future.wait([DbHelper.instance.getStocks(), DbHelper.instance.getProductionItems()]),
      builder: (context, snapshot) {
        final stocks = snapshot.data != null ? snapshot.data![0] as List : [];
        final production = snapshot.data != null ? snapshot.data![1] as List : [];
        final totalQty = stocks.fold<int>(0, (sum, e) => sum + (e.qty as int));
        final totalM2 = stocks.fold<double>(0, (sum, e) => sum + (e.m2 as double));
        return BrandShell(
          title: 'Dashboard',
          subtitle: 'Tum operasyonlar tek ekranda',
          index: 0,
          onChanged: _go,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const SizedBox(height: 4),
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Gunluk Ozet', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                      SizedBox(height: 8),
                      Text('Mobil paket, masaustundeki Stok ve Uretim Izleme mantigina gore hazirlandi.', style: TextStyle(height: 1.4)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: InfoCard(label: 'Stok Adet', value: '$totalQty')),
                  const SizedBox(width: 12),
                  Expanded(child: InfoCard(label: 'Toplam M2', value: totalM2.toStringAsFixed(2))),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: InfoCard(label: 'Aktif Uretim', value: '${production.where((e) => e.status == 'in_progress').length}')),
                  const SizedBox(width: 12),
                  Expanded(child: InfoCard(label: 'Hazir Kayit', value: '${production.where((e) => e.status == 'completed').length}')),
                ],
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const StockPage())),
                icon: const Icon(Icons.inventory_2),
                label: const Text('Stok Ekranina Git'),
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProductionPage())),
                icon: const Icon(Icons.precision_manufacturing),
                label: const Text('Uretim Ekranina Git'),
                style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(54)),
              ),
            ],
          ),
        );
      },
    );
  }
}
