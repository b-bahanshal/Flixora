import 'dart:ui';
import 'package:flixora/app/route.dart';
import 'package:flixora/core/theme/app_colors.dart';
import 'package:flixora/core/widget/custom_button.dart';
import 'package:flixora/core/widget/root_widget.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // الصورة الخلفية الواضحة
          Positioned.fill(
            child: Image.asset('assets/img/splash_2.jpg', fit: BoxFit.cover),
          ),

          // تأثير الضباب المتلاشي
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SizedBox(
              height: 300, // ارتفاع منطقة الضباب
              child: ClipRect(
                child: Stack(
                  children: [
                    // طبقة التدرج اللوني للشفافية
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.transparent, // أسفل - غير شفاف
                              Colors.transparent, // أعلى - شفاف
                            ],
                            stops: [10, 100], // نقطة التحول في التدرج
                          ),
                        ),
                      ),
                    ),

                    // تأثير الضباب
                    BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(color: Colors.transparent),
                    ),

                    // المحتوى (النص)
                    Positioned(
                      top: 50,
                      left: 30,
                      right: 30,
                      child: Column(
                        // mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Watch All Movies',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                              color: AppColors.whiteColor,
                            ),
                          ),
                          SizedBox(height: 20),
                          SizedBox(
                            width: 260,
                            child: Text(
                              'Discover Your Next Favorite Movie',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white70,
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          CustomButton(
                            color: AppColors.kPrimaryColor,
                            text: "Enter Now",
                            width: 300,
                            height: 55,
                            onTap: () {
                              NavigationHelper.push(context, RootScreen());

                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
