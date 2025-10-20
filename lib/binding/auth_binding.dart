import 'package:get/get.dart';
import 'package:recipe_app/controller/auth_controller.dart';
import 'package:recipe_app/controller/register_controller.dart';
import 'package:recipe_app/controller/splash_controller.dart';
import 'package:get_storage/get_storage.dart';

class StorageService {
  final _box = GetStorage();
  final _firstTimeKey = 'is_first_time';

  bool get isFirstTime => _box.read(_firstTimeKey) ?? true;

  void setFirstTime(bool value) {
    _box.write(_firstTimeKey, value);
  }
}

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
    Get.put<StorageService>(StorageService(), permanent: true);
  Get.lazyPut<SplashController>(()=> SplashController());
    Get.lazyPut<RegisterController>(() => RegisterController());
}
}
