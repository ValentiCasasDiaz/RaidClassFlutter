import 'package:flutter/material.dart';

// Classe que ens serveix per seleccionar segons el tamany si l'aplicació
// és Web o Mòbil

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget web;

  const ResponsiveLayout({super.key, required this.mobile, required this.web});

  static bool isWeb(BuildContext context) =>
      MediaQuery.of(context).size.width > 800;

  @override
  Widget build(BuildContext context) {
    if (isWeb(context)) {
      return web;
    } else {
      return mobile;
    }
  }
}
