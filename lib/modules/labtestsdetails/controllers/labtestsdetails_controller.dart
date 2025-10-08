import 'package:get/get.dart';

class LabtestsdetailsController extends GetxController {

  final RxMap<String, dynamic> testDetails = {
    'title': 'Comprehensive Diabetes Checkup',
    'image': 'https://cdn-icons-png.flaticon.com/256/4349/4349215.png',
    'description':
    'This comprehensive test monitors blood sugar levels, HbA1c, lipid profile, and kidney function to provide a complete overview of diabetes management. Ideal for individuals with a family history of diabetes or those experiencing symptoms like frequent urination or fatigue.',
    'testsIncluded': 3,
    'bookedCount': 100,
    'amount': 1500,
    'off': 20,
    'nextSlot': '21 May 2025, 10:00 AM',
    'suitability': 'Blood Test, Male & Female, 7+ years',
    'recommendedBy': 'John Smith',
    'recommendationDescription':
    'This test is highly recommended for early detection and management of diabetes, ensuring timely intervention for better health outcomes.',
    'category': 'Diabetes Care',
  }.obs;

  final RxList<Map<String, dynamic>> healthEssentials = [
    {
      'title': 'Blood Sugar Test',
      'image': 'https://cdn-icons-png.flaticon.com/256/4349/4349215.png',
      'description': 'Measures fasting and postprandial blood sugar levels.',
      'amount': 500,
      'off': 10,
    },
    {
      'title': 'Cholesterol Check',
      'image': 'https://cdn-icons-png.flaticon.com/256/4349/4349215.png',
      'description': 'Evaluates lipid profile for heart health.',
      'amount': 800,
      'off': 15,
    },
    {
      'title': 'Kidney Function Test',
      'image': 'https://cdn-icons-png.flaticon.com/256/4349/4349215.png',
      'description': 'Assesses kidney health through creatinine and urea levels.',
      'amount': 600,
      'off': 12,
    },
    {
      'title': 'Thyroid Profile',
      'image': 'https://cdn-icons-png.flaticon.com/256/4349/4349215.png',
      'description': 'Checks thyroid hormone levels for metabolic health.',
      'amount': 700,
      'off': 10,
    },
  ].obs;

  final RxList<Map<String, String>> faqs = [
    {
      'question': 'What is included in the Comprehensive Diabetes Checkup?',
      'answer':
      'This test includes three key tests: Blood Sugar (Fasting & Postprandial), HbA1c, and Lipid Profile to assess diabetes and related health risks.',
    },
    {
      'question': 'Do I need to fast before this test?',
      'answer':
      'No fasting is required for this test, making it convenient for all patients.',
    },
    {
      'question': 'How long will it take to get the results?',
      'answer':
      'Reports are available within 39 hours after sample collection, ensuring quick insights into your health.',
    },
    {
      'question': 'Is this test suitable for children?',
      'answer':
      'Yes, this test is suitable for individuals aged 7 years and above, including both males and females.',
    },
    {
      'question': 'Can I book this test for home collection?',
      'answer':
      'Yes, home sample collection is available. The next slot is displayed above, and you can book it directly.',
    },
  ].obs;

  @override
  void onInit() {
    super.onInit();
  }

  void addToCart() {
    Get.snackbar('Added', '${testDetails['title']} added to cart');
  }
}