import 'package:flutter/material.dart';
import 'package:todo/core/resources/manager_radius.dart';
import 'package:todo/core/resources/manager_text_style.dart';
import 'package:todo/core/widgets/main_button.dart';
import '../resources/manager_colors.dart';
import '../resources/manager_height.dart';
import '../resources/manager_strings.dart';

Widget customDialog({
  required onPressed,
  required Color color,
  required IconData icon,
  required String message,
}) {
  return Center(
    child: SizedBox(
      height: ManagerHeight.h300,
      child: Dialog(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: ManagerHeight.h70),
            CircleAvatar(
              backgroundColor: color,
              radius: ManagerRadius.r30,
              child: Icon(icon, color: ManagerColors.primaryTextColor),
            ),
            SizedBox(height: ManagerHeight.h20),
            Text(message, style: mediumStyle()),
            SizedBox(height: ManagerHeight.h20),
            MainButton(title: ManagerStrings.done, onPressed: onPressed),
          ],
        ),
      ),
    ),
  );
}
