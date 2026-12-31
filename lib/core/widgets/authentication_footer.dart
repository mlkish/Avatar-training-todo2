import 'package:flutter/material.dart';
import 'package:todo/core/resources/manager_colors.dart';
import 'package:todo/core/resources/manager_font_size.dart';
import 'package:todo/core/resources/manager_height.dart';
import 'package:todo/core/resources/manager_text_style.dart';
import 'package:todo/core/resources/manager_width.dart';

class AuthenticationFooter extends StatelessWidget {
  final String title;
  final String text;

  final VoidCallback? onPressed;

  const AuthenticationFooter({
    super.key,
    required this.text,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: ManagerHeight.h20),
        Row(
          children: [
            Text(
              title,
              style: regularStyle(
                size: ManagerFontSize.s15,
                color: ManagerColors.black,
              ),
            ),
            SizedBox(width: ManagerWidth.w4),
            InkWell(
              onTap: onPressed,
              child: Text(text, style: boldStyle(size: ManagerFontSize.s15)),
            ),
          ],
        ),
        SizedBox(height: ManagerHeight.h20),
      ],
    );
  }
}
