import 'package:cached_network_image/cached_network_image.dart';
import 'package:flixora/core/theme/app_colors.dart';
import 'package:flixora/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconly/iconly.dart';

class CustomMovieDetailCard extends StatelessWidget {
  const CustomMovieDetailCard({
    super.key,
    this.onTap,
    required this.imageUrl,
    required this.movieName,
    required this.rating,
    required this.genreNames,
    required this.releaseDate,
  });
  final void Function()? onTap;
  final String imageUrl;
  final String movieName;
  final String releaseDate;
  final double rating;
  final List<String> genreNames;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: double.infinity,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 100.w,
              height: 100.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.r),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7.r),
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  placeholder:
                      (context, url) => Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.bodyTextColor,
                        ),
                      ),
                  errorWidget:
                      (context, url, error) => Icon(
                        Icons.image_not_supported,
                        color: AppColors.secondaryTextColor,
                      ),
                ),
              ),
            ),
            SizedBox(width: 15.w),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movieName,
                    softWrap: true,
                    style: AppTextStyles.bodyLarge(
                      context,
                      AppColors.bodyTextColor,
                      FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            IconlyBold.star,
                            color: AppColors.kPrimaryColor,
                            size: 16.sp,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            rating.toStringAsFixed(1),
                            style: AppTextStyles.bodySmall(
                              context,
                              AppColors.bodyTextColor,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.date_range_rounded,
                            color: AppColors.kPrimaryColor,
                            size: 16.sp,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            releaseDate,
                            style: AppTextStyles.bodySmall(
                              context,
                              AppColors.bodyTextColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  Wrap(
                    spacing: 5.w, // المسافة الأفقية بين العناصر
                    runSpacing: 6.h, // المسافة الرأسية بين الأسطر
                    alignment:
                        WrapAlignment.start, // محاذاة العناصر إلى البداية
                    children:
                        genreNames.map((name) {
                          return Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.r),
                              color: AppColors.kPrimaryColor.withOpacity(0.3),
                            ),
                            child: Text(
                              name,
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: AppColors.bodyTextColor,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          );
                        }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
