import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mannheal/constants/Colors.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/CategoryGridBox.dart';
import '../../../constants/CustomSwiper.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../../constants/ImageURL.dart';
import '../../TopCategoriesHome/views/top_categories_home_view.dart';
import '../controllers/home_controller.dart';
import 'home_all_custom_view.dart';

class HomeView extends GetView<HomeController> {
  final homeController = Get.put(HomeController());
  // final box = GetStorage();

  @override
  Widget build(BuildContext context) {
    // bool isFirstTime = box.read('isFirstTime') ?? true;

    // if (isFirstTime) {
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     HomeAllCustomView.showWelcomePopup();
    //   });
    //   box.write('isFirstTime', false);
    // }

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: HomeCustomAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 470,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.themedark,
                    AppColors.white,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [
                    Container(
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade200, width: 0.3),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.themedark.withOpacity(0.1),
                            blurRadius: 2,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              ImageURL.homeimg1,
                              fit: BoxFit.cover,
                              width: 100,
                              height: 80,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  controller.promotionTitle.value,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.extraBold(
                                    color: AppColors.themedark,
                                    fontSize: 10,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  controller.promotionSubtitle.value,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.Medium(
                                    color: AppColors.black,
                                    fontSize: 9,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: AppColors.white,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: controller.cardList.asMap().entries.map((entry) {
                        final index = entry.key;
                        final card = entry.value;
                        return GestureDetector(
                          onTap: () {
                            controller.navigateToPage(index);
                          },
                          child: Container(
                            width: (MediaQuery.of(context).size.width - 30) / 2,
                            height: 155,
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.themedark.withOpacity(0.5),
                                  blurRadius: 1,
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                    card['title'],
                                    style: AppTextStyle.extraBold(
                                      color: Colors.black,
                                      fontSize: 12,
                                    ),
                                  ),
                                  Text(
                                    card['discount'],
                                    style: AppTextStyle.Medium(
                                      color: Colors.green,
                                      fontSize: 10,
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.topCenter,
                                    child: Image.asset(
                                      card['image'],
                                      height: 90,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Top Categories For You",
                    style: AppTextStyle.Bold(color: Colors.black, fontSize: 15),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => TopCategoriesHomeView());
                    },
                    child: Text(
                      "View All",
                      style: AppTextStyle.Bold(
                        color: AppColors.themedark,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Obx(() {
              final categories = controller.topCategories;
              if (categories.isEmpty) {
                return SizedBox(
                  height: 50,
                  child: Center(
                    child: Text(
                      'No categories available',
                      style: AppTextStyle.Medium(fontSize: 12, color: AppColors.black),
                    ),
                  ),
                );
              }
              return SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final imageUrl = category['image'] ?? '';
                    final label = category['label'] ?? 'No Name';
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Column(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.themelight.withOpacity(0.5),
                                  blurRadius: 1,
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: imageUrl.isNotEmpty
                                  ? CachedNetworkImage(
                                      imageUrl: imageUrl,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) => SizedBox(
                                        height: 15,
                                        width: 15,
                                        child: const Center(
                                          child: CircularProgressIndicator(
                                            color: AppColors.white,
                                            strokeWidth: 3,
                                            backgroundColor: AppColors.themedark,
                                          ),
                                        ),
                                      ),
                                      errorWidget: (context, url, error) => const Icon(Icons.error),
                                    )
                                  : const Icon(Icons.image_not_supported),
                            ),
                          ),
                          const SizedBox(height: 2),
                          SizedBox(
                            width: 70,
                            child: Text(
                              label,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: AppTextStyle.Medium(
                                color: Colors.black,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            }),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: CustomSwiper(
                images: controller.swiperImages,
              ),
            ),
            SizedBox(height: 10),
            CategoryGridBox(items: controller.topGridItems),
            SizedBox(height: 10),
          ],
        ),
      ),
      floatingActionButton: Obx(() {
        return AnimatedContainer(
          duration: Duration(milliseconds: 400),
          curve: Curves.easeInOut,
          width: controller.isFabExpanded.value ? 130 : 50,
          height: 50,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.black,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: controller.toggleFab,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (controller.isFabExpanded.value)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: Text(
                          controller.khurakName.value,
                          style: AppTextStyle.Bold(color: Colors.white, fontSize: 18),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  Image.asset(
                    ImageURL.khurak,
                    width: 50,
                    height: 50,
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}