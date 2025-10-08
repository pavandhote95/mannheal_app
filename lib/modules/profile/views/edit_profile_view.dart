import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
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
  final ProfileController controller = Get.put(ProfileController());

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    await controller.fetchProfile();
    nameController.text = controller.name.value;
    emailController.text = controller.email.value;
    mobileController.text = controller.mobile.value;
    addressController.text = controller.address.value;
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Gradient Header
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
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Obx(() {
                        return CircleAvatar(
                          radius: 52,
                          backgroundColor: Colors.grey.shade300,
                          child: ClipOval(
                            child: Image.network(
                              controller.profileImage.value,
                              fit: BoxFit.cover,
                              width: 104,
                              height: 104,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  FontAwesomeIcons.user,
                                  size: 52,
                                  color: Colors.grey,
                                );
                              },
                            ),
                          ),
                        );
                      }),

                      GestureDetector(
                        onTap: () {},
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
                    controller.name.value,
                    style: AppTextStyle.Bold(fontSize: 20, color: Colors.black),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    controller.email.value,
                    style: AppTextStyle.light(
                        fontSize: 13, color: Colors.black87),
                  ),
                ],
              ),
            ),

            // Form Fields
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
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
                  CustomButton(
                    text: "Save Changes",
                    onTap: () async {
                      await controller.updateProfile(
                        name: nameController.text.trim(),
                        email: emailController.text.trim(),
                        mobile: mobileController.text.trim(),
                        address: addressController.text.trim(),
                        // Pass imageFile if you implement image picking
                        imageFile: null, // or selectedImageFile
                      );
                    },
                    backgroundColor: AppColors.blurDark,
                    textColor: Colors.white,
                    borderRadius: 16,
                  ),

                  // CustomButton(
                  //   text: "Save Changes",
                  //   onTap: () async {
                  //
                  //   },
                  //   backgroundColor: AppColors.blurDark,
                  //   textColor: Colors.white,
                  //   borderRadius: 16,
                  // ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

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
