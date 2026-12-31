import 'package:flutter/material.dart';
import 'package:todo/core/resources/manager_colors.dart';
import 'package:todo/core/resources/manager_radius.dart';
import 'package:todo/core/resources/manager_text_style.dart';

class MainButton extends StatelessWidget {
  const MainButton({
    super.key,
    this.title,
    this.color,
    this.child,
    this.textStyle,
    this.width,
    this.height,
    this.radius,
    this.onPressed,
    this.isLoading = false,
  });

  final String? title;
  final Color? color;
  final Widget? child;
  final TextStyle? textStyle;
  final double? width;
  final double? height;
  final double? radius;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: isLoading ? null : onPressed,
      color: color ?? ManagerColors.primaryColor,
      minWidth: width,
      height: height,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius ?? ManagerRadius.r10),
      ),
      child: isLoading
          ? const CircularProgressIndicator()
          : child ??
                Text(
                  title ?? "",
                  style:
                      textStyle ??
                      mediumStyle(color: ManagerColors.buttonsTextColor),
                ),
    );
  }
}
