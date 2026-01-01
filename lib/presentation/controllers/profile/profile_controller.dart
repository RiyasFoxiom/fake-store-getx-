import 'package:fake_store_api/data/models/user/user_model.dart';
import 'package:fake_store_api/presentation/controllers/splash/splash_controller.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {

  late final SplashController _splashController;

  Rx<UserResponse> userProfile = UserResponse().obs;


  @override
  void onInit() {
    super.onInit();

_splashController = Get.find<SplashController>();

userProfile.value = _splashController.userProfile.value;

  }





}
