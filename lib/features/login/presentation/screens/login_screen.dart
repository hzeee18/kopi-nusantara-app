import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../controllers/login_providers.dart';
import '../controllers/login_state.dart';
import '../widgets/login_actions_widget.dart';
import '../widgets/login_form_widget.dart';
import '../widgets/login_header_widget.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    final emailValue = ref.read(emailInputProvider);
    final passwordValue = ref.read(passwordInputProvider);

    emailController = TextEditingController(text: emailValue);
    passwordController = TextEditingController(text: passwordValue);

    emailController.addListener(() {
      ref.read(emailInputProvider.notifier).state = emailController.text;
      _clearErrorIfNeeded();
    });

    passwordController.addListener(() {
      ref.read(passwordInputProvider.notifier).state = passwordController.text;
      _clearErrorIfNeeded();
    });
  }

  void _clearErrorIfNeeded() {
    final state = ref.read(loginControllerProvider);
    final shouldClear = state.maybeWhen(
      error: (_, __) => true,
      invalidInput: (_, __) => true,
      orElse: () => false,
    );
    if (shouldClear) {
      ref.read(loginControllerProvider.notifier).reset();
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginControllerProvider);

    ref.listen<LoginState>(loginControllerProvider, (previous, next) {
      next.when(
        initial: () {},
        validating: () {},
        invalidInput: (emailError, passwordError) {
          if (emailError != null || passwordError != null) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(emailError ?? passwordError ?? 'Input tidak valid'),
                backgroundColor: Colors.orange,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            );
          }
        },
        submitting: () {},
        success: (user) {
          emailController.clear();
          passwordController.clear();
          ref.read(emailInputProvider.notifier).state = '';
          ref.read(passwordInputProvider.notifier).state = '';
          context.go('/home');
        },
        error: (message, errorType) {
          Color backgroundColor = Colors.red;
          IconData icon = Icons.error_outline;

          if (errorType == 'ACCOUNT_LOCKED') {
            backgroundColor = Colors.red.shade700;
            icon = Icons.lock_outline;
          } else if (errorType == 'UNVERIFIED') {
            backgroundColor = Colors.orange;
            icon = Icons.email_outlined;
          } else if (errorType == 'INVALID_CREDENTIALS') {
            backgroundColor = Colors.red.shade400;
            icon = Icons.warning_amber_outlined;
          }

          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  Icon(icon, color: Colors.white),
                  const SizedBox(width: 12),
                  Expanded(child: Text(message)),
                ],
              ),
              backgroundColor: backgroundColor,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 5),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          );
        },
      );
    });

    final isLoading = loginState.maybeWhen(
      validating: () => true,
      submitting: () => true,
      orElse: () => false,
    );

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/bg_login.png', fit: BoxFit.cover),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const LoginHeaderWidget(),
                            const SizedBox(height: 30),
                            LoginFormWidget(
                              emailController: emailController,
                              passwordController: passwordController,
                              isLoading: isLoading,
                            ),
                            const SizedBox(height: 32),
                            LoginActionsWidget(
                              isLoading: isLoading,
                              onLoginPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  ref.read(loginControllerProvider.notifier).login(
                                        email: emailController.text.trim(),
                                        password: passwordController.text,
                                      );
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}