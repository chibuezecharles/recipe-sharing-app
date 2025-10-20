
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get/get.dart';
import 'package:recipe_app/models/recipe_model.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';

class EditRecipeScreen extends StatefulWidget {
  final Recipe recipe;

  const EditRecipeScreen({super.key, required this.recipe});

  @override
  State<EditRecipeScreen> createState() => _EditRecipeScreenState();
}

class _EditRecipeScreenState extends State<EditRecipeScreen> {
  final _titleCtrl = TextEditingController();
  final _cookTimeCtrl = TextEditingController();
  final _servingsCtrl = TextEditingController();

  String? _selectedCategory;
  List<String> _ingredients = [];
  List<String> _steps = [];

  File? _pickedImage;

  @override
  void initState() {
    super.initState();
    _titleCtrl.text = widget.recipe.title;
    _cookTimeCtrl.text = widget.recipe.cookTime;
    _servingsCtrl.text = widget.recipe.servings;
    _selectedCategory = widget.recipe.category;
    _ingredients = List.from(widget.recipe.ingredients);
    _steps = List.from(widget.recipe.steps);
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _pickedImage = File(picked.path);
      });
    }
  }

  void _addIngredient() {
    setState(() => _ingredients.add(""));
  }

  void _addStep() {
    setState(() => _steps.add(""));
  }

  void _showDeleteConfirmation() {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("Delete Recipe"),
          content: const Text("Are you sure you want to delete this recipe?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                Navigator.pop(ctx);
                Get.back(); // handle delete here
              },
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );
  }

  void _saveRecipe() {
    // TODO: Save logic
    final updatedRecipe = Recipe(
      id: widget.recipe.id,
      createdByUserId: widget.recipe.createdByUserId,
      title: _titleCtrl.text,
      category: _selectedCategory ?? "Uncategorized",
      imageUrl: _pickedImage?.path ?? widget.recipe.imageUrl,
      cookTime: _cookTimeCtrl.text,
      servings: _servingsCtrl.text,
      ingredients: _ingredients,
      steps: _steps,
    );
    Navigator.pop(context, updatedRecipe);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Recipe"),
    
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Image Picker with overlay button
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: _pickedImage != null
                            ? Image.file(_pickedImage!,
                                height: 200, width: double.infinity, fit: BoxFit.cover)
                            : Image.asset(widget.recipe.imageUrl,
                                height: 200, width: double.infinity, fit: BoxFit.cover),
                      ),

                    
                    Positioned(
  top: 10,
  right: 10,
  child: TextButton.icon(
    onPressed: _pickImage,
    icon: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
    label: const Text(
      "Change Image",
      style: TextStyle(color: Colors.white, fontSize: 12),
    ),
    style: TextButton.styleFrom(
      backgroundColor: Colors.black.withOpacity(0.4),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
  ),
),

                    ],
                  ),
                  const SizedBox(height: 16),

                  // Title
TextField(
  controller: _titleCtrl,
  decoration: const InputDecoration(
    labelText: "Recipe name",
    labelStyle: TextStyle(fontWeight: FontWeight.w600),
    filled: true,
    fillColor: Color(0xFFF5F5F7), // light grey
    border: InputBorder.none,
    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
  ),
),
const SizedBox(height: 16),

// Cook Time
TextField(
  controller: _cookTimeCtrl,
  decoration: const InputDecoration(
    labelText: "Time",
    labelStyle: TextStyle(fontWeight: FontWeight.w600),
    filled: true,
    fillColor: Color(0xFFF5F5F7),
    border: InputBorder.none,
    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
  ),
),
const SizedBox(height: 16),

// Servings + Category
Row(
  children: [
    Expanded(
      child: TextField(
        controller: _servingsCtrl,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          labelText: "Servings",
          labelStyle: TextStyle(fontWeight: FontWeight.w600),
          filled: true,
          fillColor: Color(0xFFF5F5F7),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        ),
      ),
    ),
    const SizedBox(width: 16),
    Expanded(
      child: DropdownButtonFormField<String>(
        value: _selectedCategory,
        decoration: const InputDecoration(
          labelText: "Category",
          labelStyle: TextStyle(fontWeight: FontWeight.w600),
          filled: true,
          fillColor: Color(0xFFF5F5F7),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        ),
        items: const [
          DropdownMenuItem(value: "Breakfast", child: Text("Breakfast")),
          DropdownMenuItem(value: "Lunch", child: Text("Lunch")),
          DropdownMenuItem(value: "Dinner", child: Text("Dinner")),
          DropdownMenuItem(value: "Dessert", child: Text("Dessert")),
        ],
        onChanged: (val) {
          setState(() => _selectedCategory = val);
        },
      ),
    ),
  ],
),

                  const SizedBox(height: 24),

                  // Ingredients
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Ingredients",
                          style:
                              TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: _addIngredient,
                      ),
                    ],
                  ),
                  ..._ingredients.asMap().entries.map((entry) {
                    int i = entry.key;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: TextField(
                        onChanged: (val) => _ingredients[i] = val,
                        controller: TextEditingController(text: entry.value),
                        decoration: InputDecoration(
                          labelText: "Ingredient ${i + 1}",
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              setState(() => _ingredients.removeAt(i));
                            },
                          ),
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 24),

                  // Steps
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Steps",
                          style:
                              TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: _addStep,
                      ),
                    ],
                  ),
                  ..._steps.asMap().entries.map((entry) {
                    int i = entry.key;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: TextField(
                        onChanged: (val) => _steps[i] = val,
                        controller: TextEditingController(text: entry.value),
                        decoration: InputDecoration(
                          labelText: "Step ${i + 1}",
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              setState(() => _steps.removeAt(i));
                            },
                          ),
                        ),
                        maxLines: null,
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),

          // Save Button at bottom
          SafeArea(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                onPressed: _saveRecipe,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                // child: const Text(
                //   "Save Changes",
                //   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                // ),
              
              child: const Text(
  "Save Changes",
  style: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.white, // ✅ force white text
  ),
),

              ),
            ),
          ),
        ],
      ),
    );
  }
}
