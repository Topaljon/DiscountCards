import 'package:discount_cards/app/constant/color_const.dart';
import 'package:flutter/material.dart';

const outlineInputBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(
    Radius.circular(30.0),
  ),
  borderSide: BorderSide(color: Colors.white),
);

final boxShadow = [
  const BoxShadow(
    color: bgColor,
    offset: Offset(
      2.0,
      2.0,
    ),
    blurRadius: 5.0,
    spreadRadius: 0.3,
  ),
  const BoxShadow(
    color: Colors.white,
    offset: Offset(0.0, 0.0),
    blurRadius: 2.0,
    spreadRadius: 2.0,
  ),
];