import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common/widgets/elaveted_button.dart';

class HomeMainItem extends StatelessWidget {
  const HomeMainItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 335.w,
      height: 210.h,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Color(0xffCCCCCC), blurRadius: 5)],
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20),
          Image.asset(
            "assets/images/ayol.png",
            width: 57,
            height: 48,
          ),
          SizedBox(height: 16),
          Text(
            textAlign: TextAlign.center,
            "Sizda hali boshlangan kurs mavjud emas.  \nKo‘plab foydali kurslarimiz orasidan \n bittasini tanlang.",
            style: TextStyle(
              fontFamily: "OpenSans",
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          SizedBox(height: 12),
          ExamElevatedButton(
            width: 150,
            height: 34,
            text: "Kurs sotib olish",
            onPressed: () {},
            showArrow: false,
          ),
        ],
      ),
    );
  }
}
