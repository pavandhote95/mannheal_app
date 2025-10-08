import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Colors.dart';

class CustomSwiper extends StatelessWidget {
  final List<String> images; // List of asset image paths
  final double height;
  final double borderRadius;

  const CustomSwiper({
    Key? key,
    required this.images,
    this.height = 180,
    this.borderRadius = 10,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      color: Colors.transparent,
      child: Swiper(
        layout: SwiperLayout.DEFAULT,
        autoplay: true,
        itemCount: images.length,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.all(2.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(borderRadius),
              child: Image.asset(
                images[index],
                fit: BoxFit.cover,
              ),
            ),
          );
        },
        pagination: SwiperPagination(
          builder: DotSwiperPaginationBuilder(
            color: AppColors.white,
            activeColor: AppColors.themedark,
            size: 10.0,
            activeSize: 10.0,

          ),
        ),
        viewportFraction: 1.0,
        scale: 1.0,
      ),
    );
  }
}
class CustomSwiper1 extends StatelessWidget {
  final List<String> images; // List of asset image paths
  final double height;
  final double borderRadius;

  const CustomSwiper1({
    Key? key,
    required this.images,
    this.height = 180,
    this.borderRadius = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      color: Colors.transparent,
      child: Swiper(
        layout: SwiperLayout.DEFAULT,
        autoplay: true,
        itemCount: images.length,
        itemBuilder: (BuildContext context, int index) {
          return Image.asset(
            images[index],
            fit: BoxFit.cover,
          );
        },
        // pagination: SwiperPagination(
        //   builder: DotSwiperPaginationBuilder(
        //     color: AppColors.white,
        //     activeColor: AppColors.themedark,
        //     size: 10.0,
        //     activeSize: 10.0,
        //
        //   ),
        // ),
        viewportFraction: 1.0,
        scale: 2.0,
      ),
    );
  }
}
