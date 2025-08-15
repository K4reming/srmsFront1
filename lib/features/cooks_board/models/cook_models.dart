enum TaskStatus { notStarted, inProgress, ready }

enum CookStatus { free, light, busy, overloaded }

class CookTask {
  final String id;
  final String orderNumber;
  final String tableNumber;
  final String dishName;
  final String? addOns;
  final int quantity;
  final TaskStatus status;
  final DateTime assignedAt;
  final String? assignedToCook;

  const CookTask({
    required this.id,
    required this.orderNumber,
    required this.tableNumber,
    required this.dishName,
    this.addOns,
    required this.quantity,
    required this.status,
    required this.assignedAt,
    this.assignedToCook,
  });

  CookTask copyWith({
    String? id,
    String? orderNumber,
    String? tableNumber,
    String? dishName,
    String? addOns,
    int? quantity,
    TaskStatus? status,
    DateTime? assignedAt,
    String? assignedToCook,
  }) {
    return CookTask(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      tableNumber: tableNumber ?? this.tableNumber,
      dishName: dishName ?? this.dishName,
      addOns: addOns ?? this.addOns,
      quantity: quantity ?? this.quantity,
      status: status ?? this.status,
      assignedAt: assignedAt ?? this.assignedAt,
      assignedToCook: assignedToCook ?? this.assignedToCook,
    );
  }

  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(assignedAt);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h';
    } else {
      return '${difference.inDays}d';
    }
  }

  bool get isDraggable => status == TaskStatus.notStarted;
}

class Cook {
  final String id;
  final String name;
  final String avatarUrl;
  final List<CookTask> tasks;

  const Cook({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.tasks,
  });

  Cook copyWith({
    String? id,
    String? name,
    String? avatarUrl,
    List<CookTask>? tasks,
  }) {
    return Cook(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      tasks: tasks ?? this.tasks,
    );
  }

  String get initials {
    final words = name.split(' ');
    if (words.length >= 2) {
      return '${words[0][0]}${words[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '';
  }

  bool get isAvailable => tasks.length < 5;

  CookStatus get status {
    final taskCount = tasks.length;
    if (taskCount <= 2) return CookStatus.free;
    if (taskCount <= 4) return CookStatus.light;
    if (taskCount <= 6) return CookStatus.busy;
    return CookStatus.overloaded;
  }
}
