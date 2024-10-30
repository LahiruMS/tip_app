import 'package:flutter/material.dart';
import 'package:tipapp/config/themes/themes.dart';

class TextDivider extends StatelessWidget {
  final String text;
  const TextDivider({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Divider(
            color: AppColors.divider,
            thickness: 1,
            endIndent: 10,
          ),
        ),
        Text(
          text,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        Expanded(
          child: Divider(
            color: AppColors.divider,
            thickness: 1,
            indent: 10,
          ),
        ),
      ],
    );
  }
}
