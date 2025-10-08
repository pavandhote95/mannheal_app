import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mannheal/constants/Colors.dart';
import 'package:mannheal/constants/AppTextStyle.dart';
import '../../../../constants/HomeCustomAppBar.dart';
import '../../controllers/PharmacyMoreCategoriesController.dart';
import '../Ayurvedic_product/AyurvedicProductScreen.dart';

class PharmacyMoreCategories extends StatelessWidget {
  final controller = Get.put(PharmacyMoreCategoriesController());

  PharmacyMoreCategories({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: SimpleAppBar(
        title: 'Pharmacy Categories',
        color: AppColors.pharmacytheme,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Obx(() => Wrap(
            spacing: 10,
            runSpacing: 10,
            children: controller.cardList.map((card) {
              double cardWidth = (screenWidth - 40) / 3; // 3 per row
        
              return InkWell(
                onTap: () {
                  // you can route based on card['title'] also
                  Get.to(() => AyurvedicProductScreen());
                },
                child: Container(
                  width: cardWidth,
                  height: 120,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 4,
                        offset: const Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 65,
                            width: 65,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.pharmacytheme.withOpacity(0.8),
                            ),
                            padding: const EdgeInsets.all(5),
                            child: ClipOval(
                              child: Image.asset(
                                card['image'],
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          if (card['badge'] != null)
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  card['badge'],
                                  style: AppTextStyle.extraBold(
                                    color: AppColors.white,
                                    fontSize: 8,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          card['title'],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.extraBold(
                            color: AppColors.pharmacytheme,
                            fontSize: 9,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          )),
        ),
      ),
    );
  }
}
