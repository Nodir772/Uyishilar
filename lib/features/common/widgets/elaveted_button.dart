import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ExamElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color color;
  final Color textColor;
  final bool showArrow;
  final double height;
  final double width;
  final double borderRadius;
  final double fontSize;

  const ExamElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color = const Color(0xffF5365C),
    this.textColor = Colors.white,
    this.showArrow = true,
    this.height = 43,
    this.width = 335,
    this.borderRadius = 4,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width.w,
      height: height.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
          ),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: TextStyle(
                color: textColor,
                fontSize: fontSize.sp,
                fontFamily: "OpenSans",
                fontWeight: FontWeight.w600,
              ),
            ),
            if (showArrow) ...[
              SizedBox(width: 8.w),
              SvgPicture.asset(
                "assets/icons/arrow-right.svg",
                width: 20.w,
                height: 20.h,
                colorFilter: ColorFilter.mode(textColor, BlendMode.srcIn),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
