import 'package:flutter/material.dart';
import 'package:mannheal/constants/Colors.dart';
import 'AppTextStyle.dart';

class CategoryGridBox extends StatelessWidget {
  final List<Map<String, String>> items;

  const CategoryGridBox({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(4, 4),
          ),
        ],
      ),
      child: GridView.count(
        shrinkWrap: true, // so it fits inside column/scrollview
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 4, // 4 items per row
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.7,
        children: items.map((item) {
          if (item['label'] == '+9\nView All') {
            return _buildViewAllItem();
          } else {
            return _buildCircleItem(item['icon']!, item['label']!);
          }
        }).toList(),
      ),
    );
  }

  Widget _buildCircleItem(String iconPath, String label) {
    return Column(
      children: [
        Container(
          width: 65,
          height: 65,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                AppColors.themedark.withOpacity(0.2),
                AppColors.themedark.withOpacity(0.4),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: ClipOval(
              child: Image.asset(
                iconPath,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height:2),
        SizedBox(
          width: 70,
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.Medium(color: Colors.black, fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildViewAllItem() {
    return Column(
      children: [
        Container(
          width: 65,
          height: 65,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                AppColors.themedark.withOpacity(0.2),
                AppColors.themedark.withOpacity(0.4),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Text(
              '+9',
              style: AppTextStyle.extraBold(
                  color: AppColors.themedark, fontSize: 16),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'View All',
          textAlign: TextAlign.center,
          style: AppTextStyle.Medium(color: Colors.black, fontSize: 13),
        ),
      ],
    );
  }
}
