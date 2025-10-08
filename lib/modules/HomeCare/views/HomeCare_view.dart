
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mannheal/modules/HomeCare/views/HomeCarePrices.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/CustomSwiper.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../uploadPrescoptionlabtests/views/upload_prescoptionlabtests_view.dart';
import '../controllers/HomeCare_controller.dart';

class HomeCareView extends GetView<HomeCareController> {
  final labtestsController = Get.put(HomeCareController());

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarIconBrightness: Brightness.light),
    );
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: HomeCustomAppBarlabtest(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                // gradient: LinearGradient(
                //   colors: [AppColors.labtheme, AppColors.white],
                //   begin: Alignment.topCenter,
                //   end: Alignment.bottomCenter,
                // ),
                color: Colors.white
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomSwiper(images: controller.swiperImages),
                    const SizedBox(height: 10),
                    Text(
                      "🏠 Home Care Services",
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),

                    GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: controller.cardList.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1, // full width (1 per row)
                        childAspectRatio: 3.5, // adjust height/width ratio
                        mainAxisSpacing: 10,
                      ),
                      itemBuilder: (context, index) {
                        final card = controller.cardList[index];
                        return GestureDetector(
                          onTap: () {
                            Get.to(() => UploadPrescoptionlabtestsView());
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(10),
                              // boxShadow: [
                              //   BoxShadow(
                              //     color: Colors.grey.withOpacity(0.2),
                              //     blurRadius: 4,
                              //     offset: const Offset(2, 2),
                              //   ),
                             // ],
                            ),
                            child: Card(
                              color: Colors.white,
                              child: Column(
                                children: [
                                  // Image
                                  Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Image.asset(
                                      card['image'],
                                      height: 40,
                                      width: 40,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                              
                                  // Title
                                  Expanded(
                                    child: Text(
                                      card['title'],
                                      style: AppTextStyle.extraBold(
                                        color: AppColors.pharmacytheme,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                              
                                  // Badge (optional)
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "⭐ Recommended For You",
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),
                    SizedBox(
                      height: 200, // card height
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only( right: 10),
                        itemCount: controller.cardList.length,
                        itemBuilder: (context, index) {
                          final card = controller.cardList[index];
                          return GestureDetector(
                            onTap: () {
                              Get.to(() => UploadPrescoptionlabtestsView());
                            },
                            child: Container(
                              width: 250, // 👈 set width for card
                              margin: const EdgeInsets.only(right: 10,bottom: 10),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(10),
                                // boxShadow: [
                                //   BoxShadow(
                                //     color: Colors.grey.withOpacity(0.2),
                                //     blurRadius: 4,
                                //     offset: const Offset(2, 2),
                                //   ),
                               // ],
                              ),
                              child: Card(
                                color: Colors.white,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Image
                                      Center(
                                        child: Image.asset(
                                          card['image'],
                                          height: 60,
                                          width: 50,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                      const Spacer(),
                                      // Title
                                      Text(
                                        card['title'],
                                        style: AppTextStyle.extraBold(
                                          color: AppColors.pharmacytheme,
                                          fontSize: 13,
                                        ),
                                      ),
                                      const Spacer(),

                                      // Example badge or price if you want
                                      Text(
                                        "Starting at ₹499/day",
                                        style: AppTextStyle.Bold(
                                          color: Colors.green,
                                          fontSize: 13,
                                        ),
                                      ),
                                      const SizedBox(height:4),

                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          // Rent Button
                                          Expanded(
                                            child: GestureDetector(
                                              onTap: () {

                                                // TODO: Rent action
                                              },
                                              child: Container(
                                                height: 30,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  border: Border.all(color: AppColors.Equipmenttheme, width: 1),
                                                  borderRadius: BorderRadius.circular(6),
                                                  color: Colors.white,
                                                ),
                                                child: Text(
                                                  "Book Now",
                                                  style: AppTextStyle.Bold(
                                                    fontSize: 11,
                                                    color: AppColors.Equipmenttheme,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width:5),

                                          // Buy Button
                                          Expanded(
                                            child: GestureDetector(
                                              onTap: () {
                                              },
                                              child: Container(
                                                height: 30,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(6),
                                                  color: AppColors.Equipmenttheme,
                                                ),
                                                child: Text(
                                                  "Callback",
                                                  style: AppTextStyle.Bold(
                                                    fontSize: 11,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )

                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only( top: 5, bottom: 5),
                      child: Text(
                        "🏆 Why Choose Us",
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Column(
                      children: const [
                        InfoTile("Verified & Trained Professionals"),
                        InfoTile("ICU Setup Within 6 hours"),
                        InfoTile("Service Available Pan India"),
                        InfoTile("24/7 Support & Emergency line"),
                      ],
                    ),

                    const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF7B4DFF), Color(0xFF9B6DFF)], // Purple gradient
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Icon
                      const Icon(
                        Icons.receipt_long_outlined,
                        size: 40,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 12),

                      // Title
                      const Text(
                        "Looking for Monthly Home Care?",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Subtitle
                      const Text(
                        "Save more with our subscription plans",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Button
                      GestureDetector(
                        onTap: (){
                          Get.to(() => HomeCarePrices());
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Text(
                            "→ View Plans & Save More",
                            style: TextStyle(
                              color: Color(0xFF7B4DFF),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric( vertical: 15),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF4E5), // Light yellow background
                    border: Border.all(color: const Color(0xFFFFC107), width: 1.5), // Yellow border
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.phone_in_talk,
                        color: Color(0xFF795548), // Brownish icon (same tone as text)
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        "Need Help Choosing a Care Plan?",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF795548), // Brownish text
                        ),
                      ),
                    ],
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



  Widget buildCarePlanCard({
    required IconData icon,
    Color iconBgColor = const Color(0xFF5A3FFD),
    required String title,
    required String duration,
    required List<String> features,
    required String price,
    required VoidCallback onBookNow,
    required VoidCallback onCustomize,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Icon + Title + Duration
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    duration,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 14),

          // 🔹 Features List
          ...features.map((f) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check, color: Colors.green, size: 18),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    f,
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ),
              ],
            ),
          )),

          const SizedBox(height: 16),

          // 🔹 Price Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.deepPurple.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              price,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // 🔹 Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: onBookNow,
                  child: const Text(
                    "Book Now",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: const BorderSide(color: Colors.deepPurple, width: 1.2),
                  ),
                  onPressed: onCustomize,
                  child: const Text(
                    "Customize",
                    style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 14,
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
  Widget customInfoBox({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8,horizontal: 15),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.purple[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 32,
              color: Colors.purple,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildTab(String title, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF5B8CFF) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class SectionCard extends StatelessWidget {
  final Widget child;

  const SectionCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300, // light divider color
          width: 1,
        ),
      ),
      child: child,
    );
  }

}

class InfoTile extends StatelessWidget {
  final String text;

  const InfoTile(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      // ✅ flat look
      color: const Color(0xFF096256).withOpacity(0.1),
      // ✅ light inner background
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(
          color: Color(0xFF6FD6BE), // ✅ green boundary
          width: 1,
        ),
      ),
      child: ListTile(
        dense: true,
        leading: const Icon(Icons.check_circle, color: Color(0xFF096256)),
        title: Text(
          text,
          style: const TextStyle(
            color: Color(0xFF096256), // ✅ green text
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

