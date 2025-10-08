import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mannheal/constants/Colors.dart';


import '../../address/controllers/address_controller.dart';
import '../controllers/cart_controller.dart';
import '../../../constants/AppTextStyle.dart';
// Color file

class CartView extends GetView<CartController> {
  CartView({super.key});
  @override
  final CartController controller = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.pharmacytheme,
        leading: const BackButton(),
        title: Text('YOUR CART', style: AppTextStyle.Bold(fontSize: 18,color:AppColors.white)),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child: Text('ADD ITEMS', style: AppTextStyle.Bold(fontSize: 14, color: Colors.orange)),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Location Section
              Row(
                children: [
                  const Icon(Icons.send_rounded, color: Colors.deepOrange),
                  const SizedBox(width: 8),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: AppTextStyle.label(fontSize: 14, color: Colors.black),
                        children: [
                          TextSpan(
                            text: 'Deliver to Yash Saraswat\n',
                            style: AppTextStyle.Bold(fontSize: 14),
                          ),
                          TextSpan(
                            text: 'Jaipur 302020',
                            style: AppTextStyle.hint(fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Amount Row
              Row(
                children: [
                  Row(
                    children: [
                      Text('Amount to pay', style: AppTextStyle.Bold(fontSize: 16)),
                      const Icon(Icons.keyboard_arrow_up_rounded, size: 22),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    '₹1319.50',
                    style:
                    AppTextStyle.extraBold(fontSize: 20, color: Colors.green),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Add Address Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                   Get.to(showDeliveryBottomSheet(context));

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.pharmacytheme, // Dark Green
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'ADD ADDRESS',
                    style: AppTextStyle.button(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),



      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Coupon Section
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.local_offer_outlined, color: Colors.green),
                    const SizedBox(width: 10),
                    Text('Apply Coupon', style: AppTextStyle.Medium(fontSize: 16)),
                    const Spacer(),
                    const Icon(Icons.arrow_forward_ios, size: 16),
                  ],
                ),
              ),
              const SizedBox(height: 15),

              // Cashback banner
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.percent, color: Colors.blue),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Extra 10% Cashback* (Avail on Payment Page)',
                        style: AppTextStyle.regular(fontSize: 14, color: Colors.black),
                      ),
                    ),
                    Image.asset(
                      'assets/icon/khurak.png', // Add appropriate image in assets
                      width: 50,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),

              // Circle offer card
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.brown.shade700, Colors.brown.shade400],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Save 15% on Medicines & Free Lab test worth ₹500 (with 12M plan)', style: AppTextStyle.semiBold(fontSize: 14)),
                    Text('Special Offer: Flat ₹50 Cashback on Joining', style: AppTextStyle.hint(fontSize: 12)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text('6 MONTHS', style: AppTextStyle.Bold(fontSize: 14, color: Colors.orange)),
                        const Spacer(),
                        Text('₹399 ', style: TextStyle(decoration: TextDecoration.lineThrough, color: Colors.white70)),
                        const SizedBox(width: 5),
                        Text('₹149', style: AppTextStyle.Bold(fontSize: 16, color: Colors.white)),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('Add'),
                        )
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Product Details


      ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 5,
      itemBuilder: (context, index) {

        return
          // --- Cart Item ---
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.delivery_dining_outlined, size: 20),
                    const SizedBox(width: 5),
                    Text('In 3 hr', style: AppTextStyle.Bold(fontSize: 14)),
                    const Spacer(),
                    Text('Shipment 1/2', style: AppTextStyle.hint(fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset('assets/icon/khurak.png', height: 60),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Lacto Calamine SPF 50 PA+++ UVA/UVB', style: AppTextStyle.Bold(fontSize: 14)),
                          Text('Sunscreen Lotion, 50 gm', style: AppTextStyle.hint(fontSize: 12)),
                          const SizedBox(height: 4),
                          Text('Tube of 1', style: AppTextStyle.Bold(fontSize: 13, color: Colors.green)),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.deepPurple.shade50,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'ADD 1 MORE TO GET 57% OFF',
                              style: TextStyle(fontSize: 12, color: Colors.deepPurple),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Text('MRP ₹349', style: TextStyle(decoration: TextDecoration.lineThrough, fontSize: 12)),
                              const SizedBox(width: 8),
                              Text('54% off', style: AppTextStyle.Bold(fontSize: 12, color: Colors.green)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text('₹160.5', style: AppTextStyle.extraBold(fontSize: 16)),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey.shade300),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text('Qty 4', style: AppTextStyle.Medium(fontSize: 14)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.delete, color: Colors.red),
                    ),
                  ],
                ),
              ],
            ),
          );
      },
    ),
    ],
          ),
        ),
      ),
    );
  }


   showDeliveryBottomSheet(BuildContext context) {
    final locationController = Get.put(AddressController());

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Deliver to',
                  style: AppTextStyle.Bold(fontSize: 18),
                ),
                const SizedBox(height: 20),

                /// Use Current Location Button
                SizedBox(
                  width: double.infinity,
                  child: Obx(() {
                    return ElevatedButton.icon(
                      icon: locationController.isLoading.value
                          ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                          : const Icon(Icons.my_location),
                      label: Text(locationController.isLoading.value
                          ? 'Fetching location...'
                          : 'Use Current Location',style:  AppTextStyle.regular(),),
                      onPressed: locationController.isLoading.value
                          ? null
                          : () {
                        locationController.fetchCurrentLocation();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.pharmacytheme,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 10),

                /// Show Fetched Address
                Obx(() {
                  return locationController.currentAddress.isNotEmpty
                      ? Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.location_on, color: AppColors.pharmacytheme),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            locationController.currentAddress.value
                              ,style:  AppTextStyle.regular(),
                          ),
                        ),
                      ],
                    ),
                  )
                      : const SizedBox();
                }),

                const SizedBox(height: 16),

                /// OR Divider
                Row(
                  children:  [
                    Expanded(child: Divider(thickness: 1)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text('OR',style:  AppTextStyle.Bold()),
                    ),
                    Expanded(child: Divider(thickness: 1)),
                  ],
                ),

                const SizedBox(height: 12),

                /// Choose Different Location
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.location_on_outlined),
                    label:  Text('Choose a different location',style:  AppTextStyle.Bold()),
                    onPressed: () {
                      // Get.to(() => AddressView());
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.pharmacytheme,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: AppColors.pharmacytheme),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }





}
