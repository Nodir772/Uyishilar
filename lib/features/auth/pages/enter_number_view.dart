import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/routes.dart';
import '../../common/widgets/elaveted_button.dart';
import '../../common/widgets/text_form_field.dart';
import '../managers/signup/signup_bloc.dart';
import '../managers/signup/signup_event.dart';

class EnterNumberView extends StatefulWidget {
  @override
  State<EnterNumberView> createState() => _EnterNumberViewState();
}

class _EnterNumberViewState extends State<EnterNumberView> {
  final TextEditingController phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty)
      return "Telefon raqam kiritilishi shart";
    final phoneRegex = RegExp(r'^\+998\d{9}$');
    if (!phoneRegex.hasMatch(value)) return "Telefon raqam noto‘g‘ri formatda";
    return null;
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
        body: Padding(
          padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 60.h),
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 70.h),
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
                  "O‘quv platformasiga kirish uchun telefon raqamingizni\n kiriting",
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 45.h),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Telefon raqami",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                Form(
                  key: _formKey,
                  child: CustomInputField(
                    keyboardType: TextInputType.phone,
                    controller: phoneController,
                    hint: "+998",
                    icon: "assets/icons/phone.svg",
                    validator: _validatePhone,
                  ),
                ),
                SizedBox(height: 335.h),
                ExamElevatedButton(
                  width: 335.w,
                  height: 44.h,
                  text: "Kirish",
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<SignUpBloc>().add(
                        SignUpPhoneSubmitted(phoneController.text.trim()),
                      );
                      context.push(Routes.password);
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
    );
  }
}
