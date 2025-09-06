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
  final bool isLoading;

  const CustomButton(
      {super.key,
      required this.label,
      this.onTap,
      this.buttonType = ButtonType.ENABLED,
      this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    bool isDisabled = buttonType == ButtonType.DISABLED;
    return InkWell(
      onTap: isDisabled ? null : onTap,
      child: Container(
        width: MediaQueryHelpers.width,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(isDisabled ? .5 : 1),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        child: Center(
          child: isLoading
              ? SizedBox(
                  height: 25,
                  width: 25,
                  child: CircularProgressIndicator(
                    color: isDisabled && isLoading
                        ? AppColors.primary
                        : Colors.white,
                  ),
                )
              : Text(
                  label,
                  style: TextStyle(
                      color: Colors.white.withOpacity(isDisabled ? .5 : 1),
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
        ),
      ),
    );
  }
}
