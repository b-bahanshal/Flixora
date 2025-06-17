import 'package:flixora/core/theme/app_colors.dart';
import 'package:flixora/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, this.onTap});

  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 10.0).r,
      child: AppBar(
        backgroundColor: AppColors.formBackgroundColor,
        surfaceTintColor: AppColors.formBackgroundColor,
        elevation: 0,
        // shadowColor: AppColors.bodyTextColor,
        leading: Row(
          children: [
            CircleAvatar(
              radius: 22.r,
              backgroundImage: AssetImage("assets/img/splash_1.jpg"),
            ),
          ],
        ),
        titleSpacing: 5,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome Back",
              style: AppTextStyles.bodyMedium(context, AppColors.bodyTextColor),
            ),
            Row(
              children: [
                Text(
                  "Bilal",
                  style: AppTextStyles.bodyLarge(
                    context,
                    AppColors.bodyTextColor,
                    FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize {
    // double bottomHeight = buttom?.preferredSize.height ?? 0.0;
    return Size.fromHeight(kToolbarHeight + 20.h);
  }
}
