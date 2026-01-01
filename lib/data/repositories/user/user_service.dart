import 'package:fake_store_api/data/models/user/user_model.dart';

abstract class UserService {
  Future<UserResponse> checkUser();
}
