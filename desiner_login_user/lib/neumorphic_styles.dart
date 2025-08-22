import 'package:flutter/material.dart';

// لوحة الألوان
const Color kBackgroundColor = Color(0xFF292D32);
const Color kPrimaryColor = Color(0xFF4EE3AA);
const Color kDarkShadowColor = Color(0xFF202326);
const Color kLightShadowColor = Color(0xFF32363B);

// الظلال للزر المرتفع (Raised)
const List<BoxShadow> kRaisedNeumorphicShadow = [
  BoxShadow(
    color: kDarkShadowColor,
    offset: Offset(5, 5),
    blurRadius: 10,
    spreadRadius: 1,
  ),
  BoxShadow(
    color: kLightShadowColor,
    offset: Offset(-5, -5),
    blurRadius: 10,
    spreadRadius: 1,
  ),
];

// الظلال لحقل الإدخال المضغوط (Inset)
const List<BoxShadow> kInsetNeumorphicShadow = [
  BoxShadow(
    color: kLightShadowColor,
    offset: Offset(5, 5),
    blurRadius: 10,
    spreadRadius: 1,
  ),
  BoxShadow(
    color: kDarkShadowColor,
    offset: Offset(-5, -5),
    blurRadius: 10,
    spreadRadius: 1,
  ),
];
