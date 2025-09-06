import 'package:get/get.dart';
import 'package:talikhat_clone/app/modules/auth/controllers/auth_controller.dart';

class OtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController());
  }
}
