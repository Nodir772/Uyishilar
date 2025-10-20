import 'package:ayol_uchun/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../common/widgets/elaveted_button.dart';
import '../../common/widgets/text_form_field.dart';
import '../managers/signup/signup_bloc.dart';
import '../managers/signup/signup_event.dart';
import '../managers/signup/signup_state.dart';

class PasswordView extends StatefulWidget {
  const PasswordView({super.key});

  @override
  State<PasswordView> createState() => _PasswordViewState();
}

class _PasswordViewState extends State<PasswordView> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool obscure1 = true;
  bool obscure2 = true;


  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpBloc, SignUpState>(
      listener: (context, state) {
        if (state.status == SignUpStatus.success) {
          context.go(Routes.home);
        } else if (state.status == SignUpStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                state.errorMessage ?? "Ro‘yxatdan o‘tishda xatolik yuz berdi",
              ),
            ),
          );
        }
      },
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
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
              physics: const NeverScrollableScrollPhysics(),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 65.h),
                    const Text(
                      "Xush kelibsiz!",
                      style: TextStyle(
                        fontSize: 24,
                        fontFamily: "OpenSans",
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "O‘quv platformasiga kirish uchun quyida berilgan\n maydonlarni to'ldirib ro'yxatdan o'ting",
                      style: TextStyle(color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 40.h),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Ro'yxatdan o'tish",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    CustomInputField(
                      controller: passwordController,
                      hint: "Parol",
                      icon: "assets/icons/password.svg",
                      obscureText: obscure1,
                      suffixIcon: obscure1
                          ? "assets/icons/eye.svg"
                          : "assets/icons/eye_off.svg",
                      onSuffixTap: () {
                        setState(() => obscure1 = !obscure1);
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Parol kiritilishi shart";
                        }
                        if (value.length < 6) {
                          return "Parol kamida 6 belgidan iborat bo‘lishi kerak";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),
                    CustomInputField(
                      controller: confirmPasswordController,
                      hint: "Parolni tasdiqlash",
                      icon: "assets/icons/password.svg",
                      obscureText: obscure2,
                      suffixIcon: obscure2
                          ? "assets/icons/eye.svg"
                          : "assets/icons/eye_off.svg",
                      onSuffixTap: () {
                        setState(() => obscure2 = !obscure2);
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Parolni tasdiqlang";
                        }
                        if (value != passwordController.text) {
                          return "Parollar mos emas";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 266.h),
                    ExamElevatedButton(
                      width: 335.w,
                      height: 44.h,
                      text: "Kirish",
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<SignUpBloc>().add(
                            SignUpPasswordSubmitted(passwordController.text),
                          );
                        }
                      },
                      color: Colors.pinkAccent,
                      textColor: Colors.white,
                      showArrow: false,
                    ),

                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
