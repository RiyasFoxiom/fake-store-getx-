import 'package:fake_store_api/data/models/login/login_model.dart';

abstract class LoginService {
  Future<LoginResponse> userLogin({
    required String email,
    required String password,
  });
}
