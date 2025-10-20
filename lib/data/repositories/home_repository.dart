import 'package:ayol_uchun/core/client.dart';
import 'package:ayol_uchun/data/models/courses/course_model.dart';
import '../models/categories/categories_model.dart';
import '../models/interview/interview_model.dart';
import '../models/social_accounts/social_accounts_model.dart';
import '../models/user/user_model.dart';

class HomeRepository {
  final ApiClient client;

  HomeRepository({required this.client});

  Future<UserModel>getUser()async{
    final rawUser = await client.fetchUser();
    return UserModel.fromJson(rawUser);
  }

  Future<List<CategoryModel>> getCategories({int limit = 8}) async {
    final data = await client.genericGetRequest<List<dynamic>>(
      '/categories/list',
      queryParams: {'Limit': limit},
    );
    print('Categories raw: $data');
    final result = data.map((e) => CategoryModel.fromJson(e)).toList();
    print('Parsed categories: $result');
    return result;
  }

  Future<List<CourseModel>> getCourses() async {
    final data = await client.genericGetRequest<List<dynamic>>('/courses/list');
    print('Courses raw: $data');
    final result = data.map((e) => CourseModel.fromJson(e)).toList();
    print('Parsed courses: $result');
    return result;
  }

  Future<List<InterviewModel>> getInterviews() async {
    final data = await client.genericGetRequest<List<dynamic>>('/interviews/list');
    print('Interviews raw: $data');
    final result = data.map((e) => InterviewModel.fromJson(e)).toList();
    print('Parsed interviews: $result');
    return result;
  }

  Future<List<SocialAccountModel>> getSocialAccounts() async {
    final data = await client.genericGetRequest<List<dynamic>>('/social-accounts/list');
    print('Social accounts raw: $data');
    final result = data.map((e) => SocialAccountModel.fromJson(e)).toList();
    print('Parsed social accounts: $result');
    return result;
  }
}
