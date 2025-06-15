// ignore_for_file: avoid_unnecessary_containers, must_be_immutable, unused_import, file_names

import 'package:flixora/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  CustomButton({
    super.key,
    required this.color,
    // required this.textColor,
    required this.text,
    required this.width,
    required this.height,
    // this.icon,
    required this.onTap,
  });

  String? text;
  Color? color;
  // Color? textColor;
  double? height;
  double? width;
  // IconData? icon;
  VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      highlightColor: Colors.transparent, // إزالة التأثير عند الضغط
      splashColor: Colors.transparent,
      child: Container(
        alignment: Alignment.center,
        height: height,
        width: width,
        padding: EdgeInsets.all(10),

        decoration: BoxDecoration(
          // boxShadow: [
          //   BoxShadow(
          //     color: AppColors.backgroundColor.withOpacity(
          //       0.5,
          //     ), // لون الظل مع الشفافية
          //     spreadRadius: 7, // مدى انتشار الظل
          //     blurRadius: 7, // مدى ضبابية الظل
          //     offset: const Offset(0, 10), // تحريك الظل أفقياً وعمودياً
          //   ),
          // ],
          color: color,
          border: Border.all(color: AppColors.secondaryColor, width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text!,
          // textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.formBackgroundColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
