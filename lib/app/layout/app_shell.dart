import 'package:flutter/material.dart';
import 'package:my_first_app/core/responsive/responsive_layout.dart';
import 'mobile_scaffold.dart';
import 'web_scaffold.dart';

// Classe Shell que ens serveix per triar l'Scaffold segons la plataforma,
// en aquest cas de Web o de Mòbil

class AppShell extends StatelessWidget {
  final Widget child;

  const AppShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: MobileScaffold(child: child),
      web: WebScaffold(child: child),
    );
  }
}
