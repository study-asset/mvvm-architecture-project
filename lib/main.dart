import 'package:flutter/material.dart';

import 'core/route/app_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

    @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "MVVM Architecture Project",
      routerConfig: AppRouter.config,
      debugShowCheckedModeBanner: false,
    );
  }
}