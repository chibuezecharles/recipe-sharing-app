class SearchItem {
  final String title;
  final String image;
  final String? description;
  final String category;
  final double? rating;
  final String time;
  final bool isFavorite;
  final List<String> ingredients;
  final List<String> instructions;

  SearchItem({
    required this.title,
    required this.image,
    this.description,
    required this.category,
    this.rating,
    this.time = '',
    this.isFavorite = false,
    required this.ingredients,
    required this.instructions,
  });
  factory SearchItem.fromJson(Map<String, dynamic> json) {
    return SearchItem(
    title: json['title'] ?? '', 
    image: json['imageUrl']??'',
    description: json['description'],
    category: json['category'],
    rating: (json['rating']as num?)?.toDouble(),
    time: json['time']?? '',
    isFavorite: json['isFavorite'] ?? false,
    ingredients: json['ingredients'],
    instructions: json['instructions'],
    );
  }
}