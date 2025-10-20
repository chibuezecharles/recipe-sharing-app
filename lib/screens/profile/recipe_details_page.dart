
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/models/recipe_model.dart';
import 'package:recipe_app/screens/profile/edit_recipe_screen.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';

class RecipeDetailsScreen extends StatefulWidget {
  final Recipe recipe;
  final bool isFromFavorites; 

  const RecipeDetailsScreen({
    super.key,
    required this.recipe,
    this.isFromFavorites = false,
  });

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  late bool _isFavorited;

  @override
  void initState() {
    super.initState();
    // if opened from Favorites, start as true
    _isFavorited = widget.isFromFavorites;
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorited = !_isFavorited;
    });
  }


void _showOptionsMenu(BuildContext context) async {
  final result = await showMenu<String>(
    context: context,
    position: const RelativeRect.fromLTRB(100, 80, 16, 0),
    items: [
      const PopupMenuItem<String>(
        value: 'edit',
        child: Text("Edit"),
      ),
      const PopupMenuItem<String>(
        value: 'share',
        child: Text("Share"),
      ),
      const PopupMenuItem<String>(
        value: 'delete',
        child: Text("Delete", style: TextStyle(color: Colors.red)),
      ),
    ],
  );

  if (result == 'edit') {
    Get.to(() => EditRecipeScreen(recipe: widget.recipe));
  } else if (result == 'share') {
    // TODO: Handle share
  } else if (result == 'delete') {
    _showDeleteDialog(context);
  }
}

void _showDeleteDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: const Center(
        child: Text(
          "Delete Recipe",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      content: const Text(
        "Are you sure you want to delete this recipe?",
        textAlign: TextAlign.center, // center align text
      ),
      actionsAlignment: MainAxisAlignment.center, // ✅ center buttons
      actions: [
        OutlinedButton(
          onPressed: () {
            Get.back(); // close modal
          },
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.red, width: 1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          child: const Text(
            "Cancel",
            style: TextStyle(
              color: AppColors.red,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 12), // spacing between buttons
        ElevatedButton(
          onPressed: () {
            Get.back(); // close first dialog
            // TODO: delete logic
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.red,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          child: const Text(
            "Delete",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Colors.white,
            ),
          ),
        ),
      ],
    ),
  );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
        slivers: [
          // Top AppBar with flexible image
          SliverAppBar(
            title: Text(widget.recipe.category),
            backgroundColor: AppColors.white,
            elevation: 0,
            pinned: true,
            expandedHeight: 300.0,
            flexibleSpace: FlexibleSpaceBar(
              background: Padding(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + kToolbarHeight,
                  left: 16.0,
                  right: 16.0,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20.0),
                  child: Image.asset(widget.recipe.imageUrl, fit: BoxFit.cover),
                ),
              ),
              stretchModes: const [StretchMode.zoomBackground],
            ),
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: AppColors.white,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.black),
                  onPressed: () => Get.back(),
                ),
              ),
            ),
            actions: [
              if (widget.isFromFavorites) ...[
                // ❤️ Favorite + Share
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundColor: AppColors.white,
                    child: IconButton(
                      icon: Icon(
                        _isFavorited ? Icons.favorite : Icons.favorite_border,
                        color: _isFavorited ? Colors.red : AppColors.grey2,
                      ),
                      onPressed: _toggleFavorite,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    top: 8.0,
                    bottom: 8.0,
                    right: 16.0,
                  ),
                  child: CircleAvatar(
                    backgroundColor: AppColors.white,
                    child: IconButton(
                      icon: const Icon(Icons.share, color: AppColors.grey2),
                      onPressed: () {},
                    ),
                  ),
                ),
              ] else ...[
                // ⋮ More options menu
                Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: CircleAvatar(
                    backgroundColor: AppColors.white,
                    child: IconButton(
                      icon: const Icon(Icons.more_vert, color: AppColors.grey2),
                      onPressed: () => _showOptionsMenu(context),
                    ),
                  ),
                ),
              ],
            ],
          ),

          // Body content
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 24.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title + cook time
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                        child: Text(
                          widget.recipe.title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                      Text(
                        widget.recipe.cookTime,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Ingredients
                  const Row(
                    children: [
                      Text('📝', style: TextStyle(fontSize: 20)),
                      SizedBox(width: 8),
                      Text(
                        'Ingredients',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...widget.recipe.ingredients.map(
                    (ingredient) => Padding(
                      padding: const EdgeInsets.only(bottom: 8.0, left: 8.0),
                      child: Text(
                        ingredient,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Steps
                  const Row(
                    children: [
                      Text('👩‍🍳', style: TextStyle(fontSize: 20)),
                      SizedBox(width: 8),
                      Text(
                        'Step-by-Step Instructions',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...List.generate(widget.recipe.steps.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 10,
                            backgroundColor: AppColors.primary,
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                color: AppColors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            child: Text(
                              widget.recipe.steps[index],
                              style: const TextStyle(fontSize: 16, height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
