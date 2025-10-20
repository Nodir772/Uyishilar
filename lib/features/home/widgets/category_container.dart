import 'package:ayol_uchun/data/models/categories/categories_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common/widgets/elaveted_button.dart';
import 'category_item.dart';

class CategoryContainer extends StatefulWidget {
  final List<CategoryModel> category;

  const CategoryContainer({super.key, required this.category});

  @override
  State<CategoryContainer> createState() => _CategoryContainerState();
}

class _CategoryContainerState extends State<CategoryContainer> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final visibleItems = isExpanded
        ? widget.category
        : widget.category.take(8).toList();

    return Container(
      padding: EdgeInsets.all(20.w),
      width: double.infinity,
      decoration: const BoxDecoration(color: Color(0xffFBF2F4)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "KATEGORIYALAR",
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
          ),
          SizedBox(height: 16.h),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12.h,
            crossAxisSpacing: 12.w,
            childAspectRatio: 3,
            // Width / Height ratio
            children: visibleItems.map((category) {
              return CategoryCard(
                title: category.title,
                subtitle: "Jami ${category.totalCourses} ta kurs",
                imagePath: category.icon,
                onTap: () {},
              );
            }).toList(),
          ),
          SizedBox(height: 16.h),
          Center(
            child: ExamElevatedButton(
              text: isExpanded ? "Yopish" : "Barcha kategoriyalar",
              onPressed: () {
                setState(() {
                  isExpanded = !isExpanded;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
