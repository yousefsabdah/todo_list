import 'package:flutter/material.dart';
import 'package:todo/core/constants/app_icons.dart';
import 'package:todo/core/constants/app_colors.dart';

List<Icon> getIcons() {
  return const [
    Icon(
      IconData(AppIcons.personIcon, fontFamily: 'MaterialIcons'),
      color: AppColors.purple,
    ),
    Icon(
      IconData(AppIcons.worklcon, fontFamily: 'MaterialIcons'),
      color: AppColors.pinck,
    ),
    Icon(
      IconData(AppIcons.movieIcon, fontFamily: 'MaterialIcons'),
      color: AppColors.green,
    ),
    Icon(
      IconData(AppIcons.sporticon, fontFamily: 'MaterialIcons'),
      color: AppColors.yellow,
    ),
    Icon(
      IconData(AppIcons.travelIcon, fontFamily: 'MaterialIcons'),
      color: AppColors.deepPink,
    ),
    Icon(
      IconData(AppIcons.shoplcon, fontFamily: 'MaterialIcons'),
      color: AppColors.lightBlue,
    ),
  ];
}
