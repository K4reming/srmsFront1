class Recipe {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String imageUrl;
  final List<String> allergens;
  final int spiceLevel;
  final int prepTimeMinutes;
  final int cookTimeMinutes;
  final int servingSize;
  final double costPerServing;
  final double rating;
  final int reviewCount;
  final bool isNew;
  final bool isPopular;
  final bool isChefSpecial;
  final bool isAvailable;
  final List<RecipeIngredient> ingredients;
  final List<RecipeStep> steps;

  const Recipe({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    this.imageUrl = '',
    this.allergens = const [],
    this.spiceLevel = 0,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
    required this.servingSize,
    required this.costPerServing,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.isNew = false,
    this.isPopular = false,
    this.isChefSpecial = false,
    this.isAvailable = true,
    this.ingredients = const [],
    this.steps = const [],
  });

  Recipe copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    String? imageUrl,
    List<String>? allergens,
    int? spiceLevel,
    int? prepTimeMinutes,
    int? cookTimeMinutes,
    int? servingSize,
    double? costPerServing,
    double? rating,
    int? reviewCount,
    bool? isNew,
    bool? isPopular,
    bool? isChefSpecial,
    bool? isAvailable,
    List<RecipeIngredient>? ingredients,
    List<RecipeStep>? steps,
  }) {
    return Recipe(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      allergens: allergens ?? this.allergens,
      spiceLevel: spiceLevel ?? this.spiceLevel,
      prepTimeMinutes: prepTimeMinutes ?? this.prepTimeMinutes,
      cookTimeMinutes: cookTimeMinutes ?? this.cookTimeMinutes,
      servingSize: servingSize ?? this.servingSize,
      costPerServing: costPerServing ?? this.costPerServing,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      isNew: isNew ?? this.isNew,
      isPopular: isPopular ?? this.isPopular,
      isChefSpecial: isChefSpecial ?? this.isChefSpecial,
      isAvailable: isAvailable ?? this.isAvailable,
      ingredients: ingredients ?? this.ingredients,
      steps: steps ?? this.steps,
    );
  }

  int get totalTimeMinutes => prepTimeMinutes + cookTimeMinutes;
}

class RecipeIngredient {
  final String name;
  final double quantity;
  final String unit;

  const RecipeIngredient({
    required this.name,
    required this.quantity,
    required this.unit,
  });

  RecipeIngredient copyWith({String? name, double? quantity, String? unit}) {
    return RecipeIngredient(
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
    );
  }
}

class RecipeStep {
  final int stepNumber;
  final String instruction;

  const RecipeStep({required this.stepNumber, required this.instruction});

  RecipeStep copyWith({int? stepNumber, String? instruction}) {
    return RecipeStep(
      stepNumber: stepNumber ?? this.stepNumber,
      instruction: instruction ?? this.instruction,
    );
  }
}

class RecipeFeedback {
  final String id;
  final String recipeId;
  final String recipeName;
  final String customerName;
  final double rating;
  final String comment;
  final DateTime createdAt;
  final String? reply;

  const RecipeFeedback({
    required this.id,
    required this.recipeId,
    required this.recipeName,
    required this.customerName,
    required this.rating,
    required this.comment,
    required this.createdAt,
    this.reply,
  });

  RecipeFeedback copyWith({
    String? id,
    String? recipeId,
    String? recipeName,
    String? customerName,
    double? rating,
    String? comment,
    DateTime? createdAt,
    String? reply,
  }) {
    return RecipeFeedback(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      recipeName: recipeName ?? this.recipeName,
      customerName: customerName ?? this.customerName,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      createdAt: createdAt ?? this.createdAt,
      reply: reply ?? this.reply,
    );
  }
}

class RecipeFilters {
  final String? category;
  final bool? available;
  final int? maxSpiceLevel;
  final List<String> allergenFilters;

  const RecipeFilters({
    this.category,
    this.available,
    this.maxSpiceLevel,
    this.allergenFilters = const [],
  });

  RecipeFilters copyWith({
    String? category,
    bool? available,
    int? maxSpiceLevel,
    List<String>? allergenFilters,
  }) {
    return RecipeFilters(
      category: category ?? this.category,
      available: available ?? this.available,
      maxSpiceLevel: maxSpiceLevel ?? this.maxSpiceLevel,
      allergenFilters: allergenFilters ?? this.allergenFilters,
    );
  }
}

class FeedbackFilters {
  final String? recipeId;
  final double? minRating;
  final String? dateRange;

  const FeedbackFilters({this.recipeId, this.minRating, this.dateRange});

  FeedbackFilters copyWith({
    String? recipeId,
    double? minRating,
    String? dateRange,
  }) {
    return FeedbackFilters(
      recipeId: recipeId ?? this.recipeId,
      minRating: minRating ?? this.minRating,
      dateRange: dateRange ?? this.dateRange,
    );
  }
}
