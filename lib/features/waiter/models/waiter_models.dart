// Dummy data models for Waiter module UI

class RestaurantTable {
  final int id;
  final String status; // Vacant, Occupied, Cleaning, Closed
  final int chairs;
  final bool hasHelpRequest;
  final bool isMerged;
  final List<int> mergedTableIds;
  final bool isSelected;

  RestaurantTable({
    required this.id,
    required this.status,
    required this.chairs,
    this.hasHelpRequest = false,
    this.isMerged = false,
    this.mergedTableIds = const [],
    this.isSelected = false,
  });

  RestaurantTable copyWith({
    int? id,
    String? status,
    int? chairs,
    bool? hasHelpRequest,
    bool? isMerged,
    List<int>? mergedTableIds,
    bool? isSelected,
  }) {
    return RestaurantTable(
      id: id ?? this.id,
      status: status ?? this.status,
      chairs: chairs ?? this.chairs,
      hasHelpRequest: hasHelpRequest ?? this.hasHelpRequest,
      isMerged: isMerged ?? this.isMerged,
      mergedTableIds: mergedTableIds ?? this.mergedTableIds,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

class OrderItem {
  final int id;
  final String name;
  final double price;
  final int quantity;
  final List<String> addOns;
  final String category;

  OrderItem({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
    this.addOns = const [],
    required this.category,
  });

  OrderItem copyWith({
    int? id,
    String? name,
    double? price,
    int? quantity,
    List<String>? addOns,
    String? category,
  }) {
    return OrderItem(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      addOns: addOns ?? this.addOns,
      category: category ?? this.category,
    );
  }

  double get lineTotal => price * quantity;
}

class Order {
  final int id;
  final int tableId;
  final List<OrderItem> items;
  final DateTime startTime;
  final String status;

  Order({
    required this.id,
    required this.tableId,
    required this.items,
    required this.startTime,
    required this.status,
  });

  double get subtotal => items.fold(0, (sum, item) => sum + item.lineTotal);
  double get serviceCharge => subtotal * 0.1; // 10% service
  double get total => subtotal + serviceCharge;
  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);
}

class MenuItem {
  final int id;
  final String name;
  final double price;
  final String category;
  final String description;
  final List<AddOn> addOns;

  MenuItem({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.description,
    this.addOns = const [],
  });
}

class AddOn {
  final int id;
  final String name;
  final double price;
  final bool isMultiSelect;

  AddOn({
    required this.id,
    required this.name,
    required this.price,
    this.isMultiSelect = false,
  });
}

class PendingItem {
  final int id;
  final int tableId;
  final String itemName;
  final int quantity;
  final DateTime requestTime;

  PendingItem({
    required this.id,
    required this.tableId,
    required this.itemName,
    required this.quantity,
    required this.requestTime,
  });
}

class HelpRequest {
  final int tableId;
  final DateTime requestTime;
  final String reason;

  HelpRequest({
    required this.tableId,
    required this.requestTime,
    this.reason = 'General assistance',
  });
}
