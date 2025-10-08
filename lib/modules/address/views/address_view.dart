import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../controllers/address_controller.dart';
import 'add_address_view.dart';

class AddressView extends StatelessWidget {
  final AddressController controller = Get.put(AddressController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: AppColors.blurDark,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          "Your Addresses",
          style: AppTextStyle.Bold(
            color: AppColors.white,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.add_location_alt_rounded,color: AppColors.white,),
            onPressed: () {
              showDialog(

                context: context,
                builder: (context) => AddAddressDialog(),
              );
            },

          ),
        ],
        centerTitle: true,
      ),

      body: Obx(() {
        return controller.addressList.isEmpty
            ? Center(
          child: Text(
            "No addresses added yet",
            style: AppTextStyle.regular(fontSize: 16, color: Colors.grey),
          ),
        )
            : ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: controller.addressList.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final address = controller.addressList[index];
            return GestureDetector(
              onTap: () => controller.selectAddress(index),
              child: Obx(() {
                bool isSelected = controller.selectedAddressIndex.value == index;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.blurDark
                          : Colors.grey.shade300,
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Radio(
                        value: index,
                        groupValue: controller.selectedAddressIndex.value,
                        onChanged: (_) => controller.selectAddress(index),
                        activeColor: AppColors.blurDark,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              address['name'] ?? '',
                              style: AppTextStyle.Bold(fontSize: 16),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              address['address'] ?? '',
                              style: AppTextStyle.regular(
                                  fontSize: 14, color: Colors.grey[700]!),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Phone: ${address['phone']}",
                              style: AppTextStyle.regular(
                                  fontSize: 13, color: Colors.grey[600]!),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            );
          },
        );
      }),

    );
  }
}
