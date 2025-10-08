import 'package:get/get.dart';

import '../../../constants/ImageURL.dart';

class CategoriesController extends GetxController {
  // Observable list of category cards
  var cardList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDummyData();
  }

  void loadDummyData() {
    cardList.value = [
      {
        'title': 'Respiratory Care Equipment',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Sleep Therapy Devices',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Cardiac & Monitoring Devices',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Infusion & Drug Delivery Systems',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Sterilization & Disinfection Equipment',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Diagnostic Imaging Systems',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Emergency & Critical Care Equipment',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Pulmonary & Airway Management',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Therapeutic & Rehabilitation Equipment',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Physiotherapy & Pain Relief Devices',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Mobility Aids (Wheelchairs, Walkers, Crutches, etc.)',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Hospital Furniture & Fixtures',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Surgical & Operating Room Equipment',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Neonatal & Pediatric Care',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Oncology Diagnostic & Treatment Equipment',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Lab & Pathology Equipment',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Home Health Monitoring Devices',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Dental & Oral Care Equipment',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'ENT & Ophthalmic Devices',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Gynecology & Women’s Health Devices',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Consumables & Disposables',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Medical PPE & Protective Wear',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Radiology & Medical Imaging Equipment',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Pain Management Systems',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Feeding & Nutritional Support Equipment',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Oncology Pharmaceuticals & Supportive Drugs',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Chemotherapy & Infusion Accessories',
        'image': ImageURL.stethoscope,
      },
      {
        'title': 'Specialized Oncology & Transplant Equipment',
        'image': ImageURL.stethoscope,
      },
    ];
  }
}
