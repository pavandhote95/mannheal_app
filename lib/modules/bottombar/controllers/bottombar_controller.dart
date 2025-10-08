import 'package:get/get.dart';
import 'package:mannheal/modules/HomeCare/views/HomeCarePrices.dart';
import 'package:mannheal/modules/pharmacy/views/pharmacy_view.dart';
import 'package:mannheal/modules/repairEquipmentView/views/repair_equipment_view_view.dart';
import '../../home/views/home_view.dart';

import '../../HomeCare/views/HomeCare_view.dart';
import '../../equipement/views/equipement_view.dart';
import '../../profile/views/profile_view.dart';

class BottombarController extends GetxController {
  var selectedIndex = 0.obs;

  final pages = [
    HomeView(),
    PharmacyView(),
    HomeCareView(),
    EquipementView(),
    ProfileView(),
    RepairEquipmentView(),
  ];

  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}