class Task {
  const Task({
    required this.name,
    required this.indicatorToMoId,
    required this.parentId,
    required this.order,
  });

  final String name;
  final int indicatorToMoId;
  final int parentId;
  final int order;
}