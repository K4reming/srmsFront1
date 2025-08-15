import 'waiter_models.dart';

class WaiterDummyData {
  static List<RestaurantTable> get tables => [
    RestaurantTable(id: 1, status: 'Vacant', chairs: 4),
    RestaurantTable(id: 2, status: 'Occupied', chairs: 2, hasHelpRequest: true),
    RestaurantTable(id: 3, status: 'Cleaning', chairs: 6),
    RestaurantTable(id: 4, status: 'Vacant', chairs: 4),
    RestaurantTable(id: 5, status: 'Occupied', chairs: 8),
    RestaurantTable(id: 6, status: 'Closed', chairs: 2),
    RestaurantTable(id: 7, status: 'Vacant', chairs: 4, hasHelpRequest: true),
    RestaurantTable(id: 8, status: 'Occupied', chairs: 6),
    RestaurantTable(id: 9, status: 'Vacant', chairs: 4),
    RestaurantTable(id: 10, status: 'Occupied', chairs: 2),
    RestaurantTable(id: 11, status: 'Vacant', chairs: 8),
    RestaurantTable(id: 12, status: 'Cleaning', chairs: 4),
  ];

  static List<MenuItem> get menuItems => [
    MenuItem(
      id: 1,
      name: 'Grilled Chicken',
      price: 25.99,
      category: 'Main Course',
      description: 'Tender grilled chicken breast with herbs',
      addOns: [
        AddOn(id: 1, name: 'Extra Sauce', price: 2.50),
        AddOn(id: 2, name: 'Side Salad', price: 4.99),
        AddOn(id: 3, name: 'Spice Level', price: 0, isMultiSelect: false),
      ],
    ),
    MenuItem(
      id: 2,
      name: 'Caesar Salad',
      price: 12.99,
      category: 'Appetizer',
      description: 'Fresh romaine lettuce with caesar dressing',
      addOns: [
        AddOn(id: 4, name: 'Extra Chicken', price: 5.00),
        AddOn(id: 5, name: 'Extra Croutons', price: 1.50),
      ],
    ),
    MenuItem(
      id: 3,
      name: 'Margherita Pizza',
      price: 18.99,
      category: 'Pizza',
      description: 'Classic pizza with tomato, mozzarella, and basil',
      addOns: [
        AddOn(id: 6, name: 'Extra Cheese', price: 3.00),
        AddOn(id: 7, name: 'Mushrooms', price: 2.50),
        AddOn(id: 8, name: 'Pepperoni', price: 3.50),
      ],
    ),
    MenuItem(
      id: 4,
      name: 'Fish & Chips',
      price: 22.50,
      category: 'Main Course',
      description: 'Beer-battered fish with golden fries',
      addOns: [
        AddOn(id: 9, name: 'Mushy Peas', price: 2.00),
        AddOn(id: 10, name: 'Tartar Sauce', price: 1.50),
      ],
    ),
    MenuItem(
      id: 5,
      name: 'Chocolate Cake',
      price: 8.99,
      category: 'Dessert',
      description: 'Rich chocolate cake with vanilla ice cream',
      addOns: [
        AddOn(id: 11, name: 'Extra Ice Cream', price: 2.50),
        AddOn(id: 12, name: 'Berry Sauce', price: 1.99),
      ],
    ),
    MenuItem(
      id: 6,
      name: 'Cappuccino',
      price: 4.50,
      category: 'Beverage',
      description: 'Rich espresso with steamed milk foam',
      addOns: [
        AddOn(id: 13, name: 'Extra Shot', price: 1.50),
        AddOn(id: 14, name: 'Vanilla Syrup', price: 0.75),
        AddOn(id: 15, name: 'Almond Milk', price: 0.50),
      ],
    ),
  ];

  static List<Order> get activeOrders => [
    Order(
      id: 1,
      tableId: 2,
      startTime: DateTime.now().subtract(const Duration(minutes: 15)),
      status: 'In Progress',
      items: [
        OrderItem(
          id: 1,
          name: 'Grilled Chicken',
          price: 25.99,
          quantity: 2,
          category: 'Main Course',
        ),
        OrderItem(
          id: 2,
          name: 'Caesar Salad',
          price: 12.99,
          quantity: 1,
          category: 'Appetizer',
        ),
      ],
    ),
    Order(
      id: 2,
      tableId: 5,
      startTime: DateTime.now().subtract(const Duration(minutes: 32)),
      status: 'Ready',
      items: [
        OrderItem(
          id: 3,
          name: 'Margherita Pizza',
          price: 18.99,
          quantity: 1,
          category: 'Pizza',
        ),
        OrderItem(
          id: 4,
          name: 'Cappuccino',
          price: 4.50,
          quantity: 2,
          category: 'Beverage',
        ),
      ],
    ),
    Order(
      id: 3,
      tableId: 8,
      startTime: DateTime.now().subtract(const Duration(minutes: 8)),
      status: 'In Progress',
      items: [
        OrderItem(
          id: 5,
          name: 'Fish & Chips',
          price: 22.50,
          quantity: 1,
          category: 'Main Course',
        ),
        OrderItem(
          id: 6,
          name: 'Chocolate Cake',
          price: 8.99,
          quantity: 1,
          category: 'Dessert',
        ),
      ],
    ),
    Order(
      id: 4,
      tableId: 10,
      startTime: DateTime.now().subtract(const Duration(minutes: 25)),
      status: 'In Progress',
      items: [
        OrderItem(
          id: 7,
          name: 'Caesar Salad',
          price: 12.99,
          quantity: 2,
          category: 'Appetizer',
        ),
      ],
    ),
  ];

  static List<PendingItem> get pendingItems => [
    PendingItem(
      id: 1,
      tableId: 2,
      itemName: 'Extra Bread',
      quantity: 1,
      requestTime: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    PendingItem(
      id: 2,
      tableId: 5,
      itemName: 'Hot Sauce',
      quantity: 2,
      requestTime: DateTime.now().subtract(const Duration(minutes: 12)),
    ),
    PendingItem(
      id: 3,
      tableId: 8,
      itemName: 'Lemon Wedge',
      quantity: 3,
      requestTime: DateTime.now().subtract(const Duration(minutes: 3)),
    ),
  ];

  static List<HelpRequest> get helpRequests => [
    HelpRequest(
      tableId: 2,
      requestTime: DateTime.now().subtract(const Duration(minutes: 8)),
      reason: 'Need assistance with order',
    ),
    HelpRequest(
      tableId: 7,
      requestTime: DateTime.now().subtract(const Duration(minutes: 15)),
      reason: 'Request for bill',
    ),
  ];
}
