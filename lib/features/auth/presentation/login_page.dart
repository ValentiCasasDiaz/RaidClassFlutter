import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_first_app/core/responsive/responsive_layout.dart';
import 'package:my_first_app/features/auth/presentation/login_mobile.dart';
import 'package:my_first_app/features/auth/presentation/login_web.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(mobile: LoginMobile(), web: LoginWeb());
  }
}
