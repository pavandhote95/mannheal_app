// ayurvedic_product_controller.dart
import 'package:get/get.dart';

class AyurvedicProductController extends GetxController {

  var selectedCategory = 'Brahmi'.obs;
  List<Map<String, dynamic>> get filteredProducts {
    return allProducts.where((product) {
      final tags = product['tags'];
      if (tags is List<String>) {
        return tags.contains(selectedCategory.value);
      }
      return false;
    }).toList();
  }

  void changeCategory(String category) {
    selectedCategory.value = category;
  }

  final List<String> categories = [
    'Brahmi', 'Garlic', 'Arjuna', 'Herbal Juice',
    'Ashwagandha', 'Triphala', 'Tulsi', 'Giloy',
    'Amla', 'Neem', 'Shilajit', 'Moringa', 'Turmeric',
    'Gokshura', 'Safed Musli',
  ];

  final allProducts = [
    // Existing ones...

    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Dhootapapeshwar Premium Brahmi Vati Suvarnayukta, 30 T...',
      'price': 1632.9,
      'oldPrice': 1921,
      'discount': '15% off',
      'delivery': 'By Tue, 20 May',
      'tags': ['Brahmi'],
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Dhootapapeshwar Brahmi Vati Buddhivardhak, 60 Tablets',
      'price': 205.7,
      'oldPrice': 242,
      'discount': '15% off',
      'delivery': 'By Tue, 20 May',
      'tags': ['Brahmi'],
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Himalaya Brahmi for Mind Wellness, 60 Tablets',
      'tags': ['Brahmi', 'Supports Cognitive Function'],
      'price': 240,
      'delivery': '3 hr',
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Neem Capsules for Skin Health, 60 Capsules',
      'tags': ['Neem'],
      'price': 160,
      'delivery': '2 hr',
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Ashwagandha Tablets - Boost Energy Naturally',
      'tags': ['Ashwagandha'],
      'price': 399,
      'delivery': '4 hr',
    },

    // NEW PRODUCTS BELOW
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Organic Garlic Tablets - Heart & Cholesterol Support',
      'tags': ['Garlic'],
      'price': 289,
      'delivery': '3 hr',
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Arjuna Capsules for Heart Health, 60 Capsules',
      'tags': ['Arjuna'],
      'price': 310,
      'delivery': 'Same Day',
      'discount': '10% off',
      'oldPrice': 345,
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Herbal Juice Combo - Aloe Vera + Amla + Neem',
      'tags': ['Herbal Juice'],
      'price': 599,
      'delivery': '2 hr',
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Triphala Churna for Digestion, 500g',
      'tags': ['Triphala'],
      'price': 185,
      'delivery': 'By Wed, 21 May',
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Tulsi Drops Concentrate - Immunity Booster',
      'tags': ['Tulsi'],
      'price': 150,
      'delivery': '4 hr',
      'discount': '5% off',
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Giloy Tablets - Fever & Immunity Support',
      'tags': ['Giloy'],
      'price': 270,
      'delivery': 'By Thu, 22 May',
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Amla Capsules - Rich in Vitamin C, 60 Capsules',
      'tags': ['Amla'],
      'price': 320,
      'delivery': '2 hr',
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Shilajit Resin - Natural Energy & Vitality Booster',
      'tags': ['Shilajit'],
      'price': 899,
      'delivery': 'By Tue, 20 May',
      'discount': '20% off',
      'oldPrice': 1125,
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Moringa Capsules - Superfood for Overall Wellness',
      'tags': ['Moringa'],
      'price': 349,
      'delivery': 'Same Day',
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Turmeric Curcumin Tablets - Anti-inflammatory Support',
      'tags': ['Turmeric'],
      'price': 280,
      'delivery': '3 hr',
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Gokshura Capsules - Strength & Stamina Booster',
      'tags': ['Gokshura'],
      'price': 415,
      'delivery': 'By Wed, 21 May',
    },
    {
      'image': 'assets/Images/darbarimage.png',
      'title': 'Safed Musli Powder - Natural Testosterone Enhancer',
      'tags': ['Safed Musli'],
      'price': 599,
      'delivery': '4 hr',
    },
  ];





}
