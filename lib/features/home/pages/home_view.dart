import 'package:ayol_uchun/features/home/widgets/add_banner.dart';
import 'package:ayol_uchun/features/home/widgets/category_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/categories/categories_model.dart';
import '../../../data/models/courses/course_model.dart';
import '../../../data/models/interview/interview_model.dart';
import '../../../data/models/social_accounts/social_accounts_model.dart';
import '../../common/widgets/bottom_nav_bar.dart';
import '../managers/home_bloc.dart';
import '../managers/home_state.dart';
import '../widgets/course_item.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/interviews.dart';
import '../widgets/no_courses.dart';
import '../widgets/social_accounts.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(133),
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            return CustomAppBar(
              userName: state.user?.firstName ?? '',
            );
          },
        ),
      ),

      bottomNavigationBar: BottomNavBar(),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          switch (state.status) {
            case HomeStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case HomeStatus.failure:
              return Center(
                child: Text('Xatolik: ${state.errorMessage ?? "Noma’lum"}'),
              );
            case HomeStatus.loaded:
              return _buildContent(
                context,
                state.categories,
                state.courses,
                state.interviews,
                state.socialAccounts,
              );
            case HomeStatus.initial:
            default:
              return const SizedBox.shrink();
          }
        },
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    List<CategoryModel> categories,
    List<CourseModel> courses,
    List<InterviewModel> interviews,
    List<SocialAccountModel> socialAccounts,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (courses.isEmpty)
            const HomeMainItem()
          else
            CourseItem(course: courses[0]),
          const SizedBox(height: 24),
          CategoryContainer(category: categories),
          const SizedBox(height: 24),
          SocialIconsRow(accounts: socialAccounts),
          const SizedBox(height: 24),
          InterviewsRow(interviews: interviews),
          const SizedBox(height: 16),
          const AddBanner(),
        ],
      ),
    );
  }
}
