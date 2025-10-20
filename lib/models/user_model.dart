class UserModel {
  final String id;
  final String name;
  final String email;
  String bio;
  final String profileImageUrl;
  final List<String> favoriteRecipeIds;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.bio = '',
    required this.profileImageUrl,
    required this.favoriteRecipeIds,
  });
}