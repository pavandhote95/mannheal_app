import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../controllers/product_detail_controller.dart';



class ProductDetails extends GetView<ProductDetailsController> {
  ProductDetails({super.key});
  @override
  final ProductDetailsController controller = Get.put(ProductDetailsController());
  final PageController pageController = PageController();
  final List<String> imageList = [
    'https://m.media-amazon.com/images/I/61Ljw+7AgHL._AC_UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/71CGN24HZOL._AC_UF350,350_QL80_.jpg',
    'https://m.media-amazon.com/images/I/716Qry31h2L._AC_UF350,350_QL80_.jpg',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const SimpleAppBar(title: 'Product Details'),
      bottomNavigationBar: _buildBottomBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _title(),
            _imageSlider(),
            _priceStrip(),
            _unlockOfferStrip(),
            _offers(),
            _deliveryInfo(),
            _manufacturerInfo(),
            _similarProducts(),
            _descriptionToggle(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar() => SafeArea(
    child: Container(
      height: 70,
      padding:  EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        gradient: AppColors.bottomBarGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Price
          Expanded(
            flex: 2,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() => Text(
                  "₹${(150.00 * controller.quantity.value).toStringAsFixed(2)}",
                  style: AppTextStyle.semiBold(fontSize: 16, color: AppColors.successColor),
                )),
                Text(
                  "Total",
                  style: AppTextStyle.hint(fontSize: 12, color: AppColors.textSecondaryColor),
                ),
              ],
            ),
          ),
          // Quantity Selector
         // _quantitySelector(),
          const SizedBox(width: 8),
          // Add to Cart
          Expanded(
            flex: 3,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.buttonSecondaryColor, AppColors.secondaryColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withOpacity(0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.shopping_bag, color: AppColors.white, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      "Cart",
                      style: AppTextStyle.button(fontSize: 14, color: AppColors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Buy Now
          Expanded(
            flex: 3,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.buttonPrimaryColor, AppColors.primaryColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withOpacity(0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Text(
                  "Buy Now",
                  textAlign: TextAlign.center,
                  style: AppTextStyle.button(fontSize: 14, color: AppColors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  // Widget _quantitySelector() => Obx(() => Container(
  //   height: 40,
  //   decoration: BoxDecoration(
  //     color: AppColors.cardBackgroundColor,
  //     borderRadius: BorderRadius.circular(16),
  //     border: Border.all(color: AppColors.borderColor, width: 0.5),
  //   ),
  //   child: Row(
  //     mainAxisSize: MainAxisSize.min,
  //     children: [
  //       GestureDetector(
  //         onTap: () {
  //           if (controller.quantity.value > 1) {
  //             controller.quantity.value--;
  //           }
  //         },
  //         child: Container(
  //           padding: const EdgeInsets.all(4),
  //           child: const Icon(Icons.remove, size: 16, color: AppColors.accentColor),
  //         ),
  //       ),
  //       Container(
  //         constraints: const BoxConstraints(minWidth: 24),
  //         alignment: Alignment.center,
  //         child: Text(
  //           "${controller.quantity.value}",
  //           style: AppTextStyle.Medium(fontSize: 14, color: AppColors.textPrimaryColor),
  //         ),
  //       ),
  //       GestureDetector(
  //         onTap: () {
  //           controller.quantity.value++;
  //         },
  //         child: Container(
  //           padding: const EdgeInsets.all(4),
  //           child: const Icon(Icons.add, size: 16, color: AppColors.accentColor),
  //         ),
  //       ),
  //     ],
  //   ),
  // ));

  Widget _title() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    child: Text(
      'Apollo Pharmacy Panch Tulsi Drops, 20 ml',
      style: AppTextStyle.extraBold(fontSize: 22, color: AppColors.textPrimaryColor),
    ),
  );

  Widget _imageSlider() => Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            height: 280,
            child: PageView.builder(
              controller: pageController,
              itemCount: imageList.length,
              itemBuilder: (_, index) => Hero(
                tag: 'productImage$index',
                child: Image.network(
                  imageList[index],
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                            : null,
                        color: AppColors.primaryColor,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SmoothPageIndicator(
          controller: pageController,
          count: imageList.length,
          effect: ExpandingDotsEffect(
            activeDotColor: AppColors.pharmacyGreen,
            dotColor: AppColors.greyLight.withOpacity(0.3),
            dotHeight: 8,
            dotWidth: 8,
            expansionFactor: 3,
          ),
        ),
        const SizedBox(height: 12),
      ],
    ),
  );

  Widget _priceStrip() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    child: Row(
      children: [
        Text(
          '₹150.00',
          style: AppTextStyle.extraBold(fontSize: 24, color: AppColors.successColor),
        ),
        const SizedBox(width: 12),
        Text(
          '₹200.00',
          style: AppTextStyle.regular(
            fontSize: 16,
            color: AppColors.textHintColor,
          ).copyWith(decoration: TextDecoration.lineThrough),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.successColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            '25% OFF',
            style: AppTextStyle.label(fontSize: 12, color: AppColors.successColor),
          ),
        ),
      ],
    ),
  );

  Widget _unlockOfferStrip() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.accentColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.card_giftcard,
              color: AppColors.accentColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              "You've Unlocked 31% off!",
              style: AppTextStyle.label(fontSize: 14, color: AppColors.accentColor),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _offers() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Available Offers',
          style: AppTextStyle.semiBold(fontSize: 18, color: AppColors.textPrimaryColor),
        ),
        const SizedBox(height: 12),
        _offerItem("EXTRA100", "Get ₹100 off on orders > ₹2000"),
        const SizedBox(height: 8),
        _offerItem("EXTRA200", "Get ₹200 off on orders > ₹3500"),
      ],
    ),
  );

  Widget _offerItem(String code, String desc) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      gradient: AppColors.cardGradient,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withOpacity(0.05),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppColors.primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.percent,
            size: 18,
            color: AppColors.primaryColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                code,
                style: AppTextStyle.label(fontSize: 14, color: AppColors.textPrimaryColor),
              ),
              Text(
                desc,
                style: AppTextStyle.regular(fontSize: 12, color: AppColors.textSecondaryColor),
              ),
            ],
          ),
        ),
        IconButton(
          icon: const Icon(Icons.copy, size: 20, color: AppColors.textHintColor),
          onPressed: () {},
        ),
      ],
    ),
  );

  Widget _deliveryInfo() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          locationRow("302020, Yash", onChange: () {}),
          const SizedBox(height: 12),
          deliveryTimeRow("25 May, 11:05 pm"),
        ],
      ),
    ),
  );

  Widget locationRow(String location, {VoidCallback? onChange}) => Row(
    children: [
      Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: AppColors.secondaryColor.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.location_on, color: AppColors.secondaryColor, size: 20),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Text(
          location,
          style: AppTextStyle.Medium(fontSize: 14, color: AppColors.textPrimaryColor),
        ),
      ),
      TextButton(
        onPressed: onChange,
        child: Text(
          "Change",
          style: AppTextStyle.label(fontSize: 14, color: AppColors.accentColor),
        ),
      ),
    ],
  );

  Widget deliveryTimeRow(String time) => Row(
    children: [
      Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: AppColors.successColor.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.local_shipping, color: AppColors.successColor, size: 20),
      ),
      const SizedBox(width: 12),
      Text(
        "Delivery by",
        style: AppTextStyle.Medium(fontSize: 14, color: AppColors.textPrimaryColor),
      ),
      const SizedBox(width: 6),
      Text(
        time,
        style: AppTextStyle.semiBold(fontSize: 14, color: AppColors.successColor),
      ),
    ],
  );

  Widget _manufacturerInfo() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Product Information",
            style: AppTextStyle.semiBold(fontSize: 18, color: AppColors.textPrimaryColor),
          ),
          const SizedBox(height: 12),
          infoRow("Manufacturer", "APOLLO HEALTHCO LIMITED", teal: true),
          infoRow("Consume Type", "ORAL"),
          infoRow("Return Policy", "Not Returnable", teal: true),
          infoRow("Expires on or after", "31-12-2026"),
        ],
      ),
    ),
  );

  Widget infoRow(String label, String value, {bool teal = false}) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: AppTextStyle.label(fontSize: 14, color: AppColors.textSecondaryColor),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: AppTextStyle.regular(
              fontSize: 14,
              color: teal ? AppColors.secondaryColor : AppColors.textPrimaryColor,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _similarProducts() {
    final List<Map<String, String>> products = [
      {
        'image': 'https://m.media-amazon.com/images/I/51tFgnZEb6L._AC_UF1000,1000_QL80_.jpg',
        'name': 'Annai Tulsi Kof Syrup',
        'date': 'By 28 May',
        'price': '₹140',
      },
      {
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_cmA22nmQMjO-W0WkT3MHVDqCGqR_1LsMUA&s',
        'name': 'Annai Tulsi Powder',
        'date': 'By 28 May',
        'price': '₹40',
      },
      {
        'image': 'https://img.forestessentialsindia.com/pub/media/cms_page/csf/facial-care/Facial_Care_Our_Iconic_Products_1.jpg',
        'name': 'Dabur Tulsi Booster',
        'date': 'By 24 May',
        'price': '₹195',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Similar Products",
            style: AppTextStyle.semiBold(fontSize: 18, color: AppColors.textPrimaryColor),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 220,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, index) {
                final p = products[index];
                return Container(
                  width: 140,
                  decoration: BoxDecoration(
                    gradient: AppColors.cardGradient,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: Image.network(
                          p['image']!,
                          width: 140,
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(crossAxisAlignment:CrossAxisAlignment.start,
                          children: [
                            Text(
                              p['name']!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyle.Medium(fontSize: 13, color: AppColors.textPrimaryColor),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              p['price']!,
                              style: AppTextStyle.semiBold(fontSize: 14, color: AppColors.successColor),
                            ),
                            Text(
                              p['date']!,
                              style: AppTextStyle.regular(fontSize: 12, color: AppColors.textSecondaryColor),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _descriptionToggle() => Obx(() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () => controller.isDescriptionExpanded.toggle(),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Product Details',
                    style: AppTextStyle.semiBold(fontSize: 18, color: AppColors.textPrimaryColor),
                  ),
                  Icon(
                    controller.isDescriptionExpanded.value
                        ? Icons.expand_less
                        : Icons.expand_more,
                    color: AppColors.accentColor,
                  ),
                ],
              ),
            ),
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  "Apollo Panch Tulsi Drops is a powerful blend of five types of Tulsi, helps boost immunity and relieve cold symptoms. This natural supplement is crafted to support overall wellness with its antioxidant properties and traditional herbal benefits.",
                  style: AppTextStyle.regular(fontSize: 14, color: AppColors.textSecondaryColor),
                ),
              ),
              crossFadeState: controller.isDescriptionExpanded.value
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 300),
            ),
          ],
        ),
      ),
    );
  });
}
