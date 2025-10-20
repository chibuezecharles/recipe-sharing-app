import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/controller/user_controller.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final UserController userController = Get.find<UserController>();

  late final TextEditingController _nameController;
  late final TextEditingController _usernameController;
  late final TextEditingController _emailController;
  late final TextEditingController _bioController;

  @override
  void initState() {
    super.initState();
    final user = userController.currentUser.value;

    _nameController = TextEditingController(text: user?.name ?? '');
    _usernameController = TextEditingController(
      text: user?.email.split('@').first ?? '',
    );
    _emailController = TextEditingController(text: user?.email ?? '');
    _bioController = TextEditingController(text: user?.bio ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    FocusScope.of(context).unfocus();

    userController.updateUserProfile(
      name: _nameController.text,
      email: _emailController.text,
      bio: _bioController.text,
    );
    Get.back(result: true);
  }

  void _showImageSourceDialog(BuildContext context) {
  Get.bottomSheet(
    Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Wrap(
        children: [
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text("Pick from Gallery"),
            onTap: () {
              userController.pickImage();
              Get.back();
            },
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text("Take a Photo"),
            onTap: () {
              userController.pickFromCamera();
              Get.back();
            },
          ),
        ],
      ),
    ),
  );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white2,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight + 40),
        child: Column(
          children: [
            const SizedBox(height: 40),
            AppBar(
              backgroundColor: AppColors.white2,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.black),
                onPressed: () => Get.back(),
              ),
              title: const Text(
                'Edit Profile',
                style: TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
              ),
              centerTitle: true,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage(
                        userController.currentUser.value!.profileImageUrl,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: () {},
                        child: Stack(
  alignment: Alignment.bottomRight,
  children: [
    Obx(() {
      String? imagePath = userController.profileImagePath.value;

      return CircleAvatar(
        radius: 50,
        backgroundImage: imagePath.isNotEmpty
            ? FileImage(File(imagePath)) // picked image
            : AssetImage(userController.currentUser.value!.profileImageUrl) as ImageProvider, // default
      );
    }),
    Positioned(
      bottom: 0,
      right: 4,
      child: GestureDetector(
        onTap: () {
          _showImageSourceDialog(context);
        },
        child: CircleAvatar(
          radius: 18,
          backgroundColor: AppColors.grey2,
          child: const Icon(Icons.camera_alt, color: AppColors.black, size: 18),
        ),
      ),
    ),
  ],
),

                        
                        // const CircleAvatar(
                        //   radius: 18,
                        //   backgroundColor: AppColors.white,
                        //   child: Icon(
                        //     Icons.camera_alt_outlined,
                        //     color: AppColors.black,
                        //     size: 20,
                        //   ),
                        // ),
                      
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildTextField(label: 'Full Name', controller: _nameController),
              const SizedBox(height: 24),
              _buildTextField(
                label: 'Username',
                controller: _usernameController,
              ),
              const SizedBox(height: 24),
              _buildTextField(
                label: 'Email Address',
                controller: _emailController,
              ),
              const SizedBox(height: 24),
              _buildTextField(
                label: 'About Me',
                controller: _bioController,
                maxLines: 4,
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveChanges,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Save Changes',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.white2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.grey,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
      ],
    );
  }
}
