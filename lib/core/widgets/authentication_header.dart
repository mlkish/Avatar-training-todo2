import 'package:flutter/material.dart';
import 'package:todo/core/resources/manager_font_size.dart';
import 'package:todo/core/resources/manager_height.dart';
import 'package:todo/core/resources/manager_images.dart';
import 'package:todo/core/resources/manager_strings.dart';
import 'package:todo/core/resources/manager_text_style.dart';
import 'package:todo/core/resources/manager_width.dart';

class AuthenticationHeader extends StatelessWidget {
  final String title;
  const AuthenticationHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SizedBox(height: ManagerHeight.h60),
          Image.asset(ManagerImages.logo, width: ManagerWidth.w250),

          SizedBox(height: ManagerHeight.h10),
          Text(
            ManagerStrings.login,
            style: boldStyle(size: ManagerFontSize.s19),
          ),
          SizedBox(height: ManagerHeight.h40),
        ],
      ),
    );
  }
}
