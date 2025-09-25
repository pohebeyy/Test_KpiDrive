
class KanbanTask {
  final String indicatorToMoId;
  final String parentId;
  final String name;
  int order;

  KanbanTask({
    required this.indicatorToMoId,
    required this.parentId,
    required this.name,
    required this.order,
  });

  factory KanbanTask.fromJson(Map<String, dynamic> json) {
    return KanbanTask(
      indicatorToMoId: json['indicator_to_mo_id'].toString(),
      parentId: json['parent_id'].toString(),
      name: json['name'] ?? '',
      order: int.tryParse(json['order'].toString()) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'indicator_to_mo_id': indicatorToMoId,
      'parent_id': parentId,
      'name': name,
      'order': order,
    };
  }

  KanbanTask copyWith({
    String? indicatorToMoId,
    String? parentId,
    String? name,
    int? order,
  }) {
    return KanbanTask(
      indicatorToMoId: indicatorToMoId ?? this.indicatorToMoId,
      parentId: parentId ?? this.parentId,
      name: name ?? this.name,
      order: order ?? this.order,
    );
  }
}

class KanbanColumn {
  final String id;
  final String name;
  final List<KanbanTask> tasks;

  KanbanColumn({
    required this.id,
    required this.name,
    required this.tasks,
  });

  KanbanColumn copyWith({
    String? id,
    String? name,
    List<KanbanTask>? tasks,
  }) {
    return KanbanColumn(
      id: id ?? this.id,
      name: name ?? this.name,
      tasks: tasks ?? this.tasks,
    );
  }
}
