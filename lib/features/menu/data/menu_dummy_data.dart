import '../models/menu_models.dart';

class MenuDummyData {
  static final List<MenuCategory> _categories = [
    const MenuCategory(
      id: 'appetizers',
      name: 'Appetizers',
      description: 'Start your meal with our delicious appetizers',
      iconName: 'local_dining',
      sortOrder: 1,
    ),
    const MenuCategory(
      id: 'mains',
      name: 'Main Courses',
      description: 'Hearty and satisfying main dishes',
      iconName: 'restaurant',
      sortOrder: 2,
    ),
    const MenuCategory(
      id: 'desserts',
      name: 'Desserts',
      description: 'Sweet endings to your perfect meal',
      iconName: 'cake',
      sortOrder: 3,
    ),
    const MenuCategory(
      id: 'beverages',
      name: 'Beverages',
      description: 'Refreshing drinks and hot beverages',
      iconName: 'local_cafe',
      sortOrder: 4,
    ),
    const MenuCategory(
      id: 'specials',
      name: 'Chef Specials',
      description: 'Today\'s special creations by our chef',
      iconName: 'star',
      sortOrder: 5,
    ),
  ];

  static final List<MenuItem> _menuItems = [
    // Appetizers
    const MenuItem(
      id: 'app001',
      name: 'Caesar Salad',
      description:
          'Crisp romaine lettuce with parmesan cheese, croutons and our signature Caesar dressing',
      price: 12.99,
      category: 'appetizers',
      isAvailable: true,
      isFeatured: true,
      isVegetarian: true,
      rating: 4.5,
      preparationTime: 10,
      ingredients: [
        'Romaine lettuce',
        'Parmesan cheese',
        'Croutons',
        'Caesar dressing',
      ],
      spiceLevel: 0,
    ),
    const MenuItem(
      id: 'app002',
      name: 'Buffalo Wings',
      description:
          'Spicy chicken wings served with celery sticks and blue cheese dip',
      price: 15.99,
      category: 'appetizers',
      isAvailable: true,
      rating: 4.3,
      preparationTime: 20,
      ingredients: ['Chicken wings', 'Buffalo sauce', 'Celery', 'Blue cheese'],
      spiceLevel: 3,
    ),
    const MenuItem(
      id: 'app003',
      name: 'Vegetable Spring Rolls',
      description:
          'Crispy spring rolls filled with fresh vegetables, served with sweet and sour sauce',
      price: 10.99,
      category: 'appetizers',
      isAvailable: true,
      isVegetarian: true,
      isVegan: true,
      rating: 4.1,
      preparationTime: 15,
      ingredients: [
        'Mixed vegetables',
        'Spring roll wrapper',
        'Sweet and sour sauce',
      ],
      spiceLevel: 1,
    ),

    // Main Courses
    const MenuItem(
      id: 'main001',
      name: 'Grilled Salmon',
      description:
          'Fresh Atlantic salmon grilled to perfection, served with roasted vegetables and lemon butter sauce',
      price: 28.99,
      category: 'mains',
      isAvailable: true,
      isFeatured: true,
      isGlutenFree: true,
      rating: 4.7,
      preparationTime: 25,
      ingredients: [
        'Atlantic salmon',
        'Mixed vegetables',
        'Lemon butter sauce',
      ],
      spiceLevel: 0,
    ),
    const MenuItem(
      id: 'main002',
      name: 'Beef Steak',
      description:
          'Prime cut ribeye steak cooked to your preference, served with mashed potatoes and seasonal vegetables',
      price: 35.99,
      category: 'mains',
      isAvailable: true,
      rating: 4.8,
      preparationTime: 30,
      ingredients: ['Ribeye steak', 'Mashed potatoes', 'Seasonal vegetables'],
      spiceLevel: 0,
    ),
    const MenuItem(
      id: 'main003',
      name: 'Vegetarian Pasta',
      description:
          'Penne pasta with roasted vegetables in a creamy garlic sauce, topped with fresh herbs',
      price: 18.99,
      category: 'mains',
      isAvailable: true,
      isVegetarian: true,
      rating: 4.4,
      preparationTime: 20,
      ingredients: [
        'Penne pasta',
        'Roasted vegetables',
        'Garlic cream sauce',
        'Fresh herbs',
      ],
      spiceLevel: 1,
    ),
    const MenuItem(
      id: 'main004',
      name: 'Chicken Curry',
      description:
          'Tender chicken pieces in a rich and aromatic curry sauce, served with basmati rice',
      price: 22.99,
      category: 'mains',
      isAvailable: false, // Out of stock
      isGlutenFree: true,
      rating: 4.6,
      preparationTime: 35,
      ingredients: [
        'Chicken breast',
        'Curry sauce',
        'Basmati rice',
        'Indian spices',
      ],
      spiceLevel: 4,
    ),

    // Desserts
    const MenuItem(
      id: 'dess001',
      name: 'Chocolate Lava Cake',
      description:
          'Warm chocolate cake with a molten chocolate center, served with vanilla ice cream',
      price: 9.99,
      category: 'desserts',
      isAvailable: true,
      isFeatured: true,
      isVegetarian: true,
      rating: 4.9,
      preparationTime: 15,
      ingredients: ['Dark chocolate', 'Butter', 'Eggs', 'Vanilla ice cream'],
      spiceLevel: 0,
    ),
    const MenuItem(
      id: 'dess002',
      name: 'Cheesecake',
      description: 'Classic New York style cheesecake with berry compote',
      price: 8.99,
      category: 'desserts',
      isAvailable: true,
      isVegetarian: true,
      rating: 4.5,
      preparationTime: 5,
      ingredients: ['Cream cheese', 'Graham cracker crust', 'Mixed berries'],
      spiceLevel: 0,
    ),

    // Beverages
    const MenuItem(
      id: 'bev001',
      name: 'Fresh Orange Juice',
      description: 'Freshly squeezed orange juice',
      price: 4.99,
      category: 'beverages',
      isAvailable: true,
      isVegetarian: true,
      isVegan: true,
      isGlutenFree: true,
      rating: 4.2,
      preparationTime: 5,
      ingredients: ['Fresh oranges'],
      spiceLevel: 0,
    ),
    const MenuItem(
      id: 'bev002',
      name: 'Cappuccino',
      description: 'Espresso with steamed milk and milk foam',
      price: 5.99,
      category: 'beverages',
      isAvailable: true,
      isVegetarian: true,
      rating: 4.4,
      preparationTime: 8,
      ingredients: ['Espresso', 'Steamed milk'],
      spiceLevel: 0,
    ),

    // Chef Specials
    const MenuItem(
      id: 'spec001',
      name: 'Chef\'s Special Platter',
      description:
          'A combination of today\'s finest selections chosen by our head chef',
      price: 42.99,
      category: 'specials',
      isAvailable: true,
      isFeatured: true,
      rating: 4.8,
      preparationTime: 40,
      ingredients: ['Seasonal ingredients', 'Chef\'s selection'],
      spiceLevel: 2,
    ),
  ];

  static List<MenuCategory> getCategories() {
    return List.unmodifiable(_categories);
  }

  static List<MenuItem> getAllMenuItems() {
    return List.unmodifiable(_menuItems);
  }

  static List<MenuItem> getItemsByCategory(String categoryId) {
    return _menuItems.where((item) => item.category == categoryId).toList();
  }

  static List<MenuItem> getFeaturedItems() {
    return _menuItems.where((item) => item.isFeatured).toList();
  }

  static List<MenuItem> getAvailableItems() {
    return _menuItems.where((item) => item.isAvailable).toList();
  }

  static List<MenuItem> searchItems(String query) {
    if (query.isEmpty) return getAllMenuItems();

    final lowerQuery = query.toLowerCase();
    return _menuItems.where((item) {
      return item.name.toLowerCase().contains(lowerQuery) ||
          item.description.toLowerCase().contains(lowerQuery) ||
          item.ingredients.any(
            (ingredient) => ingredient.toLowerCase().contains(lowerQuery),
          );
    }).toList();
  }

  static MenuItem? getItemById(String id) {
    try {
      return _menuItems.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }
}
