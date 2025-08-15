import 'package:flutter/material.dart';
import '../models/dining_models.dart';

class TableUtils {
  // Get color for table status
  static Color getStatusColor(TableStatus status) {
    switch (status) {
      case TableStatus.available:
        return Colors.green;
      case TableStatus.reserved:
        return Colors.orange;
      case TableStatus.occupied:
        return Colors.red;
      case TableStatus.cleaning:
        return Colors.blueGrey;
    }
  }

  // Get status display text
  static String getStatusText(TableStatus status) {
    switch (status) {
      case TableStatus.available:
        return 'Available';
      case TableStatus.reserved:
        return 'Reserved';
      case TableStatus.occupied:
        return 'Occupied';
      case TableStatus.cleaning:
        return 'Cleaning';
    }
  }

  // Calculate total chairs for merged parent including children
  static int getTotalChairs(DiningTable table, List<DiningTable> allTables) {
    if (!table.isMergedParent) return table.chairs;

    int totalChairs = table.chairs;
    for (String childId in table.mergedChildren) {
      final childTable = allTables.firstWhere(
        (t) => t.id == childId,
        orElse: () => DiningTable(
          id: '',
          name: '',
          status: TableStatus.available,
          chairs: 0,
        ),
      );
      totalChairs += childTable.chairs;
    }
    return totalChairs;
  }

  // Check if table can be selected for merging
  static bool canSelectForMerge(DiningTable table) {
    return !table.isHidden && !table.isMergedParent && table.mergedWith == null;
  }

  // Get merged display name (parent + children count)
  static String getMergedDisplayName(DiningTable table) {
    if (!table.isMergedParent) return table.name;
    return '${table.name} (+${table.mergedChildren.length})';
  }

  // Generate unique ID
  static String generateId(String prefix) {
    return '$prefix-${DateTime.now().millisecondsSinceEpoch}';
  }

  // Validate table name
  static String? validateTableName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Table name is required';
    }
    return null;
  }

  // Validate chairs count
  static String? validateChairs(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Chairs count is required';
    }
    final chairs = int.tryParse(value);
    if (chairs == null || chairs < 1 || chairs > 12) {
      return 'Chairs must be between 1 and 12';
    }
    return null;
  }

  // Validate guest ID
  static String? validateGuestId(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Guest ID is required';
    }
    return null;
  }

  // Validate guest name
  static String? validateGuestName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Guest name is required';
    }
    return null;
  }

  // Validate order quantity
  static String? validateQuantity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Quantity is required';
    }
    final qty = int.tryParse(value);
    if (qty == null || qty < 1) {
      return 'Quantity must be at least 1';
    }
    return null;
  }

  // Validate price
  static String? validatePrice(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Price is required';
    }
    final price = double.tryParse(value);
    if (price == null || price < 0) {
      return 'Price must be 0 or greater';
    }
    return null;
  }

  // Format currency
  static String formatCurrency(double amount) {
    return '${amount.toStringAsFixed(2)} JD';
  }

  // Format date time
  static String formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  // Get guest count display
  static String getGuestCountText(int count) {
    if (count == 0) return '';
    return 'Guests: $count';
  }
}
