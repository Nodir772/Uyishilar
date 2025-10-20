import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BottomNavBarItem extends StatelessWidget {
  const BottomNavBarItem({
    super.key,
    required this.icon,
    required this.title,
    required this.callback,
    required this.isSelected,
  });

  final String icon, title;
  final VoidCallback callback;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? Color(0xffF5365C) : Color(0xffCCCCCC);

    return Column(
      children: [
        InkWell(
          onTap: callback,
          child: SvgPicture.asset(
            icon,
            width: 24,
            height: 24,
            color: color,
          ),
        ),
        Text(
          title,
          style: TextStyle(
            color: Colors.black,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
