import 'package:fake_store_api/core/constants/api_endpoints.dart';
import 'package:fake_store_api/core/services/api_service.dart';
import 'package:fake_store_api/data/models/login/login_model.dart';
import 'package:fake_store_api/data/repositories/login/login_service.dart';

class LoginRepo implements LoginService {
  final ApiService apiService;

  LoginRepo(this.apiService);

  @override
  Future<LoginResponse> userLogin({
    required String email,
    required String password,
  }) async {
    final response = await apiService.post(
      ApiEndpoints.login,
      data: {"email": email, "password": password},
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return LoginResponse.fromJson(response.data);
    } else {
      throw Exception("Login failed");
    }
  }
}
