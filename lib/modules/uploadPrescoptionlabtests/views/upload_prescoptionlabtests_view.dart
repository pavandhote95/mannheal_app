import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../../customfaction/CustomButton.dart';
import '../controllers/upload_prescoptionlabtests_controller.dart';

class UploadPrescoptionlabtestsView extends StatelessWidget {
  final UploadPrescoptionlabtestsController controller =
  Get.put(UploadPrescoptionlabtestsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: SimpleAppBar(
        title: 'Order by Prescription',
        color: AppColors.labtheme,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Upload Section
            Text(
              'Upload Prescription',
              style: AppTextStyle.Bold(),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: _buildActionButton(
                    context,
                    icon: Icons.photo_library,
                    label: 'Gallery',
                    onPressed: () => controller.pickImage(ImageSource.gallery),
                  ),
                ),
                SizedBox(width: 5),
                Expanded(
                  child: _buildActionButton(
                    context,
                    icon: Icons.camera_alt,
                    label: 'Camera',
                    onPressed: () => controller.pickImage(ImageSource.camera),
                  ),
                ),
              ],
            ),
            SizedBox(height: 5),
            SizedBox(
              width: double.infinity,
              child: _buildActionButton(
                context,
                icon: Icons.description_rounded,
                label: 'My Prescriptions',
                onPressed: () => controller.viewPrescriptions(),
              ),
            ),
            SizedBox(height: 20),
            // Prescription Preview Section
            Text(
              'Selected Prescription',
              style: AppTextStyle.Bold(),
            ),
            SizedBox(height: 10),
            Obx(
                  () => Container(
                height: 350,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.labtheme, width: 2),
                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.white,
                ),
                child: controller.selectedImage.value == null
                    ? Center(
                  child: Text(
                    'No prescription selected',
                    style: AppTextStyle.regular(color: AppColors.labtheme),
                  ),
                )
                    : ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: Image.file(
                    controller.selectedImage.value!,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),

            CustomButton(
              text: 'OK',
              fontSize: 20,
              onTap: () {
                // Get.to(() =>OtpView());
              },
              backgroundColor: AppColors.labtheme,
              textColor: AppColors.white,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
      BuildContext context, {
        required IconData icon,
        required String label,
        required VoidCallback onPressed,
      }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.labtheme.withOpacity(0.9),
        padding: EdgeInsets.symmetric(horizontal: 5, vertical:10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.white, size: 25),
          SizedBox(width: 5),
          Text(
            label,
            style: AppTextStyle.Bold(color: AppColors.white),
          ),
        ],
      ),
    );
  }
}