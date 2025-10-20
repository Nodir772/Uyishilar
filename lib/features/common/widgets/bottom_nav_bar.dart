import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/routes.dart';
import 'nav_bar_item.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();

    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      width: double.infinity,
      height: 90.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BottomNavBarItem(
            icon: "assets/icons/home.svg",
            title: "Asosiy",
            isSelected: location == Routes.home,
            callback: () => context.go(Routes.home),
          ),
          BottomNavBarItem(
            icon: "assets/icons/courses.svg",
            title: "Kurslar",
            isSelected: location == Routes.courses,
            callback: () => context.push(Routes.courses),
          ),
          BottomNavBarItem(
            icon: "assets/icons/blog.svg",
            title: "Blog",
            isSelected: false,
            callback: () {},
          ),
          BottomNavBarItem(
            icon: "assets/icons/profile.svg",
            title: "Kabinet",
            isSelected: false,
            callback: () {},
          ),
        ],
      ),
    );
  }
}
