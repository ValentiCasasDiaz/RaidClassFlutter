import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:my_first_app/app/layout/app_shell.dart';
import 'package:my_first_app/app/router/routes.dart';
import 'package:my_first_app/features/auth/presentation/login_page.dart';
import 'package:my_first_app/features/home/presentation/home_page.dart';
import 'package:my_first_app/features/auth/providers/auth_provider.dart';

// Classe AppRouter que fa servir go_router per gestionar les rutes i
// la navegació de l'aplicació

class AppRouter {
  static final routerProvider = Provider((ref) {
    final authState = ref.watch(authStateProvider);

    return GoRouter(
      redirect: (context, state) {
        final loggedIn = authState.asData?.value != null;

        final loggingIn = state.uri.path == AppRoutes.loginPage;

        if (!loggedIn && !loggingIn) {
          return AppRoutes.loginPage;
        }

        // Si està logejat entra a home page directament
        if (loggedIn && loggingIn) {
          return AppRoutes.homePage;
        }

        return null;
      },
      routes: [
        GoRoute(
          path: AppRoutes.loginPage,
          name: 'login',
          builder: (context, state) => const LoginPage(),
        ),
        ShellRoute(
          builder: (context, state, child) => AppShell(child: child),
          routes: [
            GoRoute(
              path: AppRoutes.homePage,
              name: 'home',
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
      ],
    );
  });
}
