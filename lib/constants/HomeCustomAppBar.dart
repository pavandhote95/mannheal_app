import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mannheal/modules/cart/views/cart_view.dart';
import '../modules/appbar/controllers/appbar_controller.dart';
import '../modules/notification/views/notification_view.dart';
import 'AppTextStyle.dart';
import 'Colors.dart';
import 'ImageURL.dart';




class HomeCustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final AppBarController controller = Get.put(AppBarController());
  @override
  Size get preferredSize => const Size.fromHeight(120);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.themedark,
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() => Row(
                  children: [
                    SizedBox(
                      width: 115,
                      child: Text(
                        controller.locationText.value,
                        maxLines: 2,
                        style: AppTextStyle.Medium(
                            color: Colors.white, fontSize: 10),
                      ),
                    ),
                    Icon(CupertinoIcons.chevron_down,
                        color: AppColors.white, size: 17),
                  ],
                )),
                Row(
                  children: [
                    InkWell(
                      onTap: (){
                        Get.to(NotificationView());
                      },
                      child: Image.asset(ImageURL.notification,
                          width: 22, height: 22, color: Colors.white),
                    ),
                    const SizedBox(width: 10),
                    Image.asset(ImageURL.internet,
                        width: 22, height: 22, color: Colors.white),
                    const SizedBox(width: 10),
                    Image.asset(ImageURL.user,
                        width: 22, height: 22, color: Colors.white),
                    const SizedBox(width: 10),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Search + Cart
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller.searchController,
                    style: AppTextStyle.extraBold(
                        color: AppColors.white, fontSize: 15),
                    onChanged: controller.updateSearchQuery,
                    decoration: InputDecoration(
                      hintText: "Search...",
                      hintStyle: AppTextStyle.light(
                          color: AppColors.white, fontSize: 15),
                      suffixIcon: const Icon(CupertinoIcons.search,
                          color: AppColors.white),
                      filled: true,
                      fillColor: AppColors.white.withOpacity(0.1),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                        BorderSide(color: AppColors.white, width: 0.2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                        BorderSide(color: AppColors.white, width: 0.5),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                InkWell(
                  onTap: (){
                    Get.to(CartView());
                  },
                  child: Container(
                    height: 45,
                    width: 45,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 3),
                      child: Icon(
                        FontAwesomeIcons.cartArrowDown,
                        size: 20,
                        color: AppColors.themedark,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}


class HomeCustomAppBarpharmcy extends StatelessWidget implements PreferredSizeWidget {
  final AppBarController controller = Get.put(AppBarController());

  @override
  Size get preferredSize => const Size.fromHeight(120);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.pharmacytheme,
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() => Row(
                  children: [
                    SizedBox(
                      width: 115,
                      child: Text(
                        controller.locationText.value,
                        maxLines: 2,
                        style: AppTextStyle.Medium(
                            color: Colors.white, fontSize: 10),
                      ),
                    ),
                    Icon(CupertinoIcons.chevron_down,
                        color: AppColors.white, size: 17),
                  ],
                )),
                Row(
                  children: [
                    InkWell(
                      onTap: (){
                        Get.to(NotificationView());
                      },
                      child: Image.asset(ImageURL.notification,
                          width: 22, height: 22, color: Colors.white),
                    ),
                    const SizedBox(width: 10),

                    Image.asset(ImageURL.user,
                        width: 22, height: 22, color: Colors.white),
                    const SizedBox(width: 10),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Search + Cart
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller.searchController,
                    style: AppTextStyle.extraBold(
                        color: AppColors.white, fontSize: 15),
                    onChanged: controller.updateSearchQuery,
                    decoration: InputDecoration(
                      hintText: "Search...",
                      hintStyle: AppTextStyle.light(
                          color: AppColors.white, fontSize: 15),
                      suffixIcon: const Icon(CupertinoIcons.search,
                          color: AppColors.white),
                      filled: true,
                      fillColor: AppColors.white.withOpacity(0.1),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                        BorderSide(color: AppColors.white, width: 0.2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                        BorderSide(color: AppColors.white, width: 0.5),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                InkWell(
                  onTap: (){
                    Get.to(CartView());
                  },
                  child: Container(
                    height: 45,
                    width: 45,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 3),
                      child: Icon(
                        FontAwesomeIcons.cartArrowDown,
                        size: 20,
                        color: AppColors.pharmacytheme,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class HomeCustomAppBarlabtest extends StatelessWidget implements PreferredSizeWidget {
  final AppBarController controller = Get.put(AppBarController());

  @override
  Size get preferredSize => const Size.fromHeight(120);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.labtheme,
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() => Row(
                  children: [
                    SizedBox(
                      width: 115,
                      child: Text(
                        controller.locationText.value,
                        maxLines: 2,
                        style: AppTextStyle.Medium(
                            color: Colors.white, fontSize: 10),
                      ),
                    ),
                    Icon(CupertinoIcons.chevron_down,
                        color: AppColors.white, size: 17),
                  ],
                )),
                Row(
                  children: [

                    Icon(CupertinoIcons.phone,color: AppColors.white,
                      size: 25,
                    ),
                    const SizedBox(width: 10),
                    Image.asset(ImageURL.notification,
                        width: 22, height: 22, color: Colors.white),
                    const SizedBox(width: 10),

                    Image.asset(ImageURL.user,
                        width: 22, height: 22, color: Colors.white),
                    const SizedBox(width: 10),

                  ],
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Search + Cart
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller.searchController,
                    style: AppTextStyle.extraBold(
                        color: AppColors.white, fontSize: 15),
                    onChanged: controller.updateSearchQuery,
                    decoration: InputDecoration(
                      hintText: "Search...",
                      hintStyle: AppTextStyle.light(
                          color: AppColors.white, fontSize: 15),
                      suffixIcon: const Icon(CupertinoIcons.search,
                          color: AppColors.white),
                      filled: true,
                      fillColor: AppColors.white.withOpacity(0.1),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                        BorderSide(color: AppColors.white, width: 0.2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                        BorderSide(color: AppColors.white, width: 0.5),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Container(
                  height: 45,
                  width: 45,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 3),
                    child: Icon(
                      FontAwesomeIcons.cartArrowDown,
                      size: 20,
                      color: AppColors.labtheme,
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
class HomeCustomAppBarEquipement extends StatelessWidget implements PreferredSizeWidget {
  final AppBarController controller = Get.put(AppBarController());

  @override
  Size get preferredSize => const Size.fromHeight(120);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.Equipmenttheme,
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() => Row(
                  children: [
                    SizedBox(
                      width: 115,
                      child: Text(
                        controller.locationText.value,
                        maxLines: 2,
                        style: AppTextStyle.Medium(
                            color: Colors.white, fontSize: 10),
                      ),
                    ),
                    Icon(CupertinoIcons.chevron_down,
                        color: AppColors.white, size: 17),
                  ],
                )),
                Row(
                  children: [

                    Icon(CupertinoIcons.phone,color: AppColors.white,
                      size: 25,
                    ),
                    const SizedBox(width: 10),
                    Image.asset(ImageURL.notification,
                        width: 22, height: 22, color: Colors.white),
                    const SizedBox(width: 10),


                  ],
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Search + Cart
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller.searchController,
                    style: AppTextStyle.extraBold(
                        color: AppColors.white, fontSize: 15),
                    onChanged: controller.updateSearchQuery,
                    decoration: InputDecoration(
                      hintText: "Search...",
                      hintStyle: AppTextStyle.light(
                          color: AppColors.white, fontSize: 15),
                      suffixIcon: const Icon(CupertinoIcons.search,
                          color: AppColors.white),
                      filled: true,
                      fillColor: AppColors.white.withOpacity(0.1),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                        BorderSide(color: AppColors.white, width: 0.2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                        BorderSide(color: AppColors.white, width: 0.5),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Container(
                  height: 45,
                  width: 45,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 3),
                    child: Icon(
                      FontAwesomeIcons.cartArrowDown,
                      size: 20,
                      color: AppColors.labtheme,
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SimpleAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Color? color;

  const SimpleAppBar({
    super.key,
    required this.title,
    this.color,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color ?? AppColors.pharmacytheme,
      ),
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          title,
          style: AppTextStyle.Bold(
            color: AppColors.white,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
    );
  }
}
