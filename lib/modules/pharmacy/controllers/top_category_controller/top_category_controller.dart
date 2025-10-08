import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class TopCategoryController extends GetxController{

  final List<Map<String, String>> categories = [
    {"title": "Toothpaste", "image": "https://p7.hiclipart.com/preview/46/318/437/5bc01667a000d.jpg"},
    {"title": "Dental Gel", "image": "https://m.media-amazon.com/images/I/71xkMu6uJtL._AC_UF1000,1000_QL80_.jpg"},
    {"title": "Teeth Whitening", "image": "https://pxmshare.colgatepalmolive.com/JPEG_1500/2R1Vuj73Mlmnjy9pePCgh.jpg"},
    {"title": "Dental Floss", "image": "https://pxmshare.colgatepalmolive.com/JPEG_1500/2R1Vuj73Mlmnjy9pePCgh.jpg"},
    {"title": "Tongue Cleaner", "image": "https://www.adinath.co.in/wp-content/uploads/2023/04/Toothpaste-Manufacturing-Plant.jpg"},
    {"title": "Interdental Cleaning", "image": "https://www.adinath.co.in/wp-content/uploads/2023/04/Toothpaste-Manufacturing-Plant.jpg"},
    {"title": "Electric Toothbrush", "image": "https://www.adinath.co.in/wp-content/uploads/2023/04/Toothpaste-Manufacturing-Plant.jpg"},
    {"title": "Toothbrush", "image": "https://storybooksmiles.com/wp-content/uploads/2020/11/toothpaste_900x600.jpg.webp"},
    {"title": "Mouthwash", "image": "https://storybooksmiles.com/wp-content/uploads/2020/11/toothpaste_900x600.jpg.webp"},
  ];

  final List<Map<String, String>> concerns = [
    {"title": "Gum Protect", "image": "https://static.vecteezy.com/system/resources/previews/047/240/462/non_2x/cartoon-person-experiencing-tooth-pain-showing-dental-issue-on-transparent-background-png.png"},
    {"title": "Anti Sensitivity", "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSlDGZpHh6hizEa0Dj9jDK61GBtXvvm0S1fw&s"},
    {"title": "Fresh Breath", "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTThdLLYnklVvqusW6cQuK2si7Vp8Rl4oEC6LcAYH10m4Tgi_T3FVu_GAcWxIfTgwCPoxI&usqp=CAU"},
    {"title": "Teeth Whitening", "image": "https://w7.pngwing.com/pngs/258/994/png-transparent-tooth-brushing-dentistry-brush-your-teeth-s-child-hand-reading-thumbnail.png"},
    {"title": "Plaque Removal", "image": "https://static.vecteezy.com/system/resources/previews/047/240/462/non_2x/cartoon-person-experiencing-tooth-pain-showing-dental-issue-on-transparent-background-png.png"},
    {"title": "Cavities", "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbN7oWTf9gaiicvcyCoouibc9-loifBvK36w&s"},
  ];

  final List<Map<String, dynamic>> budgetItems = [
    {
      "title": "Apollo Pharmacy Value Pack",
      "price": "₹147.6",
      "image": "https://www.adinath.co.in/wp-content/uploads/2023/04/Toothpaste-Manufacturing-Plant.jpg",
      "oldPrice": "₹164"
    },
    {
      "title": "Fresh Breath Cool Mint",
      "price": "₹85",
      "image": "https://www.adinath.co.in/wp-content/uploads/2023/04/Toothpaste-Manufacturing-Plant.jpg"
    },
    {
      "title": "Povidone Iodine Gargle",
      "price": "₹99",
      "image": "https://pxmshare.colgatepalmolive.com/JPEG_1500/2R1Vuj73Mlmnjy9pePCgh.jpg",
      "oldPrice": "₹110"
    },
  ];


  var selectedCategoryIndex = 0.obs;

  final mustHaveCategories = [
    {
      "title": "Toothpaste",
      "image": "https://p7.hiclipart.com/preview/46/318/437/5bc01667a000d.jpg",
    },
    {
      "title": "Toothbrush",
      "image": "https://pxmshare.colgatepalmolive.com/JPEG_1500/2R1Vuj73Mlmnjy9pePCgh.jpg",
    },
    {
      "title": "Mouthwash",
      "image": "https://static.vecteezy.com/system/resources/previews/047/240/462/non_2x/cartoon-person-experiencing-tooth-pain-showing-dental-issue-on-transparent-background-png.png",
    },
    {
      "title": "Dental Floss",
      "image": "https://static.vecteezy.com/system/resources/previews/047/240/462/non_2x/cartoon-person-experiencing-tooth-pain-showing-dental-issue-on-transparent-background-png.png",
    },
  ];

  final mustHaveProducts = {
    "Toothpaste": [
      {
        "title": "Dabur Red Toothpaste Family Pack",
        "subtitle": "Pack · 2×175 gm",
        "price": "₹145",
        "original": "₹290",
        "discount": "50% off",
        "image": "https://pxmshare.colgatepalmolive.com/JPEG_1500/2R1Vuj73Mlmnjy9pePCgh.jpg",
      },
      {
        "title": "Colgate MaxFresh Red Gel Spicy",
        "subtitle": "Tube · 150 gm",
        "price": "₹120",
        "original": "₹150",
        "discount": "20% off",
        "image": "https://pxmshare.colgatepalmolive.com/JPEG_1500/2R1Vuj73Mlmnjy9pePCgh.jpg",
      },
      {
        "title": "Vantej Extra Foaming Toothpaste",
        "subtitle": "Tube · 100 gm",
        "price": "₹364.8",
        "original": "₹384",
        "discount": "5% off",
        "image": "https://pxmshare.colgatepalmolive.com/JPEG_1500/2R1Vuj73Mlmnjy9pePCgh.jpg",
      },
    ],
    "Toothbrush": [],
    "Mouthwash": [],
    "Dental Floss": [],
  };

  void selectCategory(int index) {
    selectedCategoryIndex.value = index;
  }




}