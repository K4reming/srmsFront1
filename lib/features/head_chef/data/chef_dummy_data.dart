import '../models/chef_models.dart';

class ChefDummyData {
  static final List<Recipe> _recipes = [
    Recipe(
      id: 'r001',
      name: 'Truffle Risotto',
      description:
          'Creamy arborio rice with black truffle, parmesan, and white wine',
      price: 28.99,
      category: 'Mains',
      allergens: ['dairy', 'gluten'],
      spiceLevel: 1,
      prepTimeMinutes: 15,
      cookTimeMinutes: 30,
      servingSize: 2,
      costPerServing: 12.50,
      rating: 4.8,
      reviewCount: 127,
      isChefSpecial: true,
      ingredients: [
        RecipeIngredient(name: 'Arborio Rice', quantity: 300, unit: 'g'),
        RecipeIngredient(name: 'Black Truffle', quantity: 50, unit: 'g'),
        RecipeIngredient(name: 'Parmesan Cheese', quantity: 100, unit: 'g'),
        RecipeIngredient(name: 'White Wine', quantity: 200, unit: 'ml'),
        RecipeIngredient(name: 'Vegetable Stock', quantity: 1, unit: 'L'),
        RecipeIngredient(name: 'Onion', quantity: 1, unit: 'piece'),
        RecipeIngredient(name: 'Butter', quantity: 50, unit: 'g'),
      ],
      steps: [
        RecipeStep(
          stepNumber: 1,
          instruction: 'Heat stock in a separate pan and keep warm',
        ),
        RecipeStep(
          stepNumber: 2,
          instruction: 'Sauté diced onion in butter until translucent',
        ),
        RecipeStep(
          stepNumber: 3,
          instruction: 'Add rice and stir for 2 minutes until coated',
        ),
        RecipeStep(
          stepNumber: 4,
          instruction: 'Add white wine and stir until absorbed',
        ),
        RecipeStep(
          stepNumber: 5,
          instruction: 'Add stock gradually, stirring constantly',
        ),
        RecipeStep(
          stepNumber: 6,
          instruction: 'Fold in truffle and parmesan, season and serve',
        ),
      ],
    ),
    Recipe(
      id: 'r002',
      name: 'Salmon Teriyaki',
      description:
          'Grilled salmon with homemade teriyaki glaze and steamed vegetables',
      price: 24.99,
      category: 'Mains',
      allergens: ['fish', 'soy'],
      spiceLevel: 2,
      prepTimeMinutes: 10,
      cookTimeMinutes: 20,
      servingSize: 1,
      costPerServing: 14.20,
      rating: 4.6,
      reviewCount: 89,
      isPopular: true,
      ingredients: [
        RecipeIngredient(name: 'Salmon Fillet', quantity: 200, unit: 'g'),
        RecipeIngredient(name: 'Soy Sauce', quantity: 60, unit: 'ml'),
        RecipeIngredient(name: 'Mirin', quantity: 30, unit: 'ml'),
        RecipeIngredient(name: 'Brown Sugar', quantity: 2, unit: 'tbsp'),
        RecipeIngredient(name: 'Ginger', quantity: 1, unit: 'inch'),
        RecipeIngredient(name: 'Mixed Vegetables', quantity: 150, unit: 'g'),
      ],
      steps: [
        RecipeStep(
          stepNumber: 1,
          instruction: 'Mix soy sauce, mirin, sugar, and grated ginger',
        ),
        RecipeStep(
          stepNumber: 2,
          instruction: 'Marinate salmon in half the sauce for 15 minutes',
        ),
        RecipeStep(
          stepNumber: 3,
          instruction: 'Grill salmon for 4-5 minutes each side',
        ),
        RecipeStep(
          stepNumber: 4,
          instruction: 'Steam vegetables until tender-crisp',
        ),
        RecipeStep(
          stepNumber: 5,
          instruction: 'Glaze salmon with remaining sauce and serve',
        ),
      ],
    ),
    Recipe(
      id: 'r003',
      name: 'Chocolate Soufflé',
      description: 'Light and airy chocolate soufflé with vanilla ice cream',
      price: 12.99,
      category: 'Desserts',
      allergens: ['eggs', 'dairy'],
      spiceLevel: 0,
      prepTimeMinutes: 20,
      cookTimeMinutes: 25,
      servingSize: 4,
      costPerServing: 4.80,
      rating: 4.9,
      reviewCount: 156,
      isNew: true,
      ingredients: [
        RecipeIngredient(name: 'Dark Chocolate', quantity: 200, unit: 'g'),
        RecipeIngredient(name: 'Eggs', quantity: 6, unit: 'pieces'),
        RecipeIngredient(name: 'Sugar', quantity: 100, unit: 'g'),
        RecipeIngredient(name: 'Butter', quantity: 30, unit: 'g'),
        RecipeIngredient(name: 'Flour', quantity: 20, unit: 'g'),
        RecipeIngredient(name: 'Vanilla Extract', quantity: 1, unit: 'tsp'),
      ],
      steps: [
        RecipeStep(stepNumber: 1, instruction: 'Preheat oven to 375°F (190°C)'),
        RecipeStep(
          stepNumber: 2,
          instruction: 'Melt chocolate and butter in double boiler',
        ),
        RecipeStep(
          stepNumber: 3,
          instruction: 'Separate eggs, whisk yolks with half the sugar',
        ),
        RecipeStep(
          stepNumber: 4,
          instruction: 'Beat egg whites with remaining sugar to soft peaks',
        ),
        RecipeStep(
          stepNumber: 5,
          instruction: 'Fold chocolate mixture into yolks, then fold in whites',
        ),
        RecipeStep(
          stepNumber: 6,
          instruction: 'Bake in ramekins for 12-15 minutes until risen',
        ),
      ],
    ),
    Recipe(
      id: 'r004',
      name: 'Caesar Salad',
      description: 'Classic Caesar salad with homemade croutons and parmesan',
      price: 14.99,
      category: 'Appetizers',
      allergens: ['eggs', 'dairy', 'anchovy'],
      spiceLevel: 0,
      prepTimeMinutes: 15,
      cookTimeMinutes: 10,
      servingSize: 2,
      costPerServing: 6.20,
      rating: 4.4,
      reviewCount: 73,
      isPopular: true,
      ingredients: [
        RecipeIngredient(name: 'Romaine Lettuce', quantity: 2, unit: 'heads'),
        RecipeIngredient(name: 'Parmesan Cheese', quantity: 80, unit: 'g'),
        RecipeIngredient(name: 'Bread', quantity: 4, unit: 'slices'),
        RecipeIngredient(name: 'Anchovy Fillets', quantity: 4, unit: 'pieces'),
        RecipeIngredient(name: 'Egg Yolk', quantity: 1, unit: 'piece'),
        RecipeIngredient(name: 'Lemon Juice', quantity: 30, unit: 'ml'),
        RecipeIngredient(name: 'Olive Oil', quantity: 60, unit: 'ml'),
      ],
      steps: [
        RecipeStep(
          stepNumber: 1,
          instruction: 'Cut bread into cubes and toast until golden',
        ),
        RecipeStep(stepNumber: 2, instruction: 'Wash and chop romaine lettuce'),
        RecipeStep(
          stepNumber: 3,
          instruction: 'Mash anchovies and mix with egg yolk',
        ),
        RecipeStep(
          stepNumber: 4,
          instruction: 'Whisk in lemon juice and olive oil',
        ),
        RecipeStep(
          stepNumber: 5,
          instruction: 'Toss lettuce with dressing and top with croutons',
        ),
      ],
    ),
    Recipe(
      id: 'r005',
      name: 'Thai Green Curry',
      description: 'Authentic Thai green curry with chicken and jasmine rice',
      price: 19.99,
      category: 'Mains',
      allergens: ['coconut'],
      spiceLevel: 4,
      prepTimeMinutes: 20,
      cookTimeMinutes: 25,
      servingSize: 3,
      costPerServing: 8.90,
      rating: 4.7,
      reviewCount: 201,
      isChefSpecial: true,
      ingredients: [
        RecipeIngredient(name: 'Chicken Breast', quantity: 500, unit: 'g'),
        RecipeIngredient(name: 'Green Curry Paste', quantity: 3, unit: 'tbsp'),
        RecipeIngredient(name: 'Coconut Milk', quantity: 400, unit: 'ml'),
        RecipeIngredient(name: 'Thai Basil', quantity: 20, unit: 'g'),
        RecipeIngredient(name: 'Thai Eggplant', quantity: 200, unit: 'g'),
        RecipeIngredient(name: 'Fish Sauce', quantity: 2, unit: 'tbsp'),
        RecipeIngredient(name: 'Palm Sugar', quantity: 1, unit: 'tbsp'),
        RecipeIngredient(name: 'Jasmine Rice', quantity: 300, unit: 'g'),
      ],
      steps: [
        RecipeStep(
          stepNumber: 1,
          instruction: 'Cook jasmine rice according to package instructions',
        ),
        RecipeStep(
          stepNumber: 2,
          instruction: 'Cut chicken into bite-sized pieces',
        ),
        RecipeStep(
          stepNumber: 3,
          instruction: 'Fry curry paste in oil for 2 minutes',
        ),
        RecipeStep(
          stepNumber: 4,
          instruction: 'Add chicken and cook until almost done',
        ),
        RecipeStep(
          stepNumber: 5,
          instruction: 'Add coconut milk, eggplant, fish sauce, and sugar',
        ),
        RecipeStep(
          stepNumber: 6,
          instruction: 'Simmer for 10 minutes, garnish with basil',
        ),
      ],
    ),
    Recipe(
      id: 'r006',
      name: 'Mojito',
      description: 'Refreshing Cuban cocktail with mint, lime, and rum',
      price: 8.99,
      category: 'Drinks',
      allergens: [],
      spiceLevel: 0,
      prepTimeMinutes: 5,
      cookTimeMinutes: 0,
      servingSize: 1,
      costPerServing: 3.20,
      rating: 4.5,
      reviewCount: 45,
      isPopular: true,
      ingredients: [
        RecipeIngredient(name: 'White Rum', quantity: 60, unit: 'ml'),
        RecipeIngredient(name: 'Fresh Lime Juice', quantity: 30, unit: 'ml'),
        RecipeIngredient(name: 'Fresh Mint', quantity: 10, unit: 'leaves'),
        RecipeIngredient(name: 'Sugar', quantity: 2, unit: 'tsp'),
        RecipeIngredient(name: 'Soda Water', quantity: 100, unit: 'ml'),
        RecipeIngredient(name: 'Ice', quantity: 1, unit: 'cup'),
      ],
      steps: [
        RecipeStep(
          stepNumber: 1,
          instruction: 'Muddle mint leaves with sugar in glass',
        ),
        RecipeStep(stepNumber: 2, instruction: 'Add lime juice and rum'),
        RecipeStep(
          stepNumber: 3,
          instruction: 'Fill with ice and top with soda water',
        ),
        RecipeStep(
          stepNumber: 4,
          instruction: 'Stir gently and garnish with mint sprig',
        ),
      ],
    ),
  ];

  static final List<RecipeFeedback> _feedback = [
    RecipeFeedback(
      id: 'f001',
      recipeId: 'r001',
      recipeName: 'Truffle Risotto',
      customerName: 'Sarah Johnson',
      rating: 5.0,
      comment:
          'Absolutely divine! The truffle flavor was perfectly balanced and the risotto had the perfect creamy texture. Will definitely order again.',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    RecipeFeedback(
      id: 'f002',
      recipeId: 'r002',
      recipeName: 'Salmon Teriyaki',
      customerName: 'Mike Chen',
      rating: 4.0,
      comment:
          'Great dish overall. The salmon was cooked perfectly and the teriyaki glaze was delicious. Vegetables could have been a bit more seasoned.',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    RecipeFeedback(
      id: 'f003',
      recipeId: 'r003',
      recipeName: 'Chocolate Soufflé',
      customerName: 'Emma Wilson',
      rating: 5.0,
      comment:
          'Best dessert I\'ve ever had! Light, fluffy, and the chocolate flavor was intense. The vanilla ice cream paired perfectly.',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      reply:
          'Thank you Emma! We\'re thrilled you enjoyed our soufflé. It\'s one of our chef\'s favorites to make.',
    ),
    RecipeFeedback(
      id: 'f004',
      recipeId: 'r001',
      recipeName: 'Truffle Risotto',
      customerName: 'David Brown',
      rating: 4.5,
      comment:
          'Exceptional dish with high-quality ingredients. The truffle aroma was amazing. Portion size was generous.',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    RecipeFeedback(
      id: 'f005',
      recipeId: 'r005',
      recipeName: 'Thai Green Curry',
      customerName: 'Lisa Thai',
      rating: 5.0,
      comment:
          'Authentic Thai flavors! As someone from Thailand, I can say this is the real deal. Perfect spice level and fresh ingredients.',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    RecipeFeedback(
      id: 'f006',
      recipeId: 'r004',
      recipeName: 'Caesar Salad',
      customerName: 'John Miller',
      rating: 3.5,
      comment:
          'Good Caesar salad but nothing extraordinary. Dressing was tasty and croutons were crispy. Expected a bit more for the price.',
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
  ];

  static final List<String> _categories = [
    'All',
    'Appetizers',
    'Mains',
    'Desserts',
    'Drinks',
  ];

  static final List<String> _allergens = [
    'dairy',
    'eggs',
    'fish',
    'shellfish',
    'tree nuts',
    'peanuts',
    'wheat',
    'soy',
    'gluten',
    'anchovy',
    'coconut',
  ];

  // Getters
  static List<Recipe> get recipes => List.unmodifiable(_recipes);
  static List<RecipeFeedback> get feedback => List.unmodifiable(_feedback);
  static List<String> get categories => List.unmodifiable(_categories);
  static List<String> get allergens => List.unmodifiable(_allergens);

  // Recipe methods
  static List<Recipe> getRecipesByCategory(String category) {
    if (category == 'All') return recipes;
    return _recipes.where((recipe) => recipe.category == category).toList();
  }

  static List<Recipe> searchRecipes(String query) {
    if (query.isEmpty) return recipes;
    final lowerQuery = query.toLowerCase();
    return _recipes
        .where(
          (recipe) =>
              recipe.name.toLowerCase().contains(lowerQuery) ||
              recipe.description.toLowerCase().contains(lowerQuery) ||
              recipe.ingredients.any(
                (ingredient) =>
                    ingredient.name.toLowerCase().contains(lowerQuery),
              ),
        )
        .toList();
  }

  static List<Recipe> sortRecipes(List<Recipe> recipes, String sortBy) {
    final sortedList = List<Recipe>.from(recipes);
    switch (sortBy) {
      case 'name':
        sortedList.sort((a, b) => a.name.compareTo(b.name));
        break;
      case 'price':
        sortedList.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'rating':
        sortedList.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      default:
        break;
    }
    return sortedList;
  }

  static Recipe? getRecipeById(String id) {
    try {
      return _recipes.firstWhere((recipe) => recipe.id == id);
    } catch (e) {
      return null;
    }
  }

  // Feedback methods
  static List<RecipeFeedback> getFeedbackByRecipe(String recipeId) {
    if (recipeId == 'all') return feedback;
    return _feedback.where((fb) => fb.recipeId == recipeId).toList();
  }

  static List<RecipeFeedback> getFeedbackByRating(double minRating) {
    return _feedback.where((fb) => fb.rating >= minRating).toList();
  }

  static List<RecipeFeedback> getFeedbackByDateRange(String range) {
    final now = DateTime.now();
    DateTime cutoff;

    switch (range) {
      case 'today':
        cutoff = DateTime(now.year, now.month, now.day);
        break;
      case '7d':
        cutoff = now.subtract(const Duration(days: 7));
        break;
      case '30d':
        cutoff = now.subtract(const Duration(days: 30));
        break;
      default:
        return feedback;
    }

    return _feedback.where((fb) => fb.createdAt.isAfter(cutoff)).toList();
  }

  // Statistics
  static double getAverageRating() {
    if (_recipes.isEmpty) return 0.0;
    final total = _recipes.fold(0.0, (sum, recipe) => sum + recipe.rating);
    return total / _recipes.length;
  }

  static double getAverageFeedbackRating() {
    if (_feedback.isEmpty) return 0.0;
    final total = _feedback.fold(0.0, (sum, fb) => sum + fb.rating);
    return total / _feedback.length;
  }

  static int getTotalReviews() => _feedback.length;

  static Recipe? getTopRatedRecipe() {
    if (_recipes.isEmpty) return null;
    return _recipes.reduce((a, b) => a.rating > b.rating ? a : b);
  }

  static List<Recipe> getPopularRecipes() {
    return _recipes.where((recipe) => recipe.rating >= 4.5).toList();
  }

  static List<RecipeFeedback> getRecentFeedback() {
    final now = DateTime.now();
    final sevenDaysAgo = now.subtract(const Duration(days: 7));
    return _feedback.where((fb) => fb.createdAt.isAfter(sevenDaysAgo)).toList();
  }

  // Filtering methods
  static List<Recipe> getFilteredRecipes(
    RecipeFilters filters,
    String searchQuery,
  ) {
    var filtered = List<Recipe>.from(_recipes);

    // Apply search
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (recipe) =>
                recipe.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
                recipe.description.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                recipe.category.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    // Apply category filter
    if (filters.category != null) {
      filtered = filtered
          .where((recipe) => recipe.category == filters.category)
          .toList();
    }

    // Apply availability filter
    if (filters.available != null) {
      filtered = filtered
          .where((recipe) => recipe.isAvailable == filters.available)
          .toList();
    }

    return filtered;
  }

  static List<RecipeFeedback> getFilteredFeedback(
    FeedbackFilters filters,
    String searchQuery,
  ) {
    var filtered = List<RecipeFeedback>.from(_feedback);

    // Apply search
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (feedback) =>
                feedback.customerName.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                feedback.comment.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                feedback.recipeName.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    // Apply rating filter
    if (filters.minRating != null) {
      filtered = filtered
          .where((feedback) => feedback.rating >= filters.minRating!)
          .toList();
    }

    return filtered;
  }

  static Map<String, int> getCategoryStats() {
    final stats = <String, int>{};
    for (final recipe in _recipes) {
      stats[recipe.category] = (stats[recipe.category] ?? 0) + 1;
    }
    return stats;
  }
}
