import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../EquipmentRenttempage/views/equipmentRentitempage_view.dart';
import '../controllers/EquipementCategoriesController.dart';

class AllCategoriesPage extends StatelessWidget {
  final CategoriesController controller = Get.put(CategoriesController());

  AllCategoriesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: SimpleAppBar(
        title: "All Categories",
        color: AppColors.Equipmenttheme,
      ),
      body: Obx(() {
        return GridView.builder(
          padding: const EdgeInsets.all(10),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,        // 3 items per row
            crossAxisSpacing: 10,     // spacing between columns
            mainAxisSpacing: 10,      // spacing between rows
            childAspectRatio: 0.85,   // width/height ratio of each card
          ),
          itemCount: controller.cardList.length,
          itemBuilder: (context, index) {
            final card = controller.cardList[index];
            return GestureDetector(
              onTap: () {
                Get.to(() => EquipmentRentItemPageView());
              },
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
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
                    Expanded(
                      child: Image.asset(
                        card['image'],
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      card['title'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.extraBold(
                        color: AppColors.pharmacytheme,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
