import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mannheal/customfaction/CustomButton.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../controllers/equipmentbuyitempage_controller.dart';

class EquipmentBuyItemPageView extends StatelessWidget {
  final EquipmentBuyItemPageController controller =
      Get.put(EquipmentBuyItemPageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: SimpleAppBar(
        title: "Buy Equipment",
        color: AppColors.Equipmenttheme,
      ),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.productCards.length,
          itemBuilder: (context, index) {
            final item = controller.productCards[index];
            final bool hasDiscount = item['discountPrice'] != null;

            return Card(
              elevation: 1,
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        item['image'],
                        height: 100,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title & Brand
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item['title'],
                                  style: AppTextStyle.Medium(fontSize: 12),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                item['brand'],
                                style: AppTextStyle.extraBold(
                                  fontSize: 12,
                                  color: AppColors.black,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          // Description
                          Text(
                            item['description'],
                            style: AppTextStyle.regular(
                              fontSize: 12,
                              color: AppColors.grey,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          // Rating
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                item['rating']?.toStringAsFixed(1) ?? '4.5',
                                style: AppTextStyle.regular(
                                  fontSize: 12,
                                  color: AppColors.grey,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          // Price
                          if (hasDiscount)
                            Row(
                              children: [
                                Text(
                                  '₹${item['price']}',
                                  style: AppTextStyle.regular(
                                    fontSize: 12,
                                    color: AppColors.grey,
                                  ).copyWith(
                                      decoration: TextDecoration.lineThrough),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '₹${item['discountPrice'] ?? item['price']}',
                                  style: AppTextStyle.extraBold(
                                      fontSize: 15,
                                      color: AppColors.Equipmenttheme),
                                ),
                              ],
                            ),
                          const SizedBox(height: 8),
                          // Buy Button
                          CustomButton(
                            height: 30,
                            borderRadius: 5,
                            fontSize: 15,
                            text: "Buy Now",
                            onTap: () {
                              controller.addToCart(index);
                            },
                            backgroundColor: AppColors.Equipmenttheme,
                            textColor: AppColors.white,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
