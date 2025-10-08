import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../../constants/ImageURL.dart';
import '../controllers/alternativeproductspage_controller.dart';

class AlternativeproductspageView extends GetView<AlternativeproductspageController> {
  @override
  final AlternativeproductspageController controller =
  Get.put(AlternativeproductspageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const SimpleAppBar(title: 'Ayurvedic Products'),

      body: Obx(() {
        final alternatives = controller.alternativeProducts;

        if (alternatives.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_off, size: 50, color: Colors.grey.shade300),
                SizedBox(height: 16),
                Text(
                  "No alternative products found",
                  style: AppTextStyle.Medium(fontSize: 16, color: Colors.grey),
                ),
                Text(
                  "Try another product",
                  style: AppTextStyle.regular(fontSize: 14, color: Colors.grey.shade400),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: alternatives.length,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          itemBuilder: (context, index) {
            final product = alternatives[index];
            return Card(
              elevation: 2,
              margin: const EdgeInsets.symmetric(vertical: 6),
              color: AppColors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        product['image'],
                        height: 90,
                        width: 90,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product['title'],
                            style: AppTextStyle.Medium(fontSize: 14),
                          ),
                          SizedBox(height: 4),
                          Row(

                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,

                            children: [

                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.themelight.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  "Brand: ${product['brand']}",
                                  style: AppTextStyle.extraBold(
                                    fontSize: 13,
                                    color: AppColors.themedark,
                                  ),
                                ),
                              ),       SizedBox(width: 5,),   Text(
                                "₹${product['price']}",
                                style: AppTextStyle.extraBold(fontSize: 16, color: AppColors.themedark),
                              ),


                            ],
                          ),

                          SizedBox(height: 5),


                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    // Add to cart logic
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(vertical: 10),
                                    decoration: BoxDecoration(
                                      color: AppColors.themedark,
                                      borderRadius: BorderRadius.circular(8),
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
            );
          },
        );
      }),
    );
  }
}
