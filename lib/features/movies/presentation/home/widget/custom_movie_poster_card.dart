import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:iconly/iconly.dart';

import 'package:flixora/core/theme/app_colors.dart';
import 'package:flixora/core/theme/app_text_style.dart';

class CustomMoviePosterCard extends StatefulWidget {
  const CustomMoviePosterCard({
    super.key,
    required this.movieName,
    required this.onTap,
    required this.imageUrl,
    required this.rating,
  });

  final String movieName;
  final String imageUrl;
  final void Function()? onTap;
  final double rating;

  @override
  State<CustomMoviePosterCard> createState() => _CustomMoviePosterCardState();
}

class _CustomMoviePosterCardState extends State<CustomMoviePosterCard> {
  Color? dominantColor;

  @override
  void initState() {
    super.initState();
    _updatePalette();
  }

  Future<void> _updatePalette() async {
    try {
      final PaletteGenerator paletteGenerator =
          await PaletteGenerator.fromImageProvider(
            CachedNetworkImageProvider(widget.imageUrl),
          );

      setState(() {
        dominantColor = paletteGenerator.dominantColor?.color ?? Colors.black26;
      });
    } catch (e) {
      dominantColor = Colors.black26;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      borderRadius: BorderRadius.circular(5.r),
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.r),
          // border: Border.all(width: 1, color: AppColors.bodyTextColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Movie Image
            Container(
              width: 150.w,
              height: 175.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.r),
                boxShadow: [
                  if (dominantColor != null)
                    BoxShadow(
                      color: dominantColor!.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7.r),
                child: CachedNetworkImage(
                  imageUrl: widget.imageUrl,
                  fit: BoxFit.fill,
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
            SizedBox(height: 10.h),

            // Movie Title
            SizedBox(
              width: 120.w,
              child: Text(
                widget.movieName,
                softWrap: true,
                style: AppTextStyles.bodyLarge(
                  context,
                  AppColors.bodyTextColor,
                  FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),

            SizedBox(height: 5.h),

            // Rating
            Row(
              children: [
                Icon(
                  IconlyBold.star,
                  color: AppColors.kPrimaryColor,
                  size: 16.sp,
                ),
                SizedBox(width: 4.w),
                Text(
                  widget.rating.toStringAsFixed(1),
                  style: AppTextStyles.bodySmall(
                    context,
                    AppColors.bodyTextColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
