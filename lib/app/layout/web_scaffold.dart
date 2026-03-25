import 'package:flutter/material.dart';

class WebScaffold extends StatelessWidget {
  final Widget child;

  const WebScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.home),
                label: Text("Home"),
              ),
            ],
            selectedIndex: 0,
          ),
          Expanded(child: child),
        ],
      ),
    );
  }
}
