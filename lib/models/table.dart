enum TableStatus { available, reserved, occupied, cleaning }

class TableModel {
  final int id;
  String name; // e.g., "T-01"
  TableStatus status;
  int chairs; // current chairs for this table
  String? notes;

  // Merge UI state (UI-only, no persistence):
  // If this table is the parent of a merged group, it holds the member IDs.
  List<int>?
  mergedWith; // e.g., [3, 4] means this table merged with IDs 3 and 4
  bool hidden = false; // child tables of a merged group are hidden in Grid

  TableModel({
    required this.id,
    required this.name,
    required this.status,
    required this.chairs,
    this.notes,
    this.mergedWith,
    this.hidden = false,
  });

  TableModel copyWith({
    int? id,
    String? name,
    TableStatus? status,
    int? chairs,
    String? notes,
    List<int>? mergedWith,
    bool? hidden,
  }) {
    return TableModel(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      chairs: chairs ?? this.chairs,
      notes: notes ?? this.notes,
      mergedWith: mergedWith ?? this.mergedWith,
      hidden: hidden ?? this.hidden,
    );
  }
}

extension TableStatusExtension on TableStatus {
  String get label {
    switch (this) {
      case TableStatus.available:
        return 'Available';
      case TableStatus.occupied:
        return 'Occupied';
      case TableStatus.reserved:
        return 'Reserved';
      case TableStatus.cleaning:
        return 'Cleaning';
    }
  }
}
