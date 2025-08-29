import 'package:flutter/material.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';

void buildLoadingIndicator(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) =>
        Center(child: CircularProgressIndicator(color: AppColors.green37)),
  );
}
