import 'package:get/get.dart';

import '../../../constants/ImageURL.dart';


class TopCategoriesHomeController extends GetxController {
  // Observable list of categories
  final RxList<Map<String, dynamic>> topCategories = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Load sample data (replace with API call if needed)
    loadSampleCategories();
  }

  void loadSampleCategories() {
    topCategories.assignAll([
      {
        'id': 'CAT001',
        'label': 'Pain Relief',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT002',
        'label': 'Antibiotics',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT003',
        'label': 'Anti-Inflammatory',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT004',
        'label': 'Vitamins',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT005',
        'label': 'Cold & Flu',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT006',
        'label': 'Digestive Health',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT001',
        'label': 'Pain Relief',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT002',
        'label': 'Antibiotics',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT003',
        'label': 'Anti-Inflammatory',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT004',
        'label': 'Vitamins',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT005',
        'label': 'Cold & Flu',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT006',
        'label': 'Digestive Health',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT001',
        'label': 'Pain Relief',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT002',
        'label': 'Antibiotics',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT003',
        'label': 'Anti-Inflammatory',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT004',
        'label': 'Vitamins',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT005',
        'label': 'Cold & Flu',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT006',
        'label': 'Digestive Health',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT001',
        'label': 'Pain Relief',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT002',
        'label': 'Antibiotics',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT003',
        'label': 'Anti-Inflammatory',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT004',
        'label': 'Vitamins',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT005',
        'label': 'Cold & Flu',
        'image':  ImageURL.homeimg1,
      },
      {
        'id': 'CAT006',
        'label': 'Digestive Health',
        'image':  ImageURL.homeimg1,
      },
    ]);
  }
}