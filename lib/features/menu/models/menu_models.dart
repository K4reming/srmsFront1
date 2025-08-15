class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String imageUrl;
  final bool isAvailable;
  final bool isFeatured;
  final bool isVegetarian;
  final bool isVegan;
  final bool isGlutenFree;
  final List<String> allergens;
  final int spiceLevel;
  final double rating;
  final int preparationTime; // in minutes
  final List<String> ingredients;
  final Map<String, String> nutritionalInfo;

  const MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    this.imageUrl = '',
    this.isAvailable = true,
    this.isFeatured = false,
    this.isVegetarian = false,
    this.isVegan = false,
    this.isGlutenFree = false,
    this.allergens = const [],
    this.spiceLevel = 0,
    this.rating = 0.0,
    this.preparationTime = 15,
    this.ingredients = const [],
    this.nutritionalInfo = const {},
  });

  MenuItem copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    String? imageUrl,
    bool? isAvailable,
    bool? isFeatured,
    bool? isVegetarian,
    bool? isVegan,
    bool? isGlutenFree,
    List<String>? allergens,
    int? spiceLevel,
    double? rating,
    int? preparationTime,
    List<String>? ingredients,
    Map<String, String>? nutritionalInfo,
  }) {
    return MenuItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      isAvailable: isAvailable ?? this.isAvailable,
      isFeatured: isFeatured ?? this.isFeatured,
      isVegetarian: isVegetarian ?? this.isVegetarian,
      isVegan: isVegan ?? this.isVegan,
      isGlutenFree: isGlutenFree ?? this.isGlutenFree,
      allergens: allergens ?? this.allergens,
      spiceLevel: spiceLevel ?? this.spiceLevel,
      rating: rating ?? this.rating,
      preparationTime: preparationTime ?? this.preparationTime,
      ingredients: ingredients ?? this.ingredients,
      nutritionalInfo: nutritionalInfo ?? this.nutritionalInfo,
    );
  }
}

class MenuCategory {
  final String id;
  final String name;
  final String description;
  final String iconName;
  final int sortOrder;
  final bool isActive;

  const MenuCategory({
    required this.id,
    required this.name,
    required this.description,
    required this.iconName,
    this.sortOrder = 0,
    this.isActive = true,
  });
}

class MenuFilters {
  final List<String> categories;
  final double minPrice;
  final double maxPrice;
  final bool showAvailableOnly;
  final bool showFeaturedOnly;
  final List<String> dietaryFilters;
  final int maxSpiceLevel;

  const MenuFilters({
    this.categories = const [],
    this.minPrice = 0.0,
    this.maxPrice = 100.0,
    this.showAvailableOnly = false,
    this.showFeaturedOnly = false,
    this.dietaryFilters = const [],
    this.maxSpiceLevel = 5,
  });

  MenuFilters copyWith({
    List<String>? categories,
    double? minPrice,
    double? maxPrice,
    bool? showAvailableOnly,
    bool? showFeaturedOnly,
    List<String>? dietaryFilters,
    int? maxSpiceLevel,
  }) {
    return MenuFilters(
      categories: categories ?? this.categories,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      showAvailableOnly: showAvailableOnly ?? this.showAvailableOnly,
      showFeaturedOnly: showFeaturedOnly ?? this.showFeaturedOnly,
      dietaryFilters: dietaryFilters ?? this.dietaryFilters,
      maxSpiceLevel: maxSpiceLevel ?? this.maxSpiceLevel,
    );
  }
}
