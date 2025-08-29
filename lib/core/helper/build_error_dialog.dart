import 'package:flutter/material.dart';
import 'package:tharwat_fruits_hub/core/helper/navigation.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';

 void buildErrorDialod(BuildContext context, String error) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      icon: Icon(Icons.error, color: Colors.red, size: 32),
      title: Text('خطأ '),
      content: Text(error, style: TextStyles.font15Green37Medium),
      actions: [
        TextButton(
          onPressed: () => context.pop(),
          child: Text('تم', style: TextStyles.font14BlackSemiBold),
        ),
      ],
    ),
  );
}
