import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomInputField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final String? icon;
  final String? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final VoidCallback? onSuffixTap;
  final String? Function(String?)? validator;

  const CustomInputField({
    super.key,
    required this.controller,
    required this.hint,
    this.icon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.onSuffixTap,
    this.validator,
  });

  @override
  State<CustomInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<CustomInputField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      obscureText: widget.obscureText,
      validator: widget.validator,
      style: TextStyle(color: Colors.black),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: TextStyle(
          color: Color(0xffADB5BD),
          fontSize: 14,
          fontWeight: FontWeight.w400,
          fontFamily: "OpenSans",
        ),
        filled: true,
        fillColor: Colors.white,
        prefixIcon: widget.icon != null
            ? Padding(
                padding: const EdgeInsets.all(12.0),
                child: SvgPicture.asset(widget.icon!, width: 20, height: 20),
              )
            : null,
        suffixIcon: widget.suffixIcon != null
            ? GestureDetector(
                onTap: widget.onSuffixTap,
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: SvgPicture.asset(
                    widget.suffixIcon!,
                    width: 20,
                    height: 20,
                  ),
                ),
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
