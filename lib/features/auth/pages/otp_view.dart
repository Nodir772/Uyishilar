import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/routes.dart';
import '../../common/widgets/elaveted_button.dart';

class OtpView extends StatefulWidget {
  final String phoneNumber;

  const OtpView({super.key, required this.phoneNumber});

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  final List<TextEditingController> otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());

  bool showBanner = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 10), () {
      setState(() {
        showBanner = false;
      });
    });
  }

  void validateOtp() {
    final enteredOtp = otpControllers.map((e) => e.text).join();
    if (enteredOtp == '111111') {
      showDialog(
        context: context,
        builder: (_) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          child: Container(
            width: 335.w,
            height: 285.h,
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 25),
                Image.asset('assets/images/true.png'),
                const SizedBox(height: 20),
                Text(
                  "Muvaffaqiyatli tasdiqlandi",
                  style: TextStyle(
                    color: Colors.black.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w700,
                    fontFamily: "OpenSans",
                    fontSize: 20,
                  ),
                ),
                Text(
                  "Telefon raqamingiz muvaffaqiyatli\n tasdiqlandi",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: "OpenSans",
                    color: Color(0xff8898AA).withValues(alpha: 0.9),
                  ),
                ),
                SizedBox(height: 24.h),
                SizedBox(
                  width: 295.w,
                  height: 44.h,
                  child: ExamElevatedButton(
                    text: "Tushunarli",
                    onPressed: () {
                      context.go(Routes.password);
                    },
                    color: Colors.green,
                    showArrow: false,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Xatolik: noto‘g‘ri tasdiqlash kodi!")),
      );
    }
  }

  @override
  void dispose() {
    for (final controller in otpControllers) {
      controller.dispose();
    }
    for (final node in focusNodes) {
      node.dispose();
    }
    super.dispose();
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
            child: Column(
              children: [
                if (showBanner)
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.check, color: Colors.green),
                        SizedBox(width: 8.w),
                        const Expanded(
                          child: Text(
                            "Telefon raqamingizga tasdiqlash\n kodi yuborildi",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            setState(() {
                              showBanner = false;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                SizedBox(height: 20.h),
                Text(
                  "Xush kelibsiz!",
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "O‘quv platformasiga kirish uchun quyida telefon\nraqamingizga yuborilgan tasdiqlash kodini kiriting",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 14.sp),
                ),
                SizedBox(height: 40.h),
                const Text(
                  "Tasdiqlash kodi",
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(6, (index) {
                    return SizedBox(
                      width: 45.w,
                      height: 50.h,
                      child: TextFormField(
                        controller: otpControllers[index],
                        focusNode: focusNodes[index],
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.black),
                        onFieldSubmitted: (_) {
                          if (index == 5) validateOtp();
                        },
                        onEditingComplete: () {},
                        onTapOutside: (_) => FocusScope.of(context).unfocus(),
                        decoration: InputDecoration(
                          counterText: "",
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onTap: () {
                          otpControllers[index].selection =
                              TextSelection.fromPosition(
                                TextPosition(
                                  offset: otpControllers[index].text.length,
                                ),
                              );
                        },
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            if (index < 5) {
                              focusNodes[index + 1].requestFocus();
                            }
                          } else {
                            if (index > 0) {
                              focusNodes[index - 1].requestFocus();
                            }
                          }
                        },
                      ),
                    );
                  }),
                ),
                SizedBox(height: 200.h),
                ExamElevatedButton(
                  width: 335.w,
                  height: 44.h,
                  text: "Kirish",
                  onPressed: validateOtp,
                  color: Colors.pinkAccent,
                  textColor: Colors.white,
                  showArrow: false,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
