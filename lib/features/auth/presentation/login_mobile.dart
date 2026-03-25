import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_first_app/app/theme/app_theme.dart';
import 'package:my_first_app/features/auth/providers/auth_provider.dart';

class LoginMobile extends ConsumerStatefulWidget {
  const LoginMobile({super.key});

  @override
  ConsumerState<LoginMobile> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginMobile> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _loading = false;
  String? _error;

  Future<void> _handleLogin() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await ref.read(loginProvider)(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );
      // No naveguem manualment!
      // GoRouter redirigeix automàticament
    } on FirebaseAuthException catch (e) {
      setState(() {
        _error = e.message;
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/login/background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Title RAID CLASS
              Image.asset("assets/login/title.png"),

              Column(
                children: [
                  // Login FORM
                  Center(
                    child: Container(
                      width: double.infinity,
                      height: 400.0,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/login/form_background.png"),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Login', style: AppTextStyles.title1),

                            // EMAIL FORM FIELD
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(horizontal: 40.0),
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                    'assets/login/input_background.png',
                                  ),
                                ),
                              ),
                              child: TextField(
                                controller: _emailController,
                                style: AppTextStyles.inputText,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  icon: Icon(Icons.email),
                                  iconColor: Colors.amber[700],
                                  hint: Text(
                                    "Email",
                                    style: AppTextStyles.inputText,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6.0),

                            // PASSWORD FORM FIELD
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(horizontal: 40.0),
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                    'assets/login/input_background.png',
                                  ),
                                ),
                              ),
                              child: TextField(
                                controller: _passwordController,
                                style: AppTextStyles.inputText,
                                obscureText: true,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  icon: Icon(Icons.lock),
                                  iconColor: Colors.amber[700],
                                  hint: Text(
                                    "Password",
                                    style: AppTextStyles.inputText,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6.0),

                            if (_error != null)
                              Text(
                                _error!,
                                style: const TextStyle(color: Colors.red),
                              ),

                            const SizedBox(height: 6.0),

                            // Login Form Button
                            InkWell(
                              onTap: _loading ? null : _handleLogin,
                              child: Stack(
                                alignment: AlignmentGeometry.center,
                                children: [
                                  Image.asset(
                                    'assets/login/login_button.png',
                                    scale: 2.5,
                                  ),
                                  _loading
                                      ? const CircularProgressIndicator()
                                      : Text(
                                          "Enter",
                                          style: AppTextStyles.buttonText,
                                        ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Social Logins
                  Text("Sign in with", style: AppTextStyles.inputText),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        const SizedBox(width: 10.0),
                        Expanded(
                          child: Image.asset('assets/login/social_google.png'),
                        ),
                        const SizedBox(width: 10.0),
                        Expanded(
                          child: Image.asset('assets/login/social_apple.png'),
                        ),
                        const SizedBox(width: 10.0),
                        Expanded(
                          child: Image.asset(
                            'assets/login/social_facebook.png',
                          ),
                        ),
                        const SizedBox(width: 10.0),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
