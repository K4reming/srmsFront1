import '../models/dining_models.dart';

class MockDataService {
  static List<DiningTable> getMockTables() {
    final now = DateTime.now();

    return [
      DiningTable(
        id: 'T-01',
        name: 'T-01',
        status: TableStatus.available,
        chairs: 4,
        notes: 'Window table with nice view',
        history: [
          TableHistoryEntry(
            id: 'H-001',
            timestamp: now.subtract(const Duration(hours: 2)),
            type: HistoryEntryType.statusChange,
            description: 'Table cleaned and made available',
          ),
        ],
      ),
      DiningTable(
        id: 'T-02',
        name: 'T-02',
        status: TableStatus.occupied,
        chairs: 6,
        notes: 'Family table',
        seatedGuests: [
          Guest(
            id: 'C-1023',
            name: 'Ahmad Ali',
            phone: '+9627xxxxxxx',
            pastOrders: [
              Order(
                orderId: 'O-1001',
                date: now.subtract(const Duration(days: 3)),
                items: [
                  OrderItem(name: 'Mansaf', quantity: 1, unitPrice: 15.50),
                  OrderItem(name: 'Tea', quantity: 2, unitPrice: 2.00),
                ],
                total: 19.50,
                note: 'Extra rice please',
              ),
              Order(
                orderId: 'O-1012',
                date: now.subtract(const Duration(days: 1)),
                items: [
                  OrderItem(name: 'Kebab', quantity: 2, unitPrice: 12.00),
                  OrderItem(name: 'Fattoush', quantity: 1, unitPrice: 6.50),
                ],
                total: 30.50,
              ),
            ],
            pastNotes: ['Allergic to nuts', 'Prefers spicy food'],
          ),
          Guest(
            id: 'C-1055',
            name: 'Sara Y.',
            phone: '+96279xxxxxx',
            pastOrders: [],
            pastNotes: [],
          ),
        ],
        history: [
          TableHistoryEntry(
            id: 'H-002',
            timestamp: now.subtract(const Duration(minutes: 30)),
            type: HistoryEntryType.guestSeated,
            description: 'Ahmad Ali and Sara Y. seated',
          ),
        ],
      ),
      DiningTable(
        id: 'T-03',
        name: 'T-03',
        status: TableStatus.reserved,
        chairs: 2,
        notes: 'Reserved for VIP guest',
        history: [
          TableHistoryEntry(
            id: 'H-003',
            timestamp: now.subtract(const Duration(hours: 1)),
            type: HistoryEntryType.statusChange,
            description: 'Table reserved for evening booking',
          ),
        ],
      ),
      DiningTable(
        id: 'T-04',
        name: 'T-04',
        status: TableStatus.cleaning,
        chairs: 4,
        notes: 'Needs deep cleaning',
        history: [
          TableHistoryEntry(
            id: 'H-004',
            timestamp: now.subtract(const Duration(minutes: 15)),
            type: HistoryEntryType.statusChange,
            description: 'Started cleaning process',
          ),
        ],
      ),
      DiningTable(
        id: 'T-05',
        name: 'T-05',
        status: TableStatus.reserved,
        chairs: 4,
        notes: 'Birthday celebration',
        seatedGuests: [
          Guest(
            id: 'C-1100',
            name: 'Omar K.',
            phone: null,
            pastOrders: [
              Order(
                orderId: 'O-1090',
                date: now.subtract(const Duration(days: 5)),
                items: [
                  OrderItem(name: 'Mansaf', quantity: 1, unitPrice: 15.50),
                ],
                total: 15.50,
                note: 'Light on salt',
              ),
            ],
            pastNotes: ['Prefers window side', 'Regular customer'],
          ),
        ],
        history: [
          TableHistoryEntry(
            id: 'H-005',
            timestamp: now.subtract(const Duration(hours: 3)),
            type: HistoryEntryType.statusChange,
            description: 'Reserved for birthday party',
          ),
        ],
      ),
      DiningTable(
        id: 'T-06',
        name: 'T-06',
        status: TableStatus.occupied,
        chairs: 3,
        notes: 'Corner table',
        seatedGuests: [
          Guest(
            id: 'C-1200',
            name: 'Layla M.',
            phone: '+96278xxxxxx',
            pastOrders: [
              Order(
                orderId: 'O-1200',
                date: now.subtract(const Duration(hours: 2)),
                items: [
                  OrderItem(name: 'Fattoush', quantity: 1, unitPrice: 6.50),
                  OrderItem(name: 'Tea', quantity: 1, unitPrice: 2.00),
                ],
                total: 8.50,
              ),
            ],
            pastNotes: ['Vegetarian'],
          ),
        ],
        history: [
          TableHistoryEntry(
            id: 'H-006',
            timestamp: now.subtract(const Duration(hours: 1)),
            type: HistoryEntryType.guestSeated,
            description: 'Layla M. seated',
          ),
        ],
      ),
      DiningTable(
        id: 'T-07',
        name: 'T-07',
        status: TableStatus.available,
        chairs: 5,
        notes: 'Large family table',
        history: [
          TableHistoryEntry(
            id: 'H-007',
            timestamp: now.subtract(const Duration(hours: 4)),
            type: HistoryEntryType.statusChange,
            description: 'Table made available after cleaning',
          ),
        ],
      ),
      DiningTable(
        id: 'T-08',
        name: 'T-08',
        status: TableStatus.available,
        chairs: 2,
        notes: 'Intimate dining',
        history: [
          TableHistoryEntry(
            id: 'H-008',
            timestamp: now.subtract(const Duration(hours: 6)),
            type: HistoryEntryType.statusChange,
            description: 'Table reset and available',
          ),
        ],
      ),
      DiningTable(
        id: 'T-09',
        name: 'T-09',
        status: TableStatus.available,
        chairs: 4,
        notes: 'Standard dining table',
        history: [
          TableHistoryEntry(
            id: 'H-009',
            timestamp: now.subtract(const Duration(hours: 5)),
            type: HistoryEntryType.statusChange,
            description: 'Table cleaned and prepared',
          ),
        ],
      ),
      DiningTable(
        id: 'T-10',
        name: 'T-10',
        status: TableStatus.cleaning,
        chairs: 6,
        notes: 'Large group table',
        history: [
          TableHistoryEntry(
            id: 'H-010',
            timestamp: now.subtract(const Duration(minutes: 20)),
            type: HistoryEntryType.statusChange,
            description: 'Started cleaning after large group',
          ),
        ],
      ),
    ];
  }

  static List<String> getMockMenuItems() {
    return [
      'Mansaf',
      'Fattoush',
      'Kebab',
      'Tea',
      'Coffee',
      'Hummus',
      'Tabbouleh',
      'Shawarma',
      'Falafel',
      'Baklava',
    ];
  }
}
