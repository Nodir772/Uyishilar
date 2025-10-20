import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/routing/routes.dart';
import '../managers/onboarding_view_model.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<SplashScreenProvider>(
      builder: (context, splashProvider, child) {
        if (!splashProvider.isLoading) {
          Future.microtask(() {
            context.go(Routes.signUp);
          });
        }
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/onboarding.png', width: 200),
                SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }
}
