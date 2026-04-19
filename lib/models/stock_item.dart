class StockItem {
  final int? id;
  final String glassType;
  final double widthMm;
  final double heightMm;
  final int qty;
  final double m2;
  final double kg;
  final String palletNo;
  final String createdAt;

  const StockItem({
    this.id,
    required this.glassType,
    required this.widthMm,
    required this.heightMm,
    required this.qty,
    required this.m2,
    required this.kg,
    required this.palletNo,
    required this.createdAt,
  });

  factory StockItem.fromMap(Map<String, Object?> map) {
    return StockItem(
      id: map['id'] as int?,
      glassType: (map['glass_type'] ?? '').toString(),
      widthMm: ((map['width_mm'] ?? 0) as num).toDouble(),
      heightMm: ((map['height_mm'] ?? 0) as num).toDouble(),
      qty: ((map['qty'] ?? 0) as num).toInt(),
      m2: ((map['m2'] ?? 0) as num).toDouble(),
      kg: ((map['kg'] ?? 0) as num).toDouble(),
      palletNo: (map['pallet_no'] ?? '').toString(),
      createdAt: (map['created_at'] ?? '').toString(),
    );
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'glass_type': glassType,
        'width_mm': widthMm,
        'height_mm': heightMm,
        'qty': qty,
        'm2': m2,
        'kg': kg,
        'pallet_no': palletNo,
        'created_at': createdAt,
      };
}
