import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/ImageURL.dart';
import '../controllers/splash_controller.dart';
import '../../../routes/app_pages.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  final SplashController controller = Get.put(SplashController());

  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // Reactive animation states
  final RxBool showTagline = false.obs;
  final RxBool showIcons = false.obs;
  final RxBool showDeliveryAnimation = false.obs;

  // Store timers to cancel them in dispose
  Timer? _taglineTimer;
  Timer? _iconsTimer;
  Timer? _deliveryAnimationTimer;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();

    // Main animation controller
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    // Logo animation
    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    );

    // Text fade animation
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.6, 1.0, curve: Curves.easeIn),
      ),
    );

    // Sliding animation for elements
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.6, 1.0, curve: Curves.easeOutBack),
      ),
    );

    // Start animation sequence
    _animationController.forward().then((_) {
      // Show tagline
      _taglineTimer = Timer(const Duration(milliseconds: 300), () {
        showTagline.value = true;
      });

      // Show icons
      _iconsTimer = Timer(const Duration(milliseconds: 600), () {
        showIcons.value = true;
      });

      // Show delivery animation
      _deliveryAnimationTimer = Timer(const Duration(seconds: 2), () {
        showDeliveryAnimation.value = true;
        // Delay navigation to allow bottom text animation to complete
        _navigationTimer = Timer(const Duration(milliseconds: 600), () {
          controller.navigateToNextScreen();
        });
      });
    });
  }

  @override
  void dispose() {
    // Cancel timers to prevent callbacks after dispose
    _taglineTimer?.cancel();
    _iconsTimer?.cancel();
    _deliveryAnimationTimer?.cancel();
    _navigationTimer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          // Background design elements
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: AppColors.Equipmenttheme.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -80,
            left: -50,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: AppColors.Equipmenttheme.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Main content
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo with scale animation
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: Container(
                      height: 160,
                      width: double.infinity,
                      padding: const EdgeInsets.all(8),
                      child: Image.asset(
                        ImageURL.logo,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Tagline with slide and fade animation
                  Obx(() => AnimatedOpacity(
                    opacity: showTagline.value ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeIn,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28.0),
                        child: Text(
                          'Medical Equipment Nationwide,30 Minutes Doorstep Pharmacy in Dwarka',
                          textAlign: TextAlign.center,
                          style: AppTextStyle.extraBold(fontSize: 20).copyWith(
                            color: AppColors.Equipmenttheme,
                            height: 1.5,
                            shadows: [
                              const Shadow(
                                color: Colors.black12,
                                offset: Offset(1, 1),
                                blurRadius: 3,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )),

                  const SizedBox(height: 40),

                  // Feature icons with animations
                  Obx(() => AnimatedOpacity(
                    opacity: showIcons.value ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 600),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildFeatureIcon(Icons.access_time_filled_rounded, '30 Min\nDelivery'),
                        _buildFeatureIcon(Icons.local_shipping_rounded, 'Free\nShipping'),
                        _buildFeatureIcon(Icons.verified_rounded, 'Quality\nAssured'),
                      ],
                    ),
                  )),

                  const SizedBox(height: 40),

                  // Delivery animation
                  Obx(() => AnimatedOpacity(
                    opacity: showDeliveryAnimation.value ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 800),
                    child: _buildDeliveryAnimation(),
                  )),
                ],
              ),
            ),
          ),

          // Bottom text
          Obx(() => Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: AnimatedOpacity(
              opacity: showDeliveryAnimation.value ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 600),
              child: Text(
                'Your Trusted Medical Partner',
                textAlign: TextAlign.center,
                style: AppTextStyle.Medium(
                  fontSize: 16,
                  color: AppColors.Equipmenttheme.withOpacity(0.7),
                ),
              ),
            ),
          )),
        ],
      ),
    );
  }

  // Feature icon widget
  Widget _buildFeatureIcon(IconData icon, String label) {
    return Container(
      width: 90,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.Equipmenttheme.withOpacity(0.1),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.Equipmenttheme.withOpacity(0.1),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Icon(
              icon,
              size: 28,
              color: AppColors.Equipmenttheme,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyle.Medium(
              fontSize: 12,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // Animated delivery truck widget
  Widget _buildDeliveryAnimation() {
    return SizedBox(
      height: 90,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Animated line
          Container(
            height: 2,
            width: MediaQuery.of(context).size.width * 0.7,
            color: Colors.grey.withOpacity(0.3),
          ),

          // Animated truck
          TweenAnimationBuilder<double>(
            tween: Tween(begin: -0.3, end: 0.3),
            duration: const Duration(seconds: 2),
            curve: Curves.easeInOut,
            builder: (context, value, child) {
              return Positioned(
                left: MediaQuery.of(context).size.width * (0.5 + value),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.local_shipping_rounded,
                    size: 24,
                    color: Colors.redAccent,
                  ),
                ),
              );
            },
          ),

          // Start point
          Positioned(
            left: MediaQuery.of(context).size.width * 0.2,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.3),
                    blurRadius: 6,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),

          // End point
          Positioned(
            right: MediaQuery.of(context).size.width * 0.2,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: AppColors.Equipmenttheme,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.Equipmenttheme.withOpacity(0.3),
                    blurRadius: 6,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}