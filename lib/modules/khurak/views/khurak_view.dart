import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../../customfaction/CustomButton.dart';
import '../controllers/khurak_controller.dart';

class KhurakView extends StatelessWidget {
  final khurakcontroller = Get.put(KhurakController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isTablet = width > 600;
    double scale(double base) => isTablet ? base * 1.4 : base;

    return Scaffold(
      appBar: const SimpleAppBar(title: 'Khurak Combos'),
      backgroundColor: AppColors.white,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Obx(() {
          if (khurakcontroller.comboList.isEmpty) {
            return const Center(child: CircularProgressIndicator(strokeWidth: 4,));
          }

          return GridView.builder(
            itemCount: khurakcontroller.comboList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isTablet ? 3 : 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: isTablet ? 0.9 : 0.85,
            ),
            itemBuilder: (context, index) {
              final combo = khurakcontroller.comboList[index];
              return Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [Colors.white, Colors.grey.shade100],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 4,
                      offset: const Offset(2, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      height: scale(70),
                      width: scale(70),
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.pharmacytheme.withOpacity(0.8),
                      ),
                      child: ClipOval(
                        child: Image.network(
                          combo['image'] ?? '',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.error),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      combo['name'] ?? '',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.extraBold(
                        fontSize: scale(12),
                        color: AppColors.themedark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      combo['description'] ?? '',
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.Medium(
                        fontSize: scale(10),
                        color: Colors.grey.shade700,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          combo['price'] ?? '',
                          style: AppTextStyle.extraBold(
                            fontSize: scale(14),
                            color: Colors.green.shade700,
                          ),
                        ),
                        SizedBox(
                          width: scale(80),
                          child: CustomButton(
                            text: 'Buy',
                            fontSize: scale(11),
                            height: scale(30),
                            borderRadius: scale(20),
                            onTap: () {
                              Get.snackbar("Added",
                                  "${combo['name']} added to cart!");
                            },
                            backgroundColor: AppColors.themedark,
                            textColor: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
