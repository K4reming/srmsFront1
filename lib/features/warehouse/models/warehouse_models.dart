import 'package:flutter/material.dart';

enum ItemCategory { all, produce, meat, dairy, dry, beverages, condiments }

extension ItemCategoryExtension on ItemCategory {
  String get displayName {
    switch (this) {
      case ItemCategory.all:
        return 'All Categories';
      case ItemCategory.produce:
        return 'Produce';
      case ItemCategory.meat:
        return 'Meat & Poultry';
      case ItemCategory.dairy:
        return 'Dairy';
      case ItemCategory.dry:
        return 'Dry Goods';
      case ItemCategory.beverages:
        return 'Beverages';
      case ItemCategory.condiments:
        return 'Condiments';
    }
  }
}

enum StorageSection { all, a, b, c, cold, freezer, dry }

extension StorageSectionExtension on StorageSection {
  String get displayName {
    switch (this) {
      case StorageSection.all:
        return 'All Sections';
      case StorageSection.a:
        return 'Section A';
      case StorageSection.b:
        return 'Section B';
      case StorageSection.c:
        return 'Section C';
      case StorageSection.cold:
        return 'Cold Storage';
      case StorageSection.freezer:
        return 'Freezer';
      case StorageSection.dry:
        return 'Dry Storage';
    }
  }
}

enum RequestStatus { pending, inProgress, completed, cancelled }

extension RequestStatusExtension on RequestStatus {
  String get displayName {
    switch (this) {
      case RequestStatus.pending:
        return 'Pending';
      case RequestStatus.inProgress:
        return 'In Progress';
      case RequestStatus.completed:
        return 'Completed';
      case RequestStatus.cancelled:
        return 'Cancelled';
    }
  }

  IconData get icon {
    switch (this) {
      case RequestStatus.pending:
        return Icons.schedule;
      case RequestStatus.inProgress:
        return Icons.sync;
      case RequestStatus.completed:
        return Icons.check_circle;
      case RequestStatus.cancelled:
        return Icons.cancel;
    }
  }

  Color get color {
    switch (this) {
      case RequestStatus.pending:
        return Colors.orange;
      case RequestStatus.inProgress:
        return Colors.blue;
      case RequestStatus.completed:
        return Colors.green;
      case RequestStatus.cancelled:
        return Colors.red;
    }
  }
}

enum StockLevel { ok, low, critical }

class WarehouseItem {
  final String id;
  final String name;
  final String sku;
  final ItemCategory category;
  final StorageSection section;
  final String aisle;
  final String bin;
  final double currentQty;
  final double minQty;
  final String unit;
  final String supplier;
  final DateTime expiryDate;

  const WarehouseItem({
    required this.id,
    required this.name,
    required this.sku,
    required this.category,
    required this.section,
    required this.aisle,
    required this.bin,
    required this.currentQty,
    required this.minQty,
    required this.unit,
    required this.supplier,
    required this.expiryDate,
  });

  StockLevel get stockLevel {
    if (currentQty <= minQty * 0.5) return StockLevel.critical;
    if (currentQty <= minQty) return StockLevel.low;
    return StockLevel.ok;
  }

  bool get isExpiringSoon {
    final daysUntilExpiry = expiryDate.difference(DateTime.now()).inDays;
    return daysUntilExpiry <= 7 && daysUntilExpiry >= 0;
  }

  bool get isExpired {
    return expiryDate.isBefore(DateTime.now());
  }

  int get daysUntilExpiry {
    return expiryDate.difference(DateTime.now()).inDays;
  }

  IconData get categoryIcon {
    switch (category) {
      case ItemCategory.produce:
        return Icons.eco;
      case ItemCategory.meat:
        return Icons.restaurant;
      case ItemCategory.dairy:
        return Icons.local_drink;
      case ItemCategory.dry:
        return Icons.grain;
      case ItemCategory.beverages:
        return Icons.local_cafe;
      case ItemCategory.condiments:
        return Icons.palette;
      default:
        return Icons.inventory_2;
    }
  }

  String get categoryName {
    switch (category) {
      case ItemCategory.produce:
        return 'Produce';
      case ItemCategory.meat:
        return 'Meat';
      case ItemCategory.dairy:
        return 'Dairy';
      case ItemCategory.dry:
        return 'Dry Goods';
      case ItemCategory.beverages:
        return 'Beverages';
      case ItemCategory.condiments:
        return 'Condiments';
      default:
        return 'All';
    }
  }

  double get suggestedOrderQty {
    return (minQty * 2) - currentQty;
  }
}

class RequestItem {
  final String itemName;
  final double quantity;
  final String unit;
  final bool isAvailable;
  final String? notes;

  const RequestItem({
    required this.itemName,
    required this.quantity,
    required this.unit,
    this.isAvailable = true,
    this.notes,
  });
}

class KitchenRequest {
  final String id;
  final String requestedBy;
  final DateTime requestDate;
  final RequestStatus status;
  final String notes;
  final List<RequestItem> items;
  final bool isUrgent;

  const KitchenRequest({
    required this.id,
    required this.requestedBy,
    required this.requestDate,
    required this.status,
    required this.items,
    this.notes = '',
    this.isUrgent = false,
  });

  KitchenRequest copyWith({
    String? id,
    String? requestedBy,
    DateTime? requestDate,
    RequestStatus? status,
    String? notes,
    List<RequestItem>? items,
    bool? isUrgent,
  }) {
    return KitchenRequest(
      id: id ?? this.id,
      requestedBy: requestedBy ?? this.requestedBy,
      requestDate: requestDate ?? this.requestDate,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      items: items ?? this.items,
      isUrgent: isUrgent ?? this.isUrgent,
    );
  }
}

class WarehouseStats {
  final int totalItems;
  final int lowStockItems;
  final int expiringSoonItems;

  const WarehouseStats({
    required this.totalItems,
    required this.lowStockItems,
    required this.expiringSoonItems,
  });
}

class WarehouseDummyData {
  static WarehouseStats getStats() {
    final items = getItems();
    return WarehouseStats(
      totalItems: items.length,
      lowStockItems: items
          .where((item) => item.stockLevel != StockLevel.ok)
          .length,
      expiringSoonItems: items.where((item) => item.isExpiringSoon).length,
    );
  }

  static List<WarehouseItem> getItems() {
    return [
      WarehouseItem(
        id: '1',
        name: 'Fresh Tomatoes',
        sku: 'PROD-001',
        category: ItemCategory.produce,
        section: StorageSection.cold,
        aisle: 'A-12',
        bin: 'Bin 07',
        currentQty: 45.5,
        minQty: 50.0,
        unit: 'kg',
        supplier: 'Fresh Valley Farms',
        expiryDate: DateTime.now().add(const Duration(days: 3)),
      ),
      WarehouseItem(
        id: '2',
        name: 'Chicken Breast',
        sku: 'MEAT-015',
        category: ItemCategory.meat,
        section: StorageSection.freezer,
        aisle: 'F-05',
        bin: 'Bin 12',
        currentQty: 12.0,
        minQty: 25.0,
        unit: 'kg',
        supplier: 'Premium Poultry Co.',
        expiryDate: DateTime.now().add(const Duration(days: 14)),
      ),
      WarehouseItem(
        id: '3',
        name: 'Olive Oil Extra Virgin',
        sku: 'DRY-032',
        category: ItemCategory.condiments,
        section: StorageSection.dry,
        aisle: 'D-08',
        bin: 'Bin 15',
        currentQty: 8.5,
        minQty: 12.0,
        unit: 'L',
        supplier: 'Mediterranean Imports',
        expiryDate: DateTime.now().add(const Duration(days: 180)),
      ),
      WarehouseItem(
        id: '4',
        name: 'Whole Milk',
        sku: 'DAIRY-007',
        category: ItemCategory.dairy,
        section: StorageSection.cold,
        aisle: 'C-03',
        bin: 'Bin 04',
        currentQty: 24.0,
        minQty: 20.0,
        unit: 'L',
        supplier: 'Local Dairy Farm',
        expiryDate: DateTime.now().add(const Duration(days: 5)),
      ),
      WarehouseItem(
        id: '5',
        name: 'All-Purpose Flour',
        sku: 'DRY-001',
        category: ItemCategory.dry,
        section: StorageSection.dry,
        aisle: 'D-01',
        bin: 'Bin 01',
        currentQty: 45.0,
        minQty: 30.0,
        unit: 'kg',
        supplier: 'Golden Grain Mills',
        expiryDate: DateTime.now().add(const Duration(days: 90)),
      ),
      WarehouseItem(
        id: '6',
        name: 'Fresh Basil',
        sku: 'PROD-025',
        category: ItemCategory.produce,
        section: StorageSection.cold,
        aisle: 'A-15',
        bin: 'Bin 03',
        currentQty: 2.5,
        minQty: 5.0,
        unit: 'kg',
        supplier: 'Herb Gardens Ltd',
        expiryDate: DateTime.now().add(const Duration(days: 2)),
      ),
      WarehouseItem(
        id: '7',
        name: 'Sea Salt',
        sku: 'COND-012',
        category: ItemCategory.condiments,
        section: StorageSection.dry,
        aisle: 'D-10',
        bin: 'Bin 08',
        currentQty: 15.0,
        minQty: 10.0,
        unit: 'kg',
        supplier: 'Ocean Harvest',
        expiryDate: DateTime.now().add(const Duration(days: 365)),
      ),
      WarehouseItem(
        id: '8',
        name: 'Premium Coffee Beans',
        sku: 'BEV-003',
        category: ItemCategory.beverages,
        section: StorageSection.dry,
        aisle: 'D-12',
        bin: 'Bin 20',
        currentQty: 6.0,
        minQty: 15.0,
        unit: 'kg',
        supplier: 'Mountain Peak Coffee',
        expiryDate: DateTime.now().add(const Duration(days: 60)),
      ),
    ];
  }

  static List<KitchenRequest> getKitchenRequests() {
    return [
      KitchenRequest(
        id: 'REQ-001',
        requestedBy: 'Chef Marco',
        requestDate: DateTime.now().subtract(const Duration(hours: 2)),
        status: RequestStatus.pending,
        isUrgent: true,
        notes: 'Needed for lunch prep - high priority',
        items: [
          const RequestItem(
            itemName: 'Fresh Tomatoes',
            quantity: 5.0,
            unit: 'kg',
            isAvailable: true,
          ),
          const RequestItem(
            itemName: 'Basil Leaves',
            quantity: 0.5,
            unit: 'kg',
            isAvailable: true,
          ),
        ],
      ),
      KitchenRequest(
        id: 'REQ-002',
        requestedBy: 'Chef Sarah',
        requestDate: DateTime.now().subtract(const Duration(hours: 1)),
        status: RequestStatus.inProgress,
        isUrgent: false,
        notes: 'For tonight\'s dinner service',
        items: [
          const RequestItem(
            itemName: 'Chicken Breast',
            quantity: 8.0,
            unit: 'kg',
            isAvailable: true,
          ),
          const RequestItem(
            itemName: 'Garlic',
            quantity: 0.2,
            unit: 'kg',
            isAvailable: true,
          ),
          const RequestItem(
            itemName: 'Olive Oil',
            quantity: 1.0,
            unit: 'L',
            isAvailable: false,
            notes: 'Currently out of stock',
          ),
        ],
      ),
      KitchenRequest(
        id: 'REQ-003',
        requestedBy: 'Chef Anna',
        requestDate: DateTime.now().subtract(const Duration(hours: 4)),
        status: RequestStatus.completed,
        isUrgent: false,
        notes: 'Completed - delivered at 10:30 AM',
        items: [
          const RequestItem(
            itemName: 'Fresh Basil',
            quantity: 1.0,
            unit: 'kg',
            isAvailable: true,
          ),
          const RequestItem(
            itemName: 'Mozzarella',
            quantity: 2.0,
            unit: 'kg',
            isAvailable: true,
          ),
        ],
      ),
      KitchenRequest(
        id: 'REQ-004',
        requestedBy: 'Chef Roberto',
        requestDate: DateTime.now().subtract(const Duration(minutes: 30)),
        status: RequestStatus.pending,
        isUrgent: true,
        notes: 'Urgent - running low on dressing ingredients',
        items: [
          const RequestItem(
            itemName: 'Olive Oil Extra Virgin',
            quantity: 2.0,
            unit: 'L',
            isAvailable: true,
          ),
          const RequestItem(
            itemName: 'Balsamic Vinegar',
            quantity: 0.5,
            unit: 'L',
            isAvailable: true,
          ),
        ],
      ),
      KitchenRequest(
        id: 'REQ-005',
        requestedBy: 'Chef Luis',
        requestDate: DateTime.now().subtract(const Duration(hours: 6)),
        status: RequestStatus.cancelled,
        isUrgent: false,
        notes: 'Recipe changed - no longer needed',
        items: [
          const RequestItem(
            itemName: 'Red Wine',
            quantity: 1.0,
            unit: 'bottle',
            isAvailable: true,
          ),
        ],
      ),
    ];
  }

  static List<WarehouseItem> getLowStockItems() {
    return getItems()
        .where((item) => item.stockLevel != StockLevel.ok)
        .toList();
  }
}

// Alias for backward compatibility
class DummyData {
  static WarehouseStats get stats => WarehouseDummyData.getStats();
  static List<WarehouseItem> get items => WarehouseDummyData.getItems();
  static List<KitchenRequest> get kitchenRequests =>
      WarehouseDummyData.getKitchenRequests();
  static List<WarehouseItem> get lowStockItems =>
      WarehouseDummyData.getLowStockItems();
}
