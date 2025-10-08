import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mannheal/modules/equipement/views/AllCategoriesPage.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/HomeCustomAppBar.dart';

import '../../EquipmentBuyitempage/views/equipmentbuyitempage_view.dart';
import '../../EquipmentRenttempage/views/equipmentRentitempage_view.dart';
import '../controllers/equipement_controller.dart';
import 'Equipement_customview.dart';

class EquipementView extends GetView<EquipementController> {
  final equipementController = Get.put(EquipementController());
  int selectedTabIndex = 0; // put inside your controller or StatefulWidget

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: HomeCustomAppBarEquipement(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.Equipmenttheme, AppColors.white],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(

                  children: [
                    Align(
                         alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: (){
                          Get.to(() => EquipmentBuyItemPageView());
                        },
                        child: Text(
                          "Browse by Category",
                          style: AppTextStyle.Bold(
                              color: AppColors.white, fontSize: 18),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: controller.cardList.map((card) {
                        double cardWidth =
                            (MediaQuery.of(context).size.width - 20 - 20) / 3;
                        return GestureDetector(
                          onTap: (){
                            Get.to(() => EquipmentRentItemPageView());
                          },
                          child: Container(
                            width: cardWidth,
                            height: 120,
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: AppColors.white,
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
                                Image.asset(
                                  card['image'],
                                  fit: BoxFit.cover,
                                ),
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
                      }).toList(),
                    ),
                    SizedBox(height: 10,),

                    GestureDetector(
                      onTap: (){
                        Get.to(() => AllCategoriesPage());

                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        height: 45,
                        decoration: BoxDecoration(
                          color:AppColors.Equipmenttheme,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text("View More Categories ",
                            style: AppTextStyle.Bold(
                              fontSize: 16,
                              color: AppColors.white,
                            )),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
            ),
            Padding (
              padding: const EdgeInsets.all(10.0),
              child: Text(
                "Trusted by 50,000+ Patients",
                style: AppTextStyle.Bold(color: Colors.black, fontSize: 15),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: controller.featuresList.map((feature) {
                  return FeatureBox(text: feature['title']);
                }).toList(),
              ),
            ),
            const SizedBox(height: 15),
            HospitalQuoteBox(),
            AssistanceBox (),
            // Padding(
            //   padding: const EdgeInsets.all(10.0),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     crossAxisAlignment: CrossAxisAlignment.center,
            //     children: [
            //       Text(
            //         "Top Equipment for Rent",
            //         style: AppTextStyle.Bold(color: Colors.black, fontSize: 15),
            //       ),
            //       GestureDetector(
            //         onTap: (){
            //           Get.to(() => EquipmentRentItemPageView());
            //         },
            //         child: Text(
            //           "View All",
            //           style: AppTextStyle.Bold(
            //               color: AppColors.Equipmenttheme, fontSize: 15),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Obx(() {
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      CustomTab(
                        index: 0,
                        selectedIndex: equipementController.selectedTabIndex.value,
                        label: "Best Sellers",
                        icon: Icons.star,
                        onTap: (i) {
                          equipementController.updateTab(i);
                        },
                      ),
                      const SizedBox(width: 10),
                      CustomTab(
                        index: 1,
                        selectedIndex: equipementController.selectedTabIndex.value,
                        label: "New Arrivals",
                        icon: Icons.fiber_new,
                        onTap: (i) {
                          equipementController.updateTab(i);
                        },
                      ),
                      const SizedBox(width: 10),
                      CustomTab(
                        index: 2,
                        selectedIndex: equipementController.selectedTabIndex.value,
                        label: "Most Rented",
                        icon: Icons.wb_sunny,
                        onTap: (i) {
                          equipementController.updateTab(i);
                        },
                      ),
                    ],
                  ),
                );
              }),
            ),
            SizedBox(
              height: 180,
              child: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.newlyCards.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (_, index) {
                    final item = controller.newlyCards[index];
                    return Container(
                      width: 170,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade300, width: 1),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(2, 2),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Product Image / Emoji
                            Text(item['emoji'] ?? "💊", style: const TextStyle(fontSize: 28)),

                            // Title
                            Text(
                              item['title'],
                              style: AppTextStyle.Bold(fontSize: 13, color: Colors.black),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),

                            // Brand
                            Text(                            overflow: TextOverflow.ellipsis,

                              item['description'] ?? "",
                              maxLines: 2,
                              style: AppTextStyle.Medium(
                                  fontSize: 11, color: Colors.grey.shade600),
                            ),

                            // Price
                            Text(
                              "₹ ${item['discountPrice'] ?? item['price']}/day",
                              style: AppTextStyle.Bold(
                                  fontSize: 14, color: AppColors.Equipmenttheme),
                            ),

                            // Rent / Buy Buttons
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                // Rent Button
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      Get.to(() => EquipmentRentItemPageView());

                                      // TODO: Rent action
                                    },
                                    child: Container(
                                      height: 30,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        border: Border.all(color: AppColors.Equipmenttheme, width: 1),
                                        borderRadius: BorderRadius.circular(6),
                                        color: Colors.white,
                                      ),
                                      child: Text(
                                        "Rent",
                                        style: AppTextStyle.Bold(
                                          fontSize: 11,
                                          color: AppColors.Equipmenttheme,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width:5),

                                // Buy Button
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      Get.to(() => EquipmentBuyItemPageView());
                                    },
                                    child: Container(
                                      height: 30,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6),
                                        color: AppColors.Equipmenttheme,
                                      ),
                                      child: Text(
                                        "Buy",
                                        style: AppTextStyle.Bold(
                                          fontSize: 11,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),
            PromoBanner(),

            FeatureGrid(),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text("Top Categories",
                  style: AppTextStyle.Bold(fontSize: 15)),
            ),
            const SizedBox(height: 10),

            LayoutBuilder(
              builder: (context, constraints) {
                double screenWidth = constraints.maxWidth;
                int crossAxisCount = (screenWidth ~/ 90)
                    .clamp(3, 6); // 90 is approx width per item
                double itemWidth =
                    (screenWidth - (crossAxisCount - 1) * 5 - 10) /
                        crossAxisCount;
                double itemHeight =
                    90; // estimated height per item (circle + text)
                double aspectRatio = itemWidth / itemHeight;

                return SizedBox(
                  height:
                      (controller.categoryList.length / crossAxisCount).ceil() *
                          itemHeight,
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemCount: controller.categoryList.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 5,
                      mainAxisSpacing: 5,
                      childAspectRatio: aspectRatio,
                    ),
                    itemBuilder: (context, index) {
                      final item = controller.categoryList[index];
                      return Column(
                        children: [
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.pharmacytheme.withOpacity(0.5),
                            ),
                            padding: const EdgeInsets.all(2),
                            child: ClipOval(
                              child: Image.asset(
                                item['image']!,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item['title'] ?? '',
                            style: AppTextStyle.Medium(fontSize: 10),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      );
                    },
                  ),
                );
              },
            ),

          ],
        ),
      ),
    );
  }
}
