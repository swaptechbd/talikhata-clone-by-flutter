import '../../../../exports.dart';

class AuthController extends GetxController {
  RxString number = RxString('');
  RxString numberWithCountryCode = RxString('');
  final numberController = TextEditingController();

  Future loginOrRegister() async {
    Get.toNamed(Routes.OTP);
  }
}
