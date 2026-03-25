import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_first_app/app/router/app_router.dart';
import 'package:my_first_app/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ProviderScope(child: MyFirstApp()));
}

// ConsumerWidget --> Es fa servir pels Providers
class MyFirstApp extends ConsumerWidget {
  const MyFirstApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      routerConfig: ref.watch(AppRouter.routerProvider),
      debugShowCheckedModeBanner: false,
    );
  }
}
