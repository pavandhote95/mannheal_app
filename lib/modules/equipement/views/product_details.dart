import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mannheal/constants/HomeCustomAppBar.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../customfaction/CustomButton.dart';
import '../controllers/product_details_controller.dart';

class ProductDetailsView extends StatelessWidget {
  final EquipmentProductDetailsController controller = Get.put(EquipmentProductDetailsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: SimpleAppBar(
        title: "Product Details",
        color: AppColors.Equipmenttheme,
      ),
      bottomNavigationBar: Obx(() => BottomAppBar(
        color: AppColors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Total price display
            Text(
              "₹${controller.totalPrice}",
              style: AppTextStyle.Bold(
                  fontSize: 20, color: AppColors.Equipmenttheme),
            ),

            // Buy Now button
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: CustomButton(
                  text: "Buy Now",
                  onTap: () {
                    Get.snackbar(
                      'Purchase',
                      'Purchased ${controller.quantity.value} item(s) for ₹${controller.totalPrice}',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                  backgroundColor: AppColors.Equipmenttheme,
                  textColor: Colors.white,
                  fontSize: 18,
                  borderRadius: 12,
                ),
              ),
            ),
          ],
        ),
      )),

      body: Obx(() => SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Carousel (unchanged)
            Stack(
              children: [
                SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: PageView.builder(
                    controller: controller.pageController,
                    itemCount: controller.imageList.length,
                    onPageChanged: controller.changePageIndex,
                    itemBuilder: (context, index) {
                      return Image.network(
                        controller.imageList[index],
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return Center(
                            child: CircularProgressIndicator(
                              value: progress.expectedTotalBytes != null
                                  ? progress.cumulativeBytesLoaded /
                                  progress.expectedTotalBytes!
                                  : null,
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) =>
                            Center(
                                child: Icon(Icons.broken_image,
                                    size: 50, color: Colors.grey)),
                      );
                    },
                  ),
                ),
                Positioned(
                  bottom: 12,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      controller.imageList.length,
                          (index) => AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        width: controller.currentPageIndex.value == index
                            ? 14
                            : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: controller.currentPageIndex.value == index
                              ? AppColors.Equipmenttheme
                              : Colors.white.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Details Section
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.item['title'],
                    style: AppTextStyle.Bold(
                        fontSize: 22, color: AppColors.black),
                  ),
                  const SizedBox(height: 8),

                  // Price and Discount Row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "₹${controller.item['price']}",
                        style: AppTextStyle.Bold(
                            fontSize: 24, color: AppColors.Equipmenttheme),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        "₹${controller.item['originalPrice']}",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,  // or just remove this line
                        ),

                      ),
                      const SizedBox(width: 10),
                      Text(
                        controller.item['discountPercent'],
                        style: AppTextStyle.Bold(
                            fontSize: 16, color: Colors.redAccent),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Quantity Selector Row
                  Row(
                    children: [
                      Text(
                        'Quantity:',
                        style: AppTextStyle.Medium(
                          fontSize: 16,
                          color: AppColors.black,
                        ),
                      ),
                      const SizedBox(width: 20),

                      // Decrement Button
                      InkWell(
                        onTap: () {
                          if (controller.quantity.value > 1) {
                            controller.quantity.value--;
                            controller.calculateTotalPrice();
                          }
                        },
                        borderRadius: BorderRadius.circular(4),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.Equipmenttheme,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          padding: EdgeInsets.all(4),
                          child: Icon(
                            Icons.remove,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Quantity Display
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: Text(
                          '${controller.quantity.value}',
                          style: AppTextStyle.Bold(
                              fontSize: 18, color: AppColors.black),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Increment Button
                      InkWell(
                        onTap: () {
                          controller.quantity.value++;
                          controller.calculateTotalPrice();
                        },
                        borderRadius: BorderRadius.circular(4),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.Equipmenttheme,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          padding: EdgeInsets.all(4),
                          child: Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  Text(
                    controller.item['gstInfo'],
                    style:
                    AppTextStyle.hint(fontSize: 14, color:AppColors.black),
                  ),
                  const SizedBox(height: 6),

                  Text(
                    controller.item['offerText'],
                    style: AppTextStyle.regular(
                        fontSize: 14, color: AppColors.Equipmenttheme),
                  ),

                  const SizedBox(height: 24),

                  // FREE GIFT Box (unchanged)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "FREE GIFT",
                          style: AppTextStyle.Medium(
                              fontSize: 18, color: Colors.green.shade800),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Coupon Code: ${controller.item['coupon']}",
                          style: AppTextStyle.regular(
                              fontSize: 14, color: Colors.green.shade700),
                        ),
                        Text(
                          "Gift: ${controller.item['gift']}",
                          style: AppTextStyle.regular(
                              fontSize: 14, color: Colors.green.shade700),
                        ),
                        Text(
                          "Additional Discount: ${controller.item['additionalDiscount']}",
                          style: AppTextStyle.regular(
                              fontSize: 14, color: Colors.green.shade700),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Available Colours (unchanged)
                  Text(
                    "Available Colours",
                    style: AppTextStyle.Medium(
                        fontSize: 18, color: AppColors.black),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children:
                    controller.item['colors'].map<Widget>((color) {
                      return Chip(
                        label: Text(
                          color,
                          style: AppTextStyle.regular(
                              fontSize: 14, color: AppColors.black),
                        ),
                        backgroundColor: Colors.grey.shade200,
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 24),

                  // Info Icons Row (unchanged)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _infoIconTile(Icons.local_shipping,
                          controller.item['delivery']),
                      _infoIconTile(
                          Icons.cancel, controller.item['cancellation']),
                      _infoIconTile(
                          Icons.replay, controller.item['replacement']),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Product Details Title (unchanged)
                  Text(
                    "Product Details",
                    style: AppTextStyle.Bold(
                        fontSize: 22, color: AppColors.black),
                  ),
                  const SizedBox(height: 12),

                  // Description Text (unchanged)
                  Text(
                    controller.item['description'],
                    style: AppTextStyle.regular(
                        fontSize: 14, color: AppColors.black),
                  ),
                  const SizedBox(height: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Key Features:',
                        style: AppTextStyle.Bold(
                            fontSize: 18, color: AppColors.black),
                      ),
                      const SizedBox(height: 8),
                      ...List.generate(
                        controller.item['keyFeatures'].length,
                            (index) => Text(
                          '• ${controller.item['keyFeatures'][index]}',
                          style: AppTextStyle.regular(
                              fontSize: 14, color: AppColors.black),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Benefits:',
                        style: AppTextStyle.Bold(
                            fontSize: 18, color: AppColors.black),
                      ),
                      const SizedBox(height: 8),
                      ...List.generate(
                        controller.item['benefits'].length,
                            (index) => Text(
                          '• ${controller.item['benefits'][index]}',
                          style: AppTextStyle.regular(
                              fontSize: 14, color: AppColors.black),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      )),
    );
  }

  Widget _infoIconTile(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: AppColors.Equipmenttheme, size: 30),
        const SizedBox(height: 8),
        Text(
          label,
          style: AppTextStyle.hint(fontSize: 12, color: AppColors.black),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

