import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/ImageURL.dart';


class HomeCustomAppBar extends StatelessWidget implements PreferredSizeWidget {

  @override
  Size get preferredSize => const Size.fromHeight(120);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.themedark,

      ),
      child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: 115,
                        child: Text(
                          maxLines: 2,
                          "Namaste Guest Jaipur 302020",
                          style: AppTextStyle.Medium(
                              color: Colors.white, fontSize: 10),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.zero, // No spacing
                        child: Icon(CupertinoIcons.chevron_down,
                            color: AppColors.white, size: 17),
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Image.asset(
                        ImageURL.notification,
                        width: 22,
                        height: 22,
                        color: Colors.white,
                      ),
                      SizedBox(width: 10,),
                      Image.asset(
                        ImageURL.internet,
                        width: 22,
                        height: 22,
                        color: Colors.white,
                      ),
                      SizedBox(width: 10,),
                      Image.asset(
                        ImageURL.user,
                        width: 22,
                        height: 22,
                        color: Colors.white,
                      ),
                      SizedBox(width: 10,),

                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      style: AppTextStyle.extraBold(
                          color: AppColors.white, fontSize: 15),
                      decoration: InputDecoration(
                        hintText: "Search...",
                        hintStyle: AppTextStyle.light(
                            color: AppColors.white, fontSize: 15),
                        suffixIcon: const Icon(CupertinoIcons.search,
                            color: AppColors.white),
                        filled: true,
                        fillColor: AppColors.white.withOpacity(0.1),
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 10),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                          BorderSide(color: AppColors.white, width: 0.2),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                          BorderSide(color: AppColors.white, width: 0.5),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.redAccent),

                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                          BorderSide(color: Colors.redAccent, width: 1),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  Container(
                    height: 45,
                    width: 45,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 3),
                      child: Icon(
                        FontAwesomeIcons.cartArrowDown,
                        size: 20,
                        color: AppColors.themedark,
                      ),
                    ),
                  )
                ],
              ),
            ],
          )),
    );
  }
}



