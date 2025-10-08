import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mannheal/constants/Colors.dart';
import 'package:mannheal/modules/HomeCare/controllers/HomeCare_controller.dart';
import '../../../constants/HomeCustomAppBar.dart';

class HomeCarePrices extends GetView<HomeCareController> {
  final homeCareController = Get.put(HomeCareController());

  @override
  Widget build(BuildContext context) {
    // Status bar white with dark icons
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarIconBrightness: Brightness.light),
    );

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.homePriceBackgroundColor,
      appBar: HomeCustomAppBarlabtest(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.04,
            vertical: screenHeight * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 🔹 Header Gradient Box
              Container(
                padding: EdgeInsets.all(screenWidth * 0.05),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF8A3FFC), Color(0xFF4D6CFA)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(screenWidth * 0.06),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.calendar_month,
                      color: Colors.white,
                      size: screenWidth * 0.12,
                    ),
                    SizedBox(height: screenHeight * 0.015),
                    Text(
                      "Monthly Home Care Plans",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: screenWidth * 0.06,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    Text(
                      "Comprehensive care solutions designed for long-term comfort and peace of mind",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: screenWidth * 0.035,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            screenWidth * 0.1,
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.07,
                          vertical: screenHeight * 0.015,
                        ),
                      ),
                      onPressed: () {},
                      child: Text(
                        "View Plans & Save More →",
                        style: TextStyle(
                          color: Color(0xFF4D6CFA),
                          fontWeight: FontWeight.bold,
                          fontSize: screenWidth * 0.04,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: screenHeight * 0.03),

              // 🔹 Tabs
              Obx(
                () => Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.015,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(screenWidth * 0.1),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildTab("All Plans", 0, screenWidth),
                          _buildTab("Basic Care", 1, screenWidth),
                          _buildTab("Medical Care", 2, screenWidth),
                        ],
                      ),
                      SizedBox(height: screenHeight * 0.015),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildTab("Specialized", 3, screenWidth),
                          _buildTab("Recovery", 4, screenWidth),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.025),

              // 🔹 Care Plan Cards
              Obx(
                () => Column(
                  children: homeCareController.filteredPlans.map((plan) {
                    return buildCarePlanCard(
                      context: context,
                      icon: plan.icon,
                      iconBgColor: plan.iconBgColor,
                      title: plan.title,
                      duration: plan.duration,
                      features: plan.features,
                      price: plan.price,
                      onBookNow: () => print("${plan.title} Booked"),
                      onCustomize: () => print("${plan.title} Customized"),
                    );
                  }).toList(),
                ),
              ),

              SizedBox(height: screenHeight * 0.03),

              // 🔹 Info Boxes Section
            Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            "Why Choose Monthly Plans?",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        infoBox(
                          icon: Icons.attach_money,
                          title: "Save up to 30%",
                          description:
                              "Significant cost savings compared to daily bookings",
                          context: context,
                        ),
                        infoBox(
                          icon: Icons.check_circle,
                          title: "Certified Caregivers",
                          description:
                              "Background-checked, trained healthcare professionals",
                          context: context,
                        ),
                        infoBox(
                          icon: Icons.calendar_today,
                          title: "Flexible Start Dates",
                          description:
                              "Start your care plan whenever you need it",
                          context: context,
                        ),
                        infoBox(
                          icon: Icons.local_hospital,
                          title: "Emergency Support",
                          description:
                              "24/7 emergency on-call support available",
                          context: context,
                        ),
                        infoBox(
                          icon: Icons.sync_alt,
                          title: "Easy Management",
                          description:
                              "Simple renewal, modification, or cancellation",
                          context: context,
                        ),
                      ],
                    ),
                  ),
                ),


              SizedBox(height: screenHeight * 0.03),

              // 🔹 FAQ Section
              faqBox(context),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Tabs (Responsive)
  Widget _buildTab(String title, int index, double screenWidth) {
    final isSelected = controller.selectedIndex.value == index;
    return GestureDetector(
      onTap: () => controller.changeTab(index),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.03,
          vertical: screenWidth * 0.015,
        ),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF5B8CFF) : Colors.transparent,
          borderRadius: BorderRadius.circular(screenWidth * 0.05),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: screenWidth * 0.038,
          ),
        ),
      ),
    );
  }

  // 🔹 Care Plan Card (Responsive)
  Widget buildCarePlanCard({
    required BuildContext context,
    required IconData icon,
    Color iconBgColor = const Color(0xFF5A3FFD),
    required String title,
    required String duration,
    required List<String> features,
    required String price,
    required VoidCallback onBookNow,
    required VoidCallback onCustomize,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      margin: EdgeInsets.symmetric(vertical: screenHeight * 0.015),
      padding: EdgeInsets.all(screenWidth * 0.04),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(screenWidth * 0.05),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(screenWidth * 0.035),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(screenWidth * 0.03),
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: screenWidth * 0.07,
                ),
              ),
              SizedBox(width: screenWidth * 0.03),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: screenWidth * 0.045,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    duration,
                    style: TextStyle(
                      fontSize: screenWidth * 0.033,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: screenHeight * 0.015),

          ...features.map(
            (f) => Padding(
              padding: EdgeInsets.symmetric(vertical: screenHeight * 0.003),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check,
                    color: Colors.green,
                    size: screenWidth * 0.04,
                  ),
                  SizedBox(width: screenWidth * 0.015),
                  Expanded(
                    child: Text(
                      f,
                      style: TextStyle(
                        fontSize: screenWidth * 0.035,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: screenHeight * 0.015),

          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: screenHeight * 0.015,
              horizontal: screenWidth * 0.03,
            ),
            decoration: BoxDecoration(
              color: Colors.deepPurple.withOpacity(0.08),
              borderRadius: BorderRadius.circular(screenWidth * 0.03),
            ),
            child: Text(
              price,
              style: TextStyle(
                fontSize: screenWidth * 0.05,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ),

          SizedBox(height: screenHeight * 0.015),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(screenWidth * 0.025),
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: screenHeight * 0.015,
                    ),
                  ),
                  onPressed: onBookNow,
                  child: Text(
                    "Book Now",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: screenWidth * 0.035,
                    ),
                  ),
                ),
              ),
              SizedBox(width: screenWidth * 0.03),
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(screenWidth * 0.025),
                    ),
                    side: BorderSide(color: Colors.deepPurple, width: 1.2),
                    padding: EdgeInsets.symmetric(
                      vertical: screenHeight * 0.015,
                    ),
                  ),
                  onPressed: onCustomize,
                  child: Text(
                    "Customize",
                    style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: screenWidth * 0.035,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 🔹 FAQ Section (Responsive)
  Widget faqBox(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final List<Map<String, String>> faqs = [
      {
        "question": "What if I need to cancel in between?",
        "answer":
            "You can cancel your subscription at any time. No extra charges will apply.",
      },
      {
        "question": "Can I upgrade my plan later?",
        "answer":
            "Yes, you can easily upgrade your plan from the account settings.",
      },
      {
        "question": "What if my caregiver is unavailable?",
        "answer":
            "We ensure backup caregivers are available to cover your needs.",
      },
      {
        "question": "Are medications included in the plan?",
        "answer":
            "Medications are provided based on the plan you choose and your healthcare requirements.",
      },
      {
        "question": "Can I customize the care hours?",
        "answer":
            "Yes, you can select preferred care hours when you set up the service.",
      },
    ];

    return Container(
      margin: EdgeInsets.symmetric(vertical: screenHeight * 0.03),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(screenWidth * 0.04),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Got Questions?",
              style: TextStyle(
                fontSize: screenWidth * 0.05,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: screenHeight * 0.02),
            ...faqs.map(
              (faq) => ExpansionTile(
                tilePadding: EdgeInsets.symmetric(horizontal: 0),
                title: Text(
                  faq["question"]!,
                  style: TextStyle(
                    fontSize: screenWidth * 0.04,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                      vertical: screenHeight * 0.01,
                    ),
                    child: Text(
                      faq["answer"]!,
                      style: TextStyle(
                        fontSize: screenWidth * 0.035,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Info Box (Full screen responsive)
  Widget infoBox({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String description,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Center(
      child: Container(
        width: screenWidth * 0.7,
        margin: EdgeInsets.only(bottom: screenHeight * 0.035),
        padding: EdgeInsets.all(screenWidth * 0.04),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(screenWidth * 0.03),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(screenWidth * 0.03),
              decoration: BoxDecoration(
                color: Colors.purple[100],
                borderRadius: BorderRadius.circular(screenWidth * 0.03),
              ),
              child: Icon(icon, size: screenWidth * 0.08, color: Colors.purple),
            ),
            SizedBox(height: screenHeight * 0.015),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: screenWidth * 0.045,
              ),
            ),
            SizedBox(height: screenHeight * 0.01),
            Text(
              description,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: screenWidth * 0.035,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
