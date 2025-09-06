import 'package:talikhat_clone/exports.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> snackBar(
        String message) =>
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.black,
        behavior: SnackBarBehavior.floating,
      ),
    );
