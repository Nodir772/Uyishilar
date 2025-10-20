import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../data/models/courses/course_model.dart';

class CourseItem extends StatelessWidget {
  final CourseModel course;
  final VoidCallback? onTap;

  const CourseItem({
    Key? key,
    required this.course,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 277.w,
            height: 281.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 0.1,
                  blurRadius: 1,
                ),
              ],
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(15.r),
            child: Image.network(
              course.image,
              width: 277.w,
              height: 147.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: Colors.grey[200], height: 147.h),
            ),
          ),
          Positioned(
            left: 10.w,
            bottom: 20.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      "assets/icons/star.svg",
                      width: 14.w,
                      height: 14.h,
                      color: Colors.amber,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      course.rating.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5.h),
                SizedBox(
                  width: 250.w,
                  child: Text(
                    course.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16.sp,
                      color: Colors.black,
                    ),
                  ),
                ),
                SizedBox(height: 7.h),
                Row(
                  children: [
                    SvgPicture.asset(
                      "assets/icons/user-three.svg",
                      width: 12.w,
                      height: 12.h,
                      color: Colors.grey[700],
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      course.user,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
