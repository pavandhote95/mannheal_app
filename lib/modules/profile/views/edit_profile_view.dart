import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../customfaction/CustomButton.dart';
import '../controllers/profile_controller.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  late final ProfileController controller;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final addressController = TextEditingController();

  File? selectedImageFile;

  @override
  void initState() {
    super.initState();
    controller = Get.find<ProfileController>();

    // 🔹 Listen to controller changes and update text controllers automatically
    ever(controller.name, (val) => nameController.text = val);
    ever(controller.email, (val) => emailController.text = val);
    ever(controller.mobile, (val) => mobileController.text = val);
    ever(controller.address, (val) => addressController.text = val);

    // Fetch profile initially
    controller.fetchProfile();
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (pickedFile != null) {
      setState(() {
        selectedImageFile = File(pickedFile.path);
      });
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Obx(() => SingleChildScrollView(
            child: Column(
              children: [
                // 🔹 Header Section
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 40, 20, 10),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.blurDark, AppColors.softBackground],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius:
                        const BorderRadius.vertical(bottom: Radius.circular(32)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 5,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => Get.back(),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 6,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Icon(Icons.arrow_back_ios_new_rounded,
                                  size: 18, color: AppColors.blurDark),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // 🔹 Reactive Profile Info
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          CircleAvatar(
                            radius: 52,
                            backgroundColor: Colors.grey.shade300,
                            backgroundImage: selectedImageFile != null
                                ? FileImage(selectedImageFile!)
                                : (controller.profileImage.value.isNotEmpty
                                    ? NetworkImage(controller.profileImage.value)
                                    : null) as ImageProvider?,
                            child: (controller.profileImage.value.isEmpty &&
                                    selectedImageFile == null)
                                ? Icon(FontAwesomeIcons.user,
                                    size: 52, color: Colors.grey)
                                : null,
                          ),
                          GestureDetector(
                            onTap: pickImage,
                            child: CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white,
                              child: Icon(Icons.camera_alt,
                                  size: 18, color: AppColors.blurDark),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        controller.name.value.isNotEmpty
                            ? controller.name.value
                            : 'No Name',
                        style: AppTextStyle.Bold(
                            fontSize: 20, color: Colors.black),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        controller.email.value.isNotEmpty
                            ? controller.email.value
                            : 'No Email',
                        style: AppTextStyle.light(
                            fontSize: 13, color: Colors.black87),
                      ),
                    ],
                  ),
                ),

                // 🔹 Form Fields Section
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Column(
                    children: [
                      buildGlassInput("Update Name", nameController, Icons.person),
                      const SizedBox(height: 12),
                      buildGlassInput("Email", emailController, Icons.email,
                          keyboardType: TextInputType.emailAddress),
                      const SizedBox(height: 12),
                      buildGlassInput("Mobile", mobileController, Icons.phone,
                          keyboardType: TextInputType.phone),
                      const SizedBox(height: 12),
                      buildGlassInput("Address", addressController, Icons.home,
                          maxLines: 3),
                      const SizedBox(height: 20),

                      // 🔘 Save Button
                      CustomButton(
                        text: "Save Changes",
                        onTap: () async {
                          await controller.updateProfile(
                            name: nameController.text.trim(),
                            email: emailController.text.trim(),
                            mobile: mobileController.text.trim(),
                            address: addressController.text.trim(),
                            imageFile: selectedImageFile,
                          );

                          // 🔄 Clear selected image after update
                          setState(() {
                            selectedImageFile = null;
                          });
                        },
                        backgroundColor: AppColors.blurDark,
                        textColor: Colors.white,
                        borderRadius: 16,
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          )),
    );
  }

  // 🔹 Input Field Builder
  Widget buildGlassInput(
      String label, TextEditingController controller, IconData icon,
      {TextInputType keyboardType = TextInputType.text, int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: AppTextStyle.semiBold(fontSize: 14, color: AppColors.black)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.softBackground.withOpacity(0.2),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(width: 0.5, color: AppColors.blurDark),
          ),
          alignment: Alignment.center,
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            style: AppTextStyle.Medium(fontSize: 14, color: Colors.black87),
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: AppColors.blurDark),
              hintText: label,
              hintStyle: TextStyle(color: Colors.grey.shade500),
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
            ),
          ),
        ),
      ],
    );
  }
}
