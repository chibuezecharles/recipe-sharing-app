import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dotted_border/dotted_border.dart'; // <<< IMPORTANT
import 'package:recipe_app/controller/create_recipe_controller.dart';
// import 'package:recipe_app/controller/create_recipe_controller.dart';
import 'package:recipe_app/widgets/input_field.dart';
import 'package:recipe_app/widgets/button.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';
import 'package:recipe_app/screens/create/publish_confirmation_dialog.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateRecipeScreenState();
}

class _CreateRecipeScreenState extends State<CreateScreen> {
  final picker = ImagePicker();

  // Make sure controller is provided somewhere (binding or Get.put)
  // final CreateRecipeController ctrl = Get.find<CreateRecipeController>();
  final ctrl = Get.put(CreateRecipeController());

  final List<String> categories = ["Breakfast", "Lunch", "Dinner", "Dessert"];

  Future<void> _pickImage() async {
    final pickedFile =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (pickedFile != null) {
      ctrl.pickedImagePath.value = pickedFile.path;
    }
  }

  Future<void> _onPublishPressed() async {
    if (!ctrl.validateForPublish()) return;

    await showDialog<bool>(
      context: context,
      builder: (ctx) => PublishConfirmationDialog(
        onConfirm: () {
          ctrl.publish();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text("Create Recipe", style: TextStyle(color: Colors.black)),
        backgroundColor: AppColors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Obx(() {
              return SizedBox(
                width: 110,
                child: ButtonWidget(
                  buttonText: 'Publish',
                  isLoading: ctrl.isPublishing.value,
                  onPressed: _onPublishPressed,
                  height: 38,
                  borderRadius: 18,
                ),
              );
            }),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------- Upload Image box with dashed border ----------
            GestureDetector(
              onTap: _pickImage,
              child: Obx(() {
                final path = ctrl.pickedImagePath.value;
                return DottedBorder(
                  color: Colors.grey.shade400,
                  strokeWidth: 1.4,
                  dashPattern: const [8, 5],
                  borderType: BorderType.RRect,
                  radius: const Radius.circular(8),
                  child: Container(
                    height: 200,
                    width: double.infinity,
                    // padding so inner content isn't flush against dashed border
                    padding: const EdgeInsets.all(4),
                    alignment: Alignment.center,
                    child: (path == null || path.isEmpty)
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.add, color: AppColors.primary, size: 40),
                              SizedBox(height: 8),
                              Text("Upload Image",
                                  style: TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w700)),
                              SizedBox(height: 6),
                              Text("Tap to upload a photo of your dish",
                                  style: TextStyle(color: Colors.grey)),
                            ],
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.file(File(path), width: double.infinity, height: double.infinity, fit: BoxFit.cover),
                          ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),

            // Recipe name
            const Padding(
              padding: EdgeInsets.only(bottom: 6.0),
              child: Text('Recipe name', style: TextStyle(fontWeight: FontWeight.w500)),
            ),
            CustomInputField(
              controller: ctrl.recipeNameCtrl,
              hintText: 'e.g White rice & Stew',
            ),
            const SizedBox(height: 12),

            // Time
            const Padding(
              padding: EdgeInsets.only(bottom: 6.0),
              child: Text('Time', style: TextStyle(fontWeight: FontWeight.w500)),
            ),
            CustomInputField(
              controller: ctrl.timeCtrl,
              hintText: 'e.g 40 Minutes',
            ),
            const SizedBox(height: 12),

            // Servings
            const Padding(
              padding: EdgeInsets.only(bottom: 6.0),
              child: Text('Servings', style: TextStyle(fontWeight: FontWeight.w500)),
            ),
            CustomInputField(
              controller: ctrl.servingsCtrl,
              hintText: 'e.g 1-2',
            ),
            const SizedBox(height: 12),

            // Category dropdown
            const Padding(
              padding: EdgeInsets.only(bottom: 6.0),
              child: Text('Category', style: TextStyle(fontWeight: FontWeight.w500)),
            ),
            Obx(() {
              return DropdownButtonFormField<String>(
                value: ctrl.selectedCategory.value,
                hint: const Text("Select category"),
                items: categories
                    .map((cat) => DropdownMenuItem(
                          value: cat,
                          child: Text(cat),
                        ))
                    .toList(),
                onChanged: (value) {
                  ctrl.selectedCategory.value = value;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                ),
              );
            }),
            const SizedBox(height: 16),

            // Ingredients
            const Padding(
              padding: EdgeInsets.only(bottom: 6.0),
              child: Text('Ingredients', style: TextStyle(fontWeight: FontWeight.w600)),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextFormField(
                controller: ctrl.ingredientsCtrl,
                minLines: 3,
                maxLines: 8,
                decoration: const InputDecoration(
                  hintText: 'E.g., 1. 200g Pasta',
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Steps
            const Padding(
              padding: EdgeInsets.only(bottom: 6.0),
              child: Text('Step-by-Step Instructions', style: TextStyle(fontWeight: FontWeight.w600)),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextFormField(
                controller: ctrl.stepsCtrl,
                minLines: 4,
                maxLines: 12,
                decoration: const InputDecoration(
                  hintText: 'E.g., 1. Boil the Pasta',
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
