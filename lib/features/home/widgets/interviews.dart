import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../data/models/interview/interview_model.dart';

class InterviewCard extends StatelessWidget {
  final String image;
  final String title;
  final String duration;
  final String author;

  const InterviewCard({
    super.key,
    required this.image,
    required this.title,
    required this.duration,
    required this.author,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 228.w,
          height: 251.h,
          margin: EdgeInsets.only(right: 16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 0.1,
                blurRadius: 5,
              ),
            ],
          ),
        ),
        Positioned(
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            ),
            child: Image.network(
              image,
              width: 228.w,
              height: 140.h,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          left: 12.w,
          bottom: 16.h,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    "assets/icons/clock.svg",
                    width: 12,
                    height: 12,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    duration,
                    style: TextStyle(fontSize: 13.sp),
                  ),
                ],
              ),
              SizedBox(
                height: 40.h,
                width: 200.w,
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              Row(
                children: [
                  SvgPicture.asset(
                    "assets/icons/user.svg",
                    width: 12,
                    height: 12,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    author,
                    style: TextStyle(fontSize: 13.sp),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

String formatDuration(int minutes) {
  final int hours = minutes ~/ 60;
  final int remainingMinutes = minutes % 60;

  if (hours > 0 && remainingMinutes > 0) {
    return "$hours soat $remainingMinutes daqiqa";
  } else if (hours > 0) {
    return "$hours soat";
  } else {
    return "$remainingMinutes daqiqa";
  }
}

class InterviewsRow extends StatelessWidget {
  const InterviewsRow({super.key, required this.interviews});

  final List<InterviewModel> interviews;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "INTERVYULAR",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w700,
            fontSize: 18.sp,
          ),
        ),
        SizedBox(height: 16.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: interviews.map((e) {
              final int durationNum = int.tryParse(e.duration.toString()) ?? 0;
              final String formattedDuration = formatDuration(durationNum);

              return InterviewCard(
                image: e.image,
                title: e.title,
                duration: formattedDuration,
                author: e.user,
              );
            }).toList(),
          ),
        ),
        SizedBox(height: 12.h),
        GestureDetector(
          onTap: () {},
          child: Row(
            children: [
              Text(
                "Barcha intervyular",
                style: TextStyle(
                  color: Color(0xff8898AA),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 5.w),
              SvgPicture.asset(
                "assets/icons/arrow-right.svg",
                width: 20.w,
                height: 20.h,
                color: Color(0xff8898AA),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
