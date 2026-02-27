import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class LoginHeaderWidget extends StatelessWidget {
  const LoginHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Welcome \nBack!',
      style: AppTextStyles.displayLarge.copyWith(
        fontSize: 36,
        height: 1.1,
        color: AppColors.black,
      ),
    );
  }
}
