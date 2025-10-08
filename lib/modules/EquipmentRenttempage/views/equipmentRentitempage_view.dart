import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mannheal/customfaction/CustomButton.dart';

import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../controllers/equipmentRenttempage_controller.dart';

class EquipmentRentItemPageView extends StatelessWidget {
  final EquipmentbuyitempageController controller =
      Get.put(EquipmentbuyitempageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: SimpleAppBar(
        title: "Rent Equipment",
        color: AppColors.Equipmenttheme,
      ),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.newlyCards.length,
          itemBuilder: (context, index) {
            final item = controller.newlyCards[index];
            final bool hasDiscount = item['discountRentalPrice'] != null;

            return GestureDetector(
              onTap: () {
                // Handle item tap
              },
              child: Card(
                elevation:1,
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
                      // Image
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

                      // Text content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Brand Name

                            // Title
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'] ?? '',
                                  style: AppTextStyle.Medium(fontSize: 12),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Spacer(),
                                Text(
                                  item['brand'] ?? '',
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
                              item['description'] ?? 'Available for rent',
                              style: AppTextStyle.regular(
                                fontSize: 12,
                                color: AppColors.grey,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            // Rating

                            const SizedBox(height: 4),

                            Row(
                              children: [
                                Text(
                                  "Rental: ${item['rentalPeriod'] ?? 'Per Day'}",
                                  style: AppTextStyle.regular(
                                      fontSize: 12, color: AppColors.grey),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 16,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      item['rating']?.toStringAsFixed(1) ??
                                          '4.5',
                                      style: AppTextStyle.regular(
                                        fontSize: 12,
                                        color: AppColors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),

                            // Price
                            if (hasDiscount)
                              Text(
                                '₹${item['rentalPrice']}/${item['rentalPeriod']?.toLowerCase() ?? 'day'}',
                                style: AppTextStyle.regular(
                                  fontSize: 12,
                                  color: AppColors.grey,
                                ).copyWith(
                                    decoration: TextDecoration.lineThrough),
                              ),
                            if (hasDiscount) const SizedBox(width: 6),
                            Text(
                              '₹${item['discountRentalPrice'] ?? item['rentalPrice']}/${item['rentalPeriod']?.toLowerCase() ?? 'day'}',
                              style: AppTextStyle.extraBold(
                                  fontSize: 15,
                                  color: AppColors.Equipmenttheme),
                            ),

                            const SizedBox(height: 8),

                            // Rent Now Button

                            CustomButton(
                                height: 30,
                                borderRadius: 5,
                                fontSize: 15,
                                text: "Rent Now",
                                onTap: () {
                                  controller.addToCart(index);
                                },
                                backgroundColor: AppColors.Equipmenttheme,
                                textColor: AppColors.white),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
