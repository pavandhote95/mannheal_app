// Padding(
// padding: const EdgeInsets.symmetric(horizontal: 12),
// child: Text("Top Categories", style: AppTextStyle.Bold(fontSize: 15)),
// ),
// const SizedBox(height: 10),
// SizedBox(
// height: 210,
// child: GridView.builder(
// physics: NeverScrollableScrollPhysics(),
// padding: const EdgeInsets.symmetric(horizontal: 10),
// itemCount: controller.categoryList.length,
// gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// crossAxisCount: 4, // number of columns
// crossAxisSpacing: 5,
// mainAxisSpacing: 5,
// childAspectRatio: 1, // circle + text height ratio
// ),
// itemBuilder: (context, index) {
// final item = controller.categoryList[index];
// return Column(
// children: [
// Container(
// height: 60,l
// width: 60,
// decoration: BoxDecoration(
// shape: BoxShape.circle,
// color:AppColors.blurDark.withOpacity(0.5),
// ),
// padding: const EdgeInsets.all(2),
// child: ClipOval(
// child: Image.asset(
// item['image']!,
// fit: BoxFit.cover,
// ),
// ),
// ),
//
// const SizedBox(height: 2),
// Text(
// item['title'] ?? '',
// style: AppTextStyle.Medium(fontSize: 10),
// maxLines: 1,
// overflow: TextOverflow.ellipsis,
// ),
// ],
// );
// },
// ),
// ),
//
// Padding(
// padding: const EdgeInsets.symmetric(horizontal: 12),
// child: Row(
// children: [
// Text("Best Selling", style: AppTextStyle.Bold(fontSize: 15)),
// Spacer(),
// Text("View all", style: AppTextStyle.Bold(fontSize: 15, color: AppColors.blurDark)),
// ],
// ),
// ),
// const SizedBox(height: 10),
// SizedBox(
// height: 150,
// child: ListView.builder(
// scrollDirection: Axis.horizontal,
// padding: const EdgeInsets.symmetric(horizontal: 12),
// itemCount: 6,
// itemBuilder: (_, index) {
// return Container(
// width: 130,
// margin: const EdgeInsets.only(right: 12,bottom: 5,top: 5),
// padding: const EdgeInsets.all(8),
// decoration: BoxDecoration(
// color: Colors.white,
// borderRadius: BorderRadius.circular(10),
// boxShadow: [
// BoxShadow(
// color: Colors.grey.withOpacity(0.2),
// blurRadius: 2,
// offset: Offset(0, 0),
// ),
// ],
// ),
// child: Column(
// crossAxisAlignment: CrossAxisAlignment.start,
// children: [
// ClipRRect(
// borderRadius: BorderRadius.circular(8),
// child: Image.asset(
// ImageURL.pharmacy, // replace dynamically
// height: 80,
// width: double.infinity,
// fit: BoxFit.cover,
// ),
// ),
// const SizedBox(height: 5),
// Text(
// "Product Name",
// style: AppTextStyle.Bold(fontSize: 12),
// maxLines: 1,
// overflow: TextOverflow.ellipsis,
// ),
// Text(
// "₹199",
// style: AppTextStyle.Bold(fontSize: 12, color: AppColors.blurDark),
// ),
// ],
// ),
// );
// },
// ),
// ),
// const SizedBox(height: 20),
// Padding(
// padding: const EdgeInsets.symmetric(horizontal: 12),
// child: Text("Why Choose Us?", style: AppTextStyle.Bold(fontSize: 15)),
// ),
// const SizedBox(height: 10),
// Padding(
// padding: const EdgeInsets.symmetric(horizontal: 10),
// child: Row(
// mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// children: [
// _buildWhyUsIcon(Icons.medical_services, "Trusted\nPharmacy"),
// _buildWhyUsIcon(Icons.delivery_dining, "Fast\nDelivery"),
// _buildWhyUsIcon(Icons.support_agent, "24x7\nSupport"),
// ],
// ),
// ),
// const SizedBox(height: 20),
// // Add this snippet inside the Column children, say right before the "Exclusive Offers" Padding
//
// Padding(
// padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
// child: Container(
// width: double.infinity,
// decoration: BoxDecoration(
// color: AppColors.blurDark.withOpacity(0.1), // subtle background color
// borderRadius: BorderRadius.circular(12),
// boxShadow: [
// BoxShadow(
// color: Colors.grey.withOpacity(0.1),
// blurRadius: 8,
// offset: Offset(0, 3),
// ),
// ],
// ),
// padding: const EdgeInsets.all(16),
// child: Column(
// crossAxisAlignment: CrossAxisAlignment.center,
// children: [
// Text(
// 'Get Your Medicines Delivered Fast!',
// style: AppTextStyle.Bold(fontSize: 18).copyWith(color: AppColors.blurDark),
// textAlign: TextAlign.center,
// ),
// const SizedBox(height: 12),
// SizedBox(
// width: 160,
// height: 44,
// child: ElevatedButton(
// onPressed: () {
// // TODO: Add your button action here, e.g. navigate to order page
// Get.snackbar("Order", "Order Now button pressed",
// snackPosition: SnackPosition.BOTTOM);
// },
// style: ElevatedButton.styleFrom(
// backgroundColor: AppColors.black, // your primary color
// shape: RoundedRectangleBorder(
// borderRadius: BorderRadius.circular(8),
// ),
// elevation: 4,
// ),
// child: Text(
// 'Order Now',
// style: AppTextStyle.Bold(fontSize: 16).copyWith(color: Colors.white),
// ),
// ),
// ),
// ],
// ),
// ),
// ),
