import 'package:flutter/material.dart';
import 'package:todo/core/resources/manager_colors.dart';

TextStyle _getTextStyle({
  Color? color,
  double? size,
  FontWeight? weight,
  TextDecoration? decoration,
}) {
  return TextStyle(
    fontSize: size ?? 16,
    color: color ?? ManagerColors.primaryTextColor,
    decoration: decoration ?? TextDecoration.none,
    fontWeight: weight,
    fontFamily: 'Tajwal',
  );
}

TextStyle regularStyle({
  Color? color,
  double? size,
  TextDecoration? decoration,
}) {
  return _getTextStyle(
    size: size,
    color: color,
    decoration: decoration,
    weight: FontWeight.w400,
  );
}

TextStyle boldStyle({Color? color, double? size, TextDecoration? decoration}) {
  return _getTextStyle(
    size: size,
    color: color,
    decoration: decoration,
    weight: FontWeight.w700,
  );
}

TextStyle mediumStyle({
  Color? color,
  double? size,
  TextDecoration? decoration,
}) {
  return _getTextStyle(
    size: size,
    color: color,
    decoration: decoration,
    weight: FontWeight.w600,
  );
}
