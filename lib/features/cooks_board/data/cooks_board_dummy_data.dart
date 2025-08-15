import '../models/cook_models.dart';

class CooksBoardDummyData {
  static List<Cook> getAllCooks() {
    return [
      Cook(
        id: '1',
        name: 'Ahmed Hassan',
        avatarUrl: '',
        tasks: [
          CookTask(
            id: '1',
            orderNumber: '#1042',
            tableNumber: 'T12',
            dishName: 'Grilled Chicken',
            addOns: 'Extra sauce, No onions',
            quantity: 2,
            status: TaskStatus.inProgress,
            assignedAt: DateTime.now().subtract(const Duration(minutes: 15)),
            assignedToCook: '1',
          ),
          CookTask(
            id: '2',
            orderNumber: '#1043',
            tableNumber: 'T8',
            dishName: 'Caesar Salad',
            quantity: 1,
            status: TaskStatus.ready,
            assignedAt: DateTime.now().subtract(const Duration(minutes: 25)),
            assignedToCook: '1',
          ),
        ],
      ),
      Cook(
        id: '2',
        name: 'Sara Mahmoud',
        avatarUrl: '',
        tasks: [
          CookTask(
            id: '3',
            orderNumber: '#1045',
            tableNumber: 'T3',
            dishName: 'Beef Burger',
            addOns: 'Medium rare, Cheese',
            quantity: 2,
            status: TaskStatus.inProgress,
            assignedAt: DateTime.now().subtract(const Duration(minutes: 12)),
            assignedToCook: '2',
          ),
          CookTask(
            id: '4',
            orderNumber: '#1046',
            tableNumber: 'T7',
            dishName: 'Pasta Carbonara',
            quantity: 1,
            status: TaskStatus.inProgress,
            assignedAt: DateTime.now().subtract(const Duration(minutes: 5)),
            assignedToCook: '2',
          ),
          CookTask(
            id: '5',
            orderNumber: '#1050',
            tableNumber: 'T14',
            dishName: 'Pizza Margherita',
            addOns: 'Extra cheese, Thin crust',
            quantity: 2,
            status: TaskStatus.ready,
            assignedAt: DateTime.now().subtract(const Duration(minutes: 7)),
            assignedToCook: '2',
          ),
        ],
      ),
      Cook(
        id: '3',
        name: 'Omar Ali',
        avatarUrl: '',
        tasks: [
          CookTask(
            id: '6',
            orderNumber: '#1048',
            tableNumber: 'T11',
            dishName: 'Vegetable Stir Fry',
            quantity: 2,
            status: TaskStatus.inProgress,
            assignedAt: DateTime.now().subtract(const Duration(minutes: 18)),
            assignedToCook: '3',
          ),
        ],
      ),
      Cook(
        id: '4',
        name: 'Layla Nour',
        avatarUrl: '',
        tasks: [
          CookTask(
            id: '7',
            orderNumber: '#1051',
            tableNumber: 'T9',
            dishName: 'Lamb Kebab',
            quantity: 3,
            status: TaskStatus.inProgress,
            assignedAt: DateTime.now().subtract(const Duration(minutes: 20)),
            assignedToCook: '4',
          ),
          CookTask(
            id: '8',
            orderNumber: '#1052',
            tableNumber: 'T6',
            dishName: 'Greek Salad',
            addOns: 'Extra olives',
            quantity: 1,
            status: TaskStatus.ready,
            assignedAt: DateTime.now().subtract(const Duration(minutes: 4)),
            assignedToCook: '4',
          ),
        ],
      ),
    ];
  }

  static List<CookTask> getUnassignedTasks() {
    return [
      CookTask(
        id: '9',
        orderNumber: '#1047',
        tableNumber: 'T20',
        dishName: 'Seafood Platter',
        addOns: 'No shellfish',
        quantity: 1,
        status: TaskStatus.notStarted,
        assignedAt: DateTime.now().subtract(const Duration(minutes: 3)),
        assignedToCook: null,
      ),
      CookTask(
        id: '10',
        orderNumber: '#1049',
        tableNumber: 'T5',
        dishName: 'Chocolate Cake',
        quantity: 1,
        status: TaskStatus.notStarted,
        assignedAt: DateTime.now().subtract(const Duration(minutes: 30)),
        assignedToCook: null,
      ),
      CookTask(
        id: '11',
        orderNumber: '#1053',
        tableNumber: 'T16',
        dishName: 'Fish Tacos',
        addOns: 'Spicy sauce',
        quantity: 3,
        status: TaskStatus.notStarted,
        assignedAt: DateTime.now().subtract(const Duration(minutes: 8)),
        assignedToCook: null,
      ),
      CookTask(
        id: '12',
        orderNumber: '#1054',
        tableNumber: 'T22',
        dishName: 'Chicken Wings',
        quantity: 2,
        status: TaskStatus.notStarted,
        assignedAt: DateTime.now().subtract(const Duration(minutes: 12)),
        assignedToCook: null,
      ),
      CookTask(
        id: '13',
        orderNumber: '#1055',
        tableNumber: 'T4',
        dishName: 'Mushroom Risotto',
        addOns: 'Extra parmesan',
        quantity: 1,
        status: TaskStatus.notStarted,
        assignedAt: DateTime.now().subtract(const Duration(minutes: 6)),
        assignedToCook: null,
      ),
    ];
  }

  static List<CookTask> getFilteredTasks(
    List<Cook> cooks,
    TaskStatus? statusFilter,
    String searchQuery,
  ) {
    final allTasks = cooks.expand((cook) => cook.tasks).toList();

    var filtered = allTasks;

    if (statusFilter != null) {
      filtered = filtered.where((task) => task.status == statusFilter).toList();
    }

    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (task) =>
                task.dishName.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                task.orderNumber.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    return filtered;
  }
}
