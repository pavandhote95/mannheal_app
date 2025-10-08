import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../constants/AppTextStyle.dart';
import '../../../../constants/Colors.dart';
import '../../../../constants/HomeCustomAppBar.dart';
import '../../controllers/top_category_controller/top_category_controller.dart';

class TopCategoryView extends GetView<TopCategoryController> {
  @override
  TopCategoryController controller = Get.put(TopCategoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const SimpleAppBar(title: 'Oral Care Store'),
      body: ListView(
        children: [
          // Header Poster Section
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: AppColors.themelight,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: ClipRRect(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                child: Image.network(
                  "https://img.freepik.com/premium-vector/banner-fresh-healthy-dental-protection-with-toothpaste-toothbrush_80590-10386.jpg",
                  fit: BoxFit.fill,
                )),
          ),

          SizedBox(height: 20),
          // Category Grid
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.categories.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                final item = controller.categories[index];
                return Column(
                  children: [
                    Container(
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.themedark.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: EdgeInsets.all(5),
                      child:
                          Image.network(item["image"]!, fit: BoxFit.fill),
                    ),
                    SizedBox(height: 5),
                    Text(item["title"]!,
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        style: AppTextStyle.regular(
                            fontSize: 13, color: Colors.black)),
                  ],
                );
              },
            ),
          ),

          SizedBox(height: 20),

          // Address Your Concerns
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text("Address Your Concerns",
                style: AppTextStyle.Bold(fontSize: 18, color: Colors.black)),
          ),
          SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(
              spacing: 15,
              runSpacing: 10,
              children: controller.concerns.map((item) {
                return SizedBox(
                  width: 100,
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(item["image"]!,
                            height: 60, width: 60, fit: BoxFit.cover),
                      ),
                      SizedBox(height: 5),
                      Text(item["title"]!,
                          textAlign: TextAlign.center,
                          style: AppTextStyle.regular(
                              fontSize: 12, color: Colors.black)),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),

          SizedBox(height: 24),

          // Budget-Friendly Essentials
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Budget-Friendly Essentials",
                    style:
                        AppTextStyle.Bold(fontSize: 18, color: Colors.black)),
                Text("View All",
                    style: AppTextStyle.regular(
                        fontSize: 13, color: AppColors.primaryColor)),
              ],
            ),
          ),
          SizedBox(height: 12),
          Container(
            height: 180,
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: controller.budgetItems.length,
              separatorBuilder: (_, __) => SizedBox(width: 10),
              itemBuilder: (context, index) {
                final item = controller.budgetItems[index];
                return Container(
                  width: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color:AppColors.grey.withOpacity(0.2)),
                  ),
                  padding: EdgeInsets.all(5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                          child: Image.network(item["image"],
                              fit: BoxFit.contain)),
                      SizedBox(height: 6),
                      Text(item["title"],
                          style: AppTextStyle.regular(
                              fontSize: 12, color: Colors.black),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          if (item["oldPrice"] != null)
                            Text(item["oldPrice"],
                                style: TextStyle(
                                    fontSize: 11,      fontFamily: "Medium",

                                    decoration: TextDecoration.lineThrough,
                                    color: Colors.grey)),
                          SizedBox(width: 4),
                          Text(item["price"],
                              style: AppTextStyle.Bold(
                                  fontSize: 13, color: Colors.green)),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 24),

          // Must-Have Oral Care Products
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text("Must-Have Oral Care Products",
                style: AppTextStyle.Bold(fontSize: 18, color: Colors.black)),
          ),
          SizedBox(height: 12),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.mustHaveGradientTop,
                  AppColors.mustHaveGradientBottom, // Lighter bottom
                ],
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category Chips
                Container(
                  height: 100,
                  padding: const EdgeInsets.only(left: 12),
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.mustHaveCategories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      final item = controller.mustHaveCategories[index];
                      return Obx(() {
                        final isSelected =
                            controller.selectedCategoryIndex.value == index;

                        return GestureDetector(
                          onTap: () => controller.selectCategory(index),
                          child: Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  gradient: isSelected
                                      ? RadialGradient(
                                          colors: [
                                            AppColors.blueLight,
                                            AppColors.pharmacytheme
                                          ],
                                        )
                                      : RadialGradient(
                                          colors: [
                                            AppColors.pharmacytheme,
                                            AppColors.blueLight,
                                          ],
                                        ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    if (isSelected)
                                      BoxShadow(
                                        color: AppColors.primaryColor
                                            .withOpacity(0.3),
                                        blurRadius: 8,
                                        offset: Offset(0, 3),
                                      ),
                                  ],
                                ),
                                padding: const EdgeInsets.all(10),
                                child: Image.network(item["image"]!,
                                    height: 40, width: 40),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item["title"]!,
                                style: AppTextStyle.regular(
                                  fontSize: 12,
                                  color: isSelected
                                      ? AppColors.pharmacytheme
                                      : Colors.black,
                                ),
                              ),
                              if (isSelected)
                                Container(
                                  margin: const EdgeInsets.only(top: 4),
                                  height: 3,
                                  width: 10,
                                  decoration: BoxDecoration(
                                    color: AppColors.pharmacytheme,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                            ],
                          ),
                        );
                      });
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // Product List
                Obx(() {
                  final selectedTitle = controller.mustHaveCategories[
                      controller.selectedCategoryIndex.value]["title"];
                  final products =
                      controller.mustHaveProducts[selectedTitle] ?? [];

                  if (products.isEmpty) {
                    return Center(
                        child: Text("No products available.",
                            style: AppTextStyle.Medium(fontSize: 10)));
                  }

                  return SizedBox(
                    height: 230,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      scrollDirection: Axis.horizontal,
                      itemCount: products.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final product = products[index];
                        final screenWidth = MediaQuery.of(context).size.width;

                        return Container(
                          width: screenWidth * 0.4,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: Colors.white,
                            border: Border.all(color: Colors.grey.shade200),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.08),
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Stack(
                                  alignment: Alignment.topRight,
                                  children: [
                                    Container(
                                      height: 70,
                                      width: double.infinity,
                                      color: Colors.grey.shade50,
                                      child: Image.network(product["image"],
                                          fit: BoxFit.contain),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Icon(Icons.add_box_rounded,
                                          color: AppColors.primaryColor,
                                          size: 20),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                product["title"],
                                style: AppTextStyle.semiBold(
                                    fontSize: 13, color: Colors.black),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(product["subtitle"],
                                  style: AppTextStyle.regular(
                                      fontSize: 11, color: Colors.grey)),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(Icons.access_time,
                                      size: 14, color: Colors.brown),
                                  const SizedBox(width: 4),
                                  Text("3 hr",
                                      style: AppTextStyle.Medium(fontSize: 11)),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Text(product["original"],
                                      style: TextStyle(
                                        fontSize: 11,
                                        decoration: TextDecoration.lineThrough,
                                        color: Colors.grey,
                                      )),
                                  const SizedBox(width: 4),
                                  Text(product["discount"],
                                      style: AppTextStyle.Medium(
                                          fontSize: 11, color: Colors.green)),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(product["price"],
                                  style: AppTextStyle.Bold(
                                      fontSize: 14,
                                      color: AppColors.primaryColor)),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                }),
              ],
            ),
          )
        ],
      ),
    );
  }
}
