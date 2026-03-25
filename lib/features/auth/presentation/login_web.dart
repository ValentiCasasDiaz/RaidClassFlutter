import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_first_app/app/theme/app_theme.dart';
import 'package:my_first_app/features/auth/providers/auth_provider.dart';

class LoginWeb extends ConsumerStatefulWidget {
  const LoginWeb({super.key});

  @override
  ConsumerState<LoginWeb> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginWeb> {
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
            children: [
              // Title RAID CLASS
              Image.asset("assets/login/title.png"),

              // Login FORM
              Center(
                child: Container(
                  width: 350,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/login/form_background.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 8.0),
                        Text('WEB', style: AppTextStyles.title1),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.0),
                            border: BoxBorder.all(
                              style: BorderStyle.solid,
                              color: Colors.white70,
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
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.0),
                            border: BoxBorder.all(
                              style: BorderStyle.solid,
                              color: Colors.white70,
                            ),
                          ),
                          child: TextField(
                            controller: _passwordController,
                            style: AppTextStyles.inputText,
                            obscureText: true,
                            decoration: InputDecoration(
                              icon: Icon(Icons.lock),
                              iconColor: Colors.amber[700],
                              hint: Text(
                                "Password",
                                style: AppTextStyles.inputText,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        if (_error != null)
                          Text(
                            _error!,
                            style: const TextStyle(color: Colors.red),
                          ),

                        const SizedBox(height: 16),

                        // Login Form Button
                        InkWell(
                          onTap: _loading ? null : _handleLogin,
                          child: Stack(
                            alignment: AlignmentGeometry.center,
                            children: [
                              Image.asset('assets/login/login_button.png'),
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
                      child: Image.asset('assets/login/social_facebook.png'),
                    ),
                    const SizedBox(width: 10.0),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
