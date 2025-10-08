import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/AppTextStyle.dart';
import '../../../../constants/Colors.dart';
import '../../../../constants/HomeCustomAppBar.dart';
import '../../../../constants/ImageURL.dart';
import '../../../Alternativeproductspage/views/alternativeproductspage_view.dart';
import '../../controllers/Ayurvedic_product_controller/AyurvedicProduct_controller.dart';
import '../product_details_view.dart';

class AyurvedicProductScreen extends GetView<AyurvedicProductController> {
  @override
  final AyurvedicProductController controller =
      Get.put(AyurvedicProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const SimpleAppBar(title: 'Ayurvedic Products'),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16.0, top: 8, bottom: 8),
            child: SizedBox(
              height: 100,
              child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.categories.length,
                  separatorBuilder: (_, __) => SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final category = controller.categories[index];
                    return Obx(() {
                      final isSelected =
                          controller.selectedCategory.value == category;
                      return GestureDetector(
                        onTap: () => controller.changeCategory(category),
                        child: Column(
                          children: [
                            AnimatedContainer(
                              duration: Duration(milliseconds: 200),
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.pharmacytheme.withOpacity(0.1)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.grey.withOpacity(0.1),
                                    blurRadius: 6,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.pharmacytheme
                                      : Colors.grey.shade200,
                                  width: isSelected ? 1.5 : 1,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 28,
                                    backgroundColor: Colors.white,
                                    backgroundImage:
                                        AssetImage(ImageURL.darbarimage),
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    category,
                                    style: AppTextStyle.Medium(
                                      fontSize: 12,
                                      color: isSelected
                                          ? AppColors.themedark
                                          : Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    });
                  }),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Obx(() => Row(
                  children: [
                    Text(
                      controller.selectedCategory.value,
                      style: AppTextStyle.Bold(
                          fontSize: 18, color: AppColors.themedark),
                    ),
                    Spacer(),
                    Text(
                      '${controller.filteredProducts.length} items',
                      style: AppTextStyle.regular(
                          fontSize: 12, color: Colors.grey),
                    ),
                  ],
                )),
          ),
            Expanded(
              child: Obx(() {
                final filteredProducts = controller.filteredProducts;
                if (filteredProducts.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 50, color: Colors.grey.shade300),
                        SizedBox(height: 16),
                        Text(
                          "No products found",
                          style: AppTextStyle.Medium(fontSize: 16, color: Colors.grey),
                        ),
                        Text(
                          "Try another category",
                          style: AppTextStyle.regular(fontSize: 14, color: Colors.grey.shade400),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: filteredProducts.length,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  itemBuilder: (context, index) {
                    final product = filteredProducts[index];
                    final isBestseller = index == 0 || index == 1;

                    return GestureDetector(
                      onTap: () {
                        Get.to(() => ProductDetails());
                      },
                      child: Card(
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        color: AppColors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Image with Bestseller
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Stack(
                                  children: [
                                    Image.asset(
                                      ImageURL.darbarimage,
                                      height: 100,
                                      width: 100,
                                      fit: BoxFit.cover,
                                    ),
                                    if (isBestseller)
                                      Positioned(
                                        top: 8,
                                        left: 8,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: AppColors.themedark,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            "Bestseller",
                                            style: AppTextStyle.regular(fontSize: 10, color: Colors.white),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),

                              SizedBox(width: 12),

                              // Title, Price, Buttons
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product['title'],
                                      style: AppTextStyle.Medium(fontSize: 14),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Text(
                                          "₹${product['price']}",
                                          style: AppTextStyle.extraBold(fontSize: 16, color: AppColors.themedark),
                                        ),
                                        if (product.containsKey('oldPrice'))
                                          Padding(
                                            padding: const EdgeInsets.only(left: 4.0),
                                            child: Text(
                                              "₹${product['oldPrice']}",
                                              style: AppTextStyle.regular(
                                                fontSize: 12,
                                                color: Colors.grey,
                                              ).copyWith(decoration: TextDecoration.lineThrough),
                                            ),
                                          ),
                                      ],
                                    ),
                                    SizedBox(height: 4),

                                    if (product.containsKey('discount') && product['discount'] != null)
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: Colors.green.shade100,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          "${product['discount']} OFF", // e.g. "10% OFF"
                                          style: AppTextStyle.regular(fontSize: 12, color: Colors.green.shade800),
                                        ),
                                      ),

                                    SizedBox(height: 4),

                                    // New: Delivery Info
                                    if (product.containsKey('delivery') && product['delivery'] != null)
                                      Text(
                                        "Delivery: ${product['delivery']}", // e.g. "Free" or "₹50"
                                        style: AppTextStyle.regular(fontSize: 12, color: Colors.grey.shade700),
                                      ),
                                    SizedBox(height: 4),

                                    // Buttons
                                    Row(
                                      children: [
                                        Expanded(
                                          child: GestureDetector(
                                            onTap: () {
                                              Get.to(() => AlternativeproductspageView());
                                            },

                                            child: Container(
                                              padding: EdgeInsets.symmetric(vertical: 6),
                                              decoration: BoxDecoration(
                                                color: AppColors.themelight.withOpacity(0.2),
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(
                                                  color: AppColors.themedark.withOpacity(0.3),
                                                  width: 1,
                                                ),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Alternatives",
                                                  style: AppTextStyle.regular(
                                                    fontSize: 12,
                                                    color: AppColors.themedark,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 8),
                                        Expanded(
                                          child: GestureDetector(
                                            onTap: () {
                                              // controller.addToCart(product);
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(vertical: 6),
                                              decoration: BoxDecoration(
                                                color: AppColors.themedark,
                                                borderRadius: BorderRadius.circular(8),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black.withOpacity(0.1),
                                                    blurRadius: 6,
                                                    offset: Offset(0, 3),
                                                  ),
                                                ],
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Add to Cart",
                                                  style: AppTextStyle.regular(
                                                    fontSize: 12,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
        ],
      ),
    );
  }
}
