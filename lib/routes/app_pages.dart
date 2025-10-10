import 'package:get/get.dart';

import '../app/modules/refreal/bindings/refreal_binding.dart';
import '../app/modules/refreal/views/refreal_view.dart';
import '../modules/Alternativeproductspage/bindings/alternativeproductspage_binding.dart';
import '../modules/Alternativeproductspage/views/alternativeproductspage_view.dart';
import '../modules/EquipmentRenttempage/bindings/equipmentRentitempage_binding.dart';
import '../modules/EquipmentRenttempage/views/equipmentRentitempage_view.dart';
import '../modules/HomeCare/bindings/HomeCare_binding.dart';
import '../modules/HomeCare/views/HomeCare_view.dart';
import '../modules/MedicineOrders/bindings/medicine_orders_binding.dart';
import '../modules/MedicineOrders/views/medicine_orders_view.dart';
import '../modules/TopCategoriesHome/bindings/top_categories_home_binding.dart';
import '../modules/TopCategoriesHome/views/top_categories_home_view.dart';
import '../modules/appbar/bindings/appbar_binding.dart';
import '../modules/appbar/views/appbar_view.dart';
import '../modules/bottombar/bindings/bottombar_binding.dart';
import '../modules/bottombar/views/bottombar_view.dart';
import '../modules/equipement/bindings/equipement_binding.dart';
import '../modules/equipement/views/equipement_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/khurak/bindings/khurak_binding.dart';
import '../modules/khurak/views/khurak_view.dart';
import '../modules/labtestsdetails/bindings/labtestsdetails_binding.dart';
import '../modules/labtestsdetails/views/labtestsdetails_view.dart';
import '../modules/labtestslistpage/bindings/labtestslistpage_binding.dart';
import '../modules/labtestslistpage/views/labtestslistpage_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/pharmacy/bindings/pharmacy_binding.dart';
import '../modules/pharmacy/views/pharmacy_view.dart';
import '../modules/profilequipmentorder/bindings/profilequipmentorder_binding.dart';
import '../modules/profilequipmentorder/views/profilequipmentorder_view.dart';
import '../modules/profillabtests/bindings/profillabtests_binding.dart';
import '../modules/profillabtests/views/profillabtests_view.dart';
import '../modules/repairEquipmentView/bindings/repair_equipment_view_binding.dart';
import '../modules/repairEquipmentView/views/repair_equipment_view_view.dart';
import '../modules/signup/bindings/signup_binding.dart';
import '../modules/signup/views/signup_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/uploadPrescoptionlabtests/bindings/upload_prescoptionlabtests_binding.dart';
import '../modules/uploadPrescoptionlabtests/views/upload_prescoptionlabtests_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SIGNUP,
      page: () => const SignupView(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => SplashView(),
      binding: SplashBinding(), // This must be included
    ),
    GetPage(
      name: _Paths.BOTTOMBAR,
      page: () => BottombarView(),
      binding: BottombarBinding(),
    ),
    GetPage(
      name: _Paths.PHARMACY,
      page: () => PharmacyView(),
      binding: PharmacyBinding(),
    ),
    GetPage(
      name: _Paths.APPBAR,
      page: () => HomeCustomAppBar(),
      binding: AppbarBinding(),
    ),
    GetPage(
      name: _Paths.KHURAK,
      page: () => KhurakView(),
      binding: KhurakBinding(),
    ),
    GetPage(
      name: _Paths.LABTESTS,
      page: () => HomeCareView(),
      binding: HomeCareBinding(),
    ),
    GetPage(
      name: _Paths.EQUIPEMENT,
      page: () => EquipementView(),
      binding: EquipementBinding(),
    ),
    GetPage(
      name: _Paths.MEDICINE_ORDERS,
      page: () => MedicineOrdersPage(),
      binding: MedicineOrdersBinding(),
    ),
    GetPage(
      name: _Paths.TOP_CATEGORIES_HOME,
      page: () => const TopCategoriesHomeView(),
      binding: TopCategoriesHomeBinding(),
    ),
    GetPage(
      name: _Paths.PROFILLABTESTS,
      page: () => LabTestsPage(),
      binding: ProfillabtestsBinding(),
    ),
    // GetPage(
    //   name: _Paths.PROFIL_LAB_TEST_DETAILS,
    //   page: () => ProfilLabTestDetailsView(),
    //   binding: ProfilLabTestDetailsBinding(),
    // ),
    GetPage(
      name: _Paths.PROFILEQUIPMENTORDER,
      page: () => MedicalEquipmentOrdersPage(),
      binding: ProfilequipmentorderBinding(),
    ),
    // GetPage(
    //   name: _Paths.PROFILEQUIPMENTORDERDETALIS,
    //   page: () =>  ProfilequipmentorderdetalisView(),
    //   binding: ProfilequipmentorderdetalisBinding(),
    // ),
    GetPage(
      name: _Paths.UPLOAD_PRESCOPTIONLABTESTS,
      page: () => UploadPrescoptionlabtestsView(),
      binding: UploadPrescoptionlabtestsBinding(),
    ),
    GetPage(
      name: _Paths.LABTESTSLISTPAGE,
      page: () => LabtestslistpageView(),
      binding: LabtestslistpageBinding(),
    ),
    GetPage(
      name: _Paths.LABTESTSDETAILS,
      page: () => LabtestsdetailsView(),
      binding: LabtestsdetailsBinding(),
    ),
    GetPage(
      name: _Paths.ALTERNATIVEPRODUCTSPAGE,
      page: () => AlternativeproductspageView(),
      binding: AlternativeproductspageBinding(),
    ),
    GetPage(
      name: _Paths.EQUIPMENTBUYITEMPAGE,
      page: () => EquipmentRentItemPageView(),
      binding: EquipmentbuyitempageBinding(),
    ),
    GetPage(
      name: _Paths.REPAIR_EQUIPMENT_VIEW,
      page: () => RepairEquipmentView(),
      binding: RepairEquipmentViewBinding(),
    ),
    GetPage(
      name: _Paths.REFREAL,
      page: () => const RefrealView(),
      binding: RefrealBinding(),
    ),
  ];
}
