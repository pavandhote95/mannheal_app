import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class RepairEquipmentViewController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController contactController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController equipmentController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController issueController = TextEditingController();

  void bookRepair() {
    Get.snackbar('Booked', 'Your repair has been booked!', snackPosition: SnackPosition.BOTTOM);
  }

  void emergencyRepair() {
    Get.snackbar('Emergency', 'Emergency repair request sent!', snackPosition: SnackPosition.BOTTOM);
  }

  void uploadMedia() {
    Get.snackbar('Upload', 'Upload functionality triggered!', snackPosition: SnackPosition.BOTTOM);
  }

  void requestTechnician() {
    Get.snackbar('Requested', 'Technician has been requested!', snackPosition: SnackPosition.BOTTOM);
  }

  @override
  void onClose() {
    nameController.dispose();
    contactController.dispose();
    addressController.dispose();
    equipmentController.dispose();
    dateController.dispose();
    issueController.dispose();
    super.onClose();
  }
}
