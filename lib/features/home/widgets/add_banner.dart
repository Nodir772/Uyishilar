import 'package:ayol_uchun/features/common/widgets/elaveted_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddBanner extends StatelessWidget {
  const AddBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          "assets/images/interview.png",
          width: double.infinity,
          height: 325.h,
          fit: BoxFit.cover,
        ),
        Positioned(
          top: 35.h,
          left: 26.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 253.w,
                height: 60.h,
                child: Text(
                  "👋🏻 Hey, siz ham ayollar uchun foydali videolar tayyorlay olasizmi?\n Unda jamoamizga qo‘shiling!",
                  maxLines: 3,
                  softWrap: true,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 13.sp,
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              ExamElevatedButton(
                text: "Qo'shilish",
                onPressed: () {},
                showArrow: false,
                width: 110,
                height: 44,
                color: Colors.white,
                textColor: Color(0xffE51E6B),
                borderRadius: 8,
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 48.h,
          right: 0.w,
          child: Image.asset(
            "assets/images/interview_woman.png",
            fit: BoxFit.cover,
            width: 160.w,
            height: 280.h,
          ),
        ),
      ],
    );
  }
}
