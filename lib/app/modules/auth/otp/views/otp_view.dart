import 'package:talikhat_clone/app/modules/auth/controllers/auth_controller.dart';
import 'package:talikhat_clone/exports.dart';

class OtpView extends GetView<AuthController> {
  const OtpView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OtpView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'OtpView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
