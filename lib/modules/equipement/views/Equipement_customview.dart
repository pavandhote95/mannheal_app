import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mannheal/constants/Colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../constants/AppTextStyle.dart';

class FeatureBox extends StatelessWidget {
  final String text;

  const FeatureBox({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.green.shade100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_box, color: Colors.green, size: 18),
          const SizedBox(width: 6),
          Text(
            text,
            style: AppTextStyle.Bold(
              fontSize: 10,
              color: Colors.green.shade800,
            ),
          ),
        ],
      ),
    );
  }
}
class HospitalQuoteBox extends StatelessWidget {
  const HospitalQuoteBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient:  LinearGradient(
          colors: [            AppColors.Equipmenttheme
            ,  AppColors.Equipmenttheme.withOpacity(0.8),], // Purple gradient
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Title
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("🏥 ",
                  style: TextStyle(fontSize: 18)), // Emoji icon
              Text(
                "Ordering for a Hospital or Clinic?",
                style: AppTextStyle.Bold(
                  fontSize: 15,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          // Subtitle
          Text(
            "Get custom quotes & B2B pricing for bulk orders",
            style: AppTextStyle.Medium(
              fontSize: 12,
                color: AppColors.white.withOpacity(0.9),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          // Button
          ElevatedButton.icon(
            onPressed: () {
              // TODO: Navigate to Get Quote Page
            },
            style: ElevatedButton.styleFrom(
              backgroundColor:        AppColors.white,

              foregroundColor: Colors.deepPurple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            icon: const Icon(Icons.assignment_outlined, size: 18,color: AppColors.black,),
            label: Text(
              "Get Quote",
              style: AppTextStyle.Bold(
                fontSize: 14,
                color: AppColors.Equipmenttheme,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class AssistanceBox extends StatelessWidget {
  const AssistanceBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.Equipmenttheme.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title Row
          Row(
            children: [
              Icon(Icons.phone_in_talk,
                  color: AppColors.Equipmenttheme, size: 18),
              const SizedBox(width: 8),
              Text(
                "Need Assistance? Talk to a Specialist Now",
                style: AppTextStyle.Bold(
                  fontSize: 13,
                  color: AppColors.Equipmenttheme,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Call action
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.Equipmenttheme,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text(
                    "Call Now",
                    style: AppTextStyle.Bold(
                        fontSize: 14, color: AppColors.white),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Chat action
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade600,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text(
                    "Chat",
                    style: AppTextStyle.Bold(
                        fontSize: 14, color: AppColors.white),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
class CustomTab extends StatelessWidget {
  final int index;
  final int selectedIndex;
  final String label;
  final IconData icon;
  final Function(int) onTap;

  const CustomTab({
    super.key,
    required this.index,
    required this.selectedIndex,
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = index == selectedIndex;
    final color = isSelected ? AppColors.Equipmenttheme : Colors.grey.shade600;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 4),
              Text(
                label,
                style: isSelected
                    ? AppTextStyle.Bold(fontSize: 13, color: color)
                    : AppTextStyle.Medium(fontSize: 13, color: color),
              ),
            ],
          ),
          const SizedBox(height: 3),
          if (isSelected)
            Container(
              height: 2,
              width: 100,
              color: color,
            ),
        ],
      ),
    );
  }
}

class PromoBanner extends StatefulWidget {
  const PromoBanner({Key? key}) : super(key: key);

  @override
  State<PromoBanner> createState() => _PromoBannerState();
}

class _PromoBannerState extends State<PromoBanner> {
  final PageController _pageController = PageController();

  final List<Map<String, String>> banners = [
    {
      "title": "Top Rented Products",
      "subtitle": "BiPAP, CPAP & more starting ₹99/day",
      "button": "Rent Now",
    },
    {
      "title": "Best Sellers",
      "subtitle": "Trending products at best price",
      "button": "Shop Now",
    },
    {
      "title": "New Arrivals",
      "subtitle": "Latest medical equipments available",
      "button": "Explore",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 140,
          child: PageView.builder(
            controller: _pageController,
            itemCount: banners.length,
            itemBuilder: (_, index) {
              final item = banners[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1976D2), Color(0xFF42A5F5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      "⚡ ${item["title"]}",
                      style: AppTextStyle.Bold(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),

                    // Subtitle
                    Text(
                      item["subtitle"]!,
                      style: AppTextStyle.Medium(
                        fontSize: 16,
                        color: Colors.white,
                      ),

                    ),
                    const Spacer(),

                    // Button
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                      ),
                      child: Text(
                        item["button"]!,
                        style: AppTextStyle.Bold(
                          fontSize: 14,
                          color: AppColors.Equipmenttheme,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 2),

        // Dot Indicator
        SmoothPageIndicator(
          controller: _pageController,
          count: banners.length,
          effect: const ExpandingDotsEffect(
            activeDotColor: Colors.blue,
            dotHeight: 6,
            dotWidth: 6,
          ),
        ),
      ],
    );
  }
}
class FeatureGrid extends StatelessWidget {
  const FeatureGrid({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final features = [
      {"icon": Icons.build, "label": "Repair Equipment at\nHome"},
      {"icon": Icons.inventory_2, "label": "Bulk Order? Tap Here"},
      {"icon": Icons.support_agent, "label": "Need Expert Help? Call\nUs"},
      {"icon": Icons.branding_watermark, "label": "Explore Brands"},
    ];

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: features.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 per row
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.4, // adjust height/width
        ),
        itemBuilder: (context, index) {
          final item = features[index];
          return GestureDetector(
            onTap: () {
              // TODO: handle click
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item["icon"] as IconData,
                      size: 25, color: Colors.blueAccent),
                  const SizedBox(height: 10),
                  Text(
                    item["label"] as String,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.Bold(
                      fontSize: 12,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}