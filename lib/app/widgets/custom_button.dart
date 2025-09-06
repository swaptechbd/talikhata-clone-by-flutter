import 'package:talikhat_clone/exports.dart';

enum ButtonType {
  DISABLED,
  ENABLED,
  SOFT,
  BORDER,
}

class CustomButton extends StatelessWidget {
  final String label;
  final Function()? onTap;
  final ButtonType buttonType;

  const CustomButton(
      {super.key, required this.label, this.onTap, required this.buttonType});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: MediaQueryHelpers.width,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
        child: Center(
          child: Text(
            "poroborti",
            style: TextStyle(
                color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
