class Recipe {
  final String id;
  final String createdByUserId; 
  final String title; 
  final String category;
  final String imageUrl;
  final String cookTime;
  final String servings;
  final List<String> ingredients;
  final List<String> steps;

  Recipe({
    required this.id,
    required this.createdByUserId,
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.cookTime,
    required this.servings,
    required this.ingredients,
    required this.steps,
  });

  // get createdByUserId => null;

  // Object? get id => null;
}
