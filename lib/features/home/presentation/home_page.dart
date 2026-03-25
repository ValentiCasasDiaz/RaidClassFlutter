import 'package:flutter/material.dart';
import 'package:my_first_app/core/responsive/responsive_layout.dart';
import 'package:my_first_app/features/home/presentation/home_mobile.dart';
import 'package:my_first_app/features/home/presentation/home_web.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(mobile: HomeMobile(), web: HomeWeb());
  }
}
