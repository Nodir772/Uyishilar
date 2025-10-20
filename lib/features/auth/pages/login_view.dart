import 'package:ayol_uchun/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../common/widgets/elaveted_button.dart';
import '../../common/widgets/social_button.dart';
import '../../common/widgets/text_form_field.dart';
import '../managers/login/login_bloc.dart';
import '../managers/login/login_event.dart';
import '../managers/login/login_state.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  bool isObscure = true;

  @override
  void initState() {
    super.initState();
    phoneController.addListener(_onInputChanged);
    passwordController.addListener(_onInputChanged);
  }

  void _onInputChanged() {
    context.read<LoginBloc>().add(
      LoginCredentialsChanged(
        phone: phoneController.text.trim(),
        password: passwordController.text.trim(),
      ),
    );
  }

  @override
  void dispose() {
    phoneController.removeListener(_onInputChanged);
    passwordController.removeListener(_onInputChanged);
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final phone = phoneController.text.trim();
      final password = passwordController.text.trim();

      context.read<LoginBloc>().add(
        LoginButtonPressed(
          phone: phone,
          password: password,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/background.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state.status == LoginStatus.success) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Muvaffaqiyatli tizimga kirildi!"),
                ),
              );
              context.push(Routes.home);
            } else if (state.status == LoginStatus.error) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Login yoki parol noto‘g‘ri")),
              );
            }
          },
          builder: (context, state) {
            return Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 60.h),
                physics: const NeverScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 60.h),
                    Text(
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
                    Text(
                      "O‘quv platformasiga kirish uchun quyida telefon\n raqamingiz va parolingizni kiriting",
                      style: const TextStyle(color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 45.h),
                    const Text(
                      "Kirish",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    CustomInputField(
                      keyboardType: TextInputType.phone,
                      controller: phoneController,
                      hint: "+998",
                      icon: "assets/icons/phone.svg",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Telefon raqam kiritilishi shart";
                        }
                        final phoneRegex = RegExp(r'^\+998\d{9}$');
                        if (!phoneRegex.hasMatch(value)) {
                          return "Telefon raqam noto‘g‘ri formatda";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    CustomInputField(
                      controller: passwordController,
                      hint: "Parol",
                      icon: "assets/icons/password.svg",
                      suffixIcon: "assets/icons/eye.svg",
                      obscureText: isObscure,
                      onSuffixTap: () {
                        setState(() {
                          isObscure = !isObscure;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Parol kiritilishi shart";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 12),

                    Padding(
                      padding: const EdgeInsets.only(right: 190.0),
                      child: InkWell(
                        onTap: () {
                          // Parolni unutdingizmi funksiyasi uchun joy
                        },
                        child: const Text(
                          "Parolni unutdingizmi?",
                          style: TextStyle(
                            color: Color(0xffADB5BD),
                            fontFamily: "OpenSans",
                            fontWeight: FontWeight.w400,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 105.h),
                    const Divider(color: Color(0xff8898AA)),
                    const SizedBox(height: 16),
                    const Text(
                      "Quyidagilar orqali kirish",
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: SocialButton(
                            icon: "assets/icons/google.svg",
                            text: "Google",
                            onPressed: () {},
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: SocialButton(
                            icon: "assets/icons/apple.svg",
                            text: "Apple",
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 30.h),

                    ExamElevatedButton(
                      width: 335.w,
                      height: 44.h,
                      text: "Kirish",
                      onPressed: _submit,
                      color: Colors.pinkAccent,
                      textColor: Colors.white,
                      showArrow: false,
                    ),

                    const SizedBox(height: 8),

                    ExamElevatedButton(
                      width: 335.w,
                      height: 44.h,
                      text: "Ro'yxatdan o'tish",
                      onPressed: () => context.push(Routes.signUp),
                      color: const Color(0xff3F5170),
                      textColor: Colors.white,
                      showArrow: false,
                    ),

                    const SizedBox(height: 50),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
