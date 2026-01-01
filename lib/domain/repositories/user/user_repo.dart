import 'package:fake_store_api/core/constants/api_endpoints.dart';
import 'package:fake_store_api/core/services/api_service.dart';
import 'package:fake_store_api/data/models/user/user_model.dart';
import 'package:fake_store_api/data/repositories/user/user_service.dart';

class UserRepo implements UserService {
  final ApiService apiService;

  UserRepo(this.apiService);

  @override
  Future<UserResponse> checkUser() async {
    final response = await apiService.get(ApiEndpoints.user);
    if (response.statusCode == 200 || response.statusCode == 201) {
      return UserResponse.fromJson(response.data);
    } else {
      throw Exception("User not found");
    }
  }
}
