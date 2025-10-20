import 'package:ayol_uchun/features/common/widgets/social_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/routes.dart';
import '../../common/widgets/elaveted_button.dart';
import '../../common/widgets/text_form_field.dart';
import '../managers/signup/signup_bloc.dart';
import '../managers/signup/signup_event.dart';

class SignUpView extends StatefulWidget {
  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController surnameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  String? nameError;
  String? surnameError;
  String? emailError;

  bool _validate() {
    setState(() {
      nameError = nameController.text.trim().isEmpty
          ? "Ism kiritilishi shart"
          : null;
      surnameError = surnameController.text.trim().isEmpty
          ? "Familiya kiritilishi shart"
          : null;
      emailError = _validateEmail(emailController.text.trim());
    });

    return nameError == null && surnameError == null && emailError == null;
  }

  String? _validateEmail(String value) {
    if (value.isEmpty) return "Email kiritilishi shart";
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) return "Email noto‘g‘ri formatda";
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/background.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 60.h),
          child: SingleChildScrollView(
            physics: NeverScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 80),
                Text(
                  "Xush kelibsiz!",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  "O‘quv platformasiga kirish uchun quyida berilgan\nmaydonlarni to‘ldirib ro‘yxatdan o‘ting",
                  style: TextStyle(color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24),
                CustomInputField(
                  controller: nameController,
                  hint: "Ism",
                  icon: "assets/icons/add-user.svg",
                  validator: (_) => nameError,
                ),
                SizedBox(height: 16),
                CustomInputField(
                  controller: surnameController,
                  hint: "Familiya",
                  icon: "assets/icons/add-user.svg",
                  validator: (_) => surnameError,
                ),
                SizedBox(height: 16),
                CustomInputField(
                  controller: emailController,
                  hint: "Elektron pochta",
                  icon: "assets/icons/email.svg",
                  validator: (_) => emailError,
                ),
                SizedBox(height: 60.h),
                Divider(color: Color(0xff8898AA).withOpacity(0.3)),
                SizedBox(height: 16),
                Text(
                  "Quyidagilar orqali kirish",
                  style: TextStyle(color: Colors.white70),
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: SocialButton(
                        icon: "assets/icons/google.svg",
                        text: "Google",
                        onPressed: () {},
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: SocialButton(
                        icon: "assets/icons/apple.svg",
                        text: "Apple",
                        onPressed: () {
                          context.go(Routes.login);
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 84.h),
                Text.rich(
                  TextSpan(
                    text: 'Tizimga kirish orqali siz ',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                    children: [
                      TextSpan(
                        text: 'foydalanish shartlari ',
                        style: TextStyle(color: Colors.pinkAccent),
                      ),
                      TextSpan(text: 'va '),
                      TextSpan(
                        text: 'maxfiylik siyosatiga ',
                        style: TextStyle(color: Colors.pinkAccent),
                      ),
                      TextSpan(text: 'roziligingizni tasdiqlaysiz'),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                ExamElevatedButton(
                  width: 335.w,
                  height: 43.h,
                  text: "Davom etish",
                  onPressed: () {
                    if (_validate()) {
                      context.read<SignUpBloc>().add(
                        SignUpFirstStepSubmitted(
                          nameController.text.trim(),
                          surnameController.text.trim(),
                          emailController.text.trim(),
                        ),
                      );
                      context.push(Routes.enterNumber);
                    }
                  },
                  color: Colors.pinkAccent,
                  textColor: Colors.white,
                  showArrow: false,
                ),

                SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
