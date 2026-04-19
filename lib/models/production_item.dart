class ProductionItem {
  final int? id;
  final String itemType;
  final int sourceId;
  final String sourceNo;
  final String customer;
  final String project;
  final String routeSteps;
  final int currentStepIndex;
  final int totalQty;
  final double totalM2;
  final String stage;
  final String status;
  final String createdAt;
  final String updatedAt;

  const ProductionItem({
    this.id,
    required this.itemType,
    required this.sourceId,
    required this.sourceNo,
    required this.customer,
    required this.project,
    required this.routeSteps,
    required this.currentStepIndex,
    required this.totalQty,
    required this.totalM2,
    required this.stage,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductionItem.fromMap(Map<String, Object?> map) {
    return ProductionItem(
      id: map['id'] as int?,
      itemType: (map['item_type'] ?? '').toString(),
      sourceId: ((map['source_id'] ?? 0) as num).toInt(),
      sourceNo: (map['source_no'] ?? '').toString(),
      customer: (map['customer'] ?? '').toString(),
      project: (map['project'] ?? '').toString(),
      routeSteps: (map['route_steps'] ?? '').toString(),
      currentStepIndex: ((map['current_step_index'] ?? 0) as num).toInt(),
      totalQty: ((map['total_qty'] ?? 0) as num).toInt(),
      totalM2: ((map['total_m2'] ?? 0) as num).toDouble(),
      stage: (map['stage'] ?? 'Kesim').toString(),
      status: (map['status'] ?? 'in_progress').toString(),
      createdAt: (map['created_at'] ?? '').toString(),
      updatedAt: (map['updated_at'] ?? '').toString(),
    );
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'item_type': itemType,
        'source_id': sourceId,
        'source_no': sourceNo,
        'customer': customer,
        'project': project,
        'route_steps': routeSteps,
        'current_step_index': currentStepIndex,
        'total_qty': totalQty,
        'total_m2': totalM2,
        'stage': stage,
        'status': status,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}
