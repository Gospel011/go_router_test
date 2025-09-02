import 'package:flutter/material.dart';
import 'package:go_router_test/go_router_config.dart';
import 'package:go_router_test/home.dart';
import 'package:go_router_test/profile.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static final router = GoRouterConfig.router();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Go Router test',
      // debugShowMaterialGrid: true,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      // home: Home(),
    );
  }
}
