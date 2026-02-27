import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/ui/inputs/app_text_field.dart';
import '../../domain/validators/email_validator.dart';
import '../../domain/validators/password_validator.dart';
import '../controllers/login_providers.dart';

class LoginFormWidget extends ConsumerWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isLoading;

  const LoginFormWidget({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final obscurePassword = ref.watch(passwordVisibilityProvider);

    return Column(
      children: [
        AppTextField(
          controller: emailController,
          label: 'Email',
          keyboardType: TextInputType.emailAddress,
          enabled: !isLoading,
          validator: EmailValidator.validate,
        ),
        const SizedBox(height: 24),
        AppTextField(
          controller: passwordController,
          label: 'Password',
          obscureText: obscurePassword,
          enabled: !isLoading,
          suffixIcon: IconButton(
            icon: Icon(
              obscurePassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              color: AppColors.grey500,
            ),
            onPressed: () {
              ref.read(passwordVisibilityProvider.notifier).state =
                  !obscurePassword;
            },
          ),
          validator: PasswordValidator.validate,
        ),
      ],
    );
  }
}
