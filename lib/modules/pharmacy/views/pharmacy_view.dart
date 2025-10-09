import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mannheal/modules/pharmacy/views/Morecategories/Pharmacymore_categories.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/CustomSwiper.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../../constants/ImageURL.dart';
import '../../uploadPrescoptionlabtests/views/upload_prescoptionlabtests_view.dart';
import '../controllers/pharmacy_controller.dart';
import 'Ayurvedic_product/AyurvedicProductScreen.dart';

class PharmacyView extends GetView<PharmacyController> {
  final pharmacyController = Get.put(PharmacyController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: HomeCustomAppBarpharmcy(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.pharmacytheme, AppColors.white],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [
                    CustomSwiper(images: controller.swiperImages),
                    const SizedBox(height: 15),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: controller.cardList.map((card) {
                        double cardWidth =
                            (MediaQuery.of(context).size.width - 20 - 20) / 3;
                        return InkWell(
                          onTap: () {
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
                                        color: AppColors.pharmacytheme
                                            .withOpacity(0.8),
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
                                            borderRadius:
                                                BorderRadius.circular(12),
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
                    ),
                    SizedBox(height: 10,),
                    GestureDetector(
                      onTap: (){
                        Get.to(() => PharmacyMoreCategories());

                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        height: 45,
                        decoration: BoxDecoration(
                          color:AppColors.pharmacytheme,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text("View More Categories ",
                            style: AppTextStyle.Bold(
                              fontSize: 16,
                              color: AppColors.white,
                            )),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              height: 130,
              // Slightly increased height for better proportion
              width: double.infinity,
              // Full-width container for impact
              decoration: BoxDecoration(
                color: AppColors.white,
                // Kept white background as per your code
                borderRadius: BorderRadius.circular(12),
                // Slightly larger radius for smoother corners
                border: Border.all(
                  color: AppColors.pharmacytheme, // Retained your border color
                  width: 0.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.pharmacytheme.withOpacity(0.1),
                    // Drop shadow with your border color
                    spreadRadius: 1,
                    // Increased spread for a more pronounced shadow
                    blurRadius: 1,
                    // Softer blur for a natural effect
                    offset: Offset(0, 2), // Vertical offset for elevation
                  ),
                ],
              ),
              padding: const EdgeInsets.all(12),
              // Slightly increased padding for balance
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              // Kept your margin
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    ImageURL.prescription,
                    // Assuming ImageURL.prescription is defined
                    height: 100, // Reduced image size for better proportion
                    width: 120,
                    fit: BoxFit.contain, // Added fit to ensure proper scaling
                  ),
                  const SizedBox(width: 5), // Adjusted spacing for clarity
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Upload Your Prescription, Doctor", // Main title
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.black(
                            fontSize: 16, // Slightly larger font for emphasis
                            color: AppColors
                                .pharmacytheme, // Consistent with your border color
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Adjusted spacing for better hierarchy
                        SizedBox(
                          width: double.infinity,
                          height: 40,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Get.to(() => UploadPrescoptionlabtestsView());
                            },
                            icon: Icon(
                              Icons.upload_rounded,
                              size: 20,
                              color: AppColors.white,
                            ),
                            label: Text(
                              "Upload Now",
                              style: AppTextStyle.regular(
                                fontSize: 15,
                                color: AppColors.white,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.pharmacytheme,
                              // Button matches border color
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text("Exclusive Offers",
                  style: AppTextStyle.Bold(fontSize: 15)),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  double screenWidth = constraints.maxWidth;
                  double itemWidth =
                      (screenWidth - 10 - 10) / 2; // screen width minus spacing
                  double itemHeight = 70; // customize height as needed
                  double aspectRatio = itemWidth / itemHeight;

                  return SizedBox(
                    height: 2 * itemHeight + 20,
                    // enough height for 2 rows + spacing
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.offerCards.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: aspectRatio,
                      ),
                      itemBuilder: (context, index) {
                        final offer = controller.offerCards[index];
                        return Container(
                          decoration: BoxDecoration(
                            color: Color(offer['color']),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                offer['image'],
                                height: itemHeight * 0.6,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  offer['text'],
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.Bold(fontSize: 10),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text("Discover Health Essentials",
                      style: AppTextStyle.Bold(fontSize: 15)),
                  Spacer(),
                  Text("View all",
                      style: AppTextStyle.Bold(
                          fontSize: 15, color: AppColors.pharmacytheme)),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 100,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                scrollDirection: Axis.horizontal,
                itemCount: controller.essentialsCards.length,
                separatorBuilder: (_, __) => const SizedBox(width: 15),
                itemBuilder: (_, index) {
                  final item = controller.essentialsCards[index];
                  return Column(
                    children: [
                      Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(item['color']),
                        ),
                        padding: const EdgeInsets.all(5),
                        child: ClipOval(
                          child: Image.asset(
                            item['image'],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        item['title'],
                        style: AppTextStyle.Medium(fontSize: 12),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  );
                },
              ),
            ),
         
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Column(
                    children: [
                      Text("Top Selling Medicine", style: AppTextStyle.Bold(fontSize: 15)),
                      Text("Delivery within 30 mints in Dwarka ", style: AppTextStyle.Bold(fontSize:10 ,color: const Color.fromARGB(255, 118, 116, 116))),
                    ],
                  ),
                  Spacer(),
                  Text("View all",
                      style: AppTextStyle.Bold(
                          fontSize: 15, color: AppColors.pharmacytheme)),
                ],
              ),
            ),
            const SizedBox(height: 10),
Padding(
  padding: const EdgeInsets.all(8.0),
  child: SizedBox(
    height: 175,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: controller.bestSellingProducts.length,
      separatorBuilder: (_, __) => const SizedBox(width: 12),
      itemBuilder: (_, index) {
        final product = controller.bestSellingProducts[index];
        return Container(
          width: 120,
          height: 50,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                blurRadius: 6,
                offset: const Offset(2, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                ),
                child: Center(
                  child: Text(
                    product['image']!,
                    style: const TextStyle(fontSize: 40),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                product['name']!,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    product['price']!,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    ),
  ),
)
,
         SizedBox(height: 20,),   Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text("Why Choose Us?",
                  style: AppTextStyle.Bold(fontSize: 15)),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildWhyUsIcon(Icons.medical_services, "Trusted\nPharmacy"),
                  _buildWhyUsIcon(Icons.delivery_dining, "Fast\nDelivery"),
                  _buildWhyUsIcon(Icons.support_agent, "24x7\nSupport"),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.pharmacytheme.withOpacity(0.1),
                  // subtle background color
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 8,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Get Your Medicines Delivered Fast!',
                      style: AppTextStyle.Bold(fontSize: 18)
                          .copyWith(color: AppColors.pharmacytheme),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: 160,
                      height: 44,
                      child: ElevatedButton(
                        onPressed: () {
                          // TODO: Add your button action here, e.g. navigate to order page
                          Get.snackbar("Order", "Order Now button pressed",
                              snackPosition: SnackPosition.BOTTOM);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.black,
                          // your primary color
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 4,
                        ),
                        child: Text(
                          'Order Now',
                          style: AppTextStyle.Bold(fontSize: 16)
                              .copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWhyUsIcon(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: AppColors.pharmacytheme.withOpacity(0.1),
          child: Icon(
            icon,
            color: AppColors.pharmacytheme,
            size: 30,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: AppTextStyle.Medium(fontSize: 10),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
