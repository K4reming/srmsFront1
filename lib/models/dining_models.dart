// Core models for the dining hall management system

enum TableStatus { available, reserved, occupied, cleaning }

class DiningTable {
  final String id;
  final String name;
  TableStatus status;
  int chairs;
  String notes;
  bool isHidden; // For child tables in merge groups
  String? mergedWith; // Parent table ID if this is a child
  List<String> mergedChildren; // Child table IDs if this is a parent
  List<Guest> seatedGuests;
  List<TableHistoryEntry> history;

  DiningTable({
    required this.id,
    required this.name,
    required this.status,
    required this.chairs,
    this.notes = '',
    this.isHidden = false,
    this.mergedWith,
    List<String>? mergedChildren,
    List<Guest>? seatedGuests,
    List<TableHistoryEntry>? history,
  }) : mergedChildren = mergedChildren ?? [],
       seatedGuests = seatedGuests ?? [],
       history = history ?? [];

  // Get total chairs including merged children
  int get totalChairs =>
      chairs + mergedChildren.length * 2; // Simplified calculation

  // Check if this table is a merged parent
  bool get isMergedParent => mergedChildren.isNotEmpty;

  // Create a copy with modified properties
  DiningTable copyWith({
    String? id,
    String? name,
    TableStatus? status,
    int? chairs,
    String? notes,
    bool? isHidden,
    String? mergedWith,
    List<String>? mergedChildren,
    List<Guest>? seatedGuests,
    List<TableHistoryEntry>? history,
  }) {
    return DiningTable(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      chairs: chairs ?? this.chairs,
      notes: notes ?? this.notes,
      isHidden: isHidden ?? this.isHidden,
      mergedWith: mergedWith ?? this.mergedWith,
      mergedChildren: mergedChildren ?? this.mergedChildren,
      seatedGuests: seatedGuests ?? this.seatedGuests,
      history: history ?? this.history,
    );
  }
}

class Guest {
  final String id;
  final String name;
  final String? phone;
  final List<Order> pastOrders;
  final List<String> pastNotes;

  Guest({
    required this.id,
    required this.name,
    this.phone,
    List<Order>? pastOrders,
    List<String>? pastNotes,
  }) : pastOrders = pastOrders ?? [],
       pastNotes = pastNotes ?? [];

  Guest copyWith({
    String? id,
    String? name,
    String? phone,
    List<Order>? pastOrders,
    List<String>? pastNotes,
  }) {
    return Guest(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      pastOrders: pastOrders ?? this.pastOrders,
      pastNotes: pastNotes ?? this.pastNotes,
    );
  }
}

class Order {
  final String orderId;
  final DateTime date;
  final List<OrderItem> items;
  final double total;
  final String? note;

  Order({
    required this.orderId,
    required this.date,
    required this.items,
    required this.total,
    this.note,
  });

  String get itemSummary {
    if (items.isEmpty) return 'No items';
    return items.map((item) => '${item.name} × ${item.quantity}').join(', ');
  }
}

class OrderItem {
  final String name;
  final int quantity;
  final double unitPrice;

  OrderItem({
    required this.name,
    required this.quantity,
    required this.unitPrice,
  });

  double get subtotal => quantity * unitPrice;
}

enum HistoryEntryType { order, note, statusChange, guestSeated, guestLeft }

class TableHistoryEntry {
  final String id;
  final DateTime timestamp;
  final HistoryEntryType type;
  final String description;
  final Map<String, dynamic>? metadata;

  TableHistoryEntry({
    required this.id,
    required this.timestamp,
    required this.type,
    required this.description,
    this.metadata,
  });
}
