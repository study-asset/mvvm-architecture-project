import 'package:go_router/go_router.dart';

import 'package:flutter_mvvm_architecture/core/widgets/shell_layout.dart';
import 'package:flutter_mvvm_architecture/features/home/presentation/home_screen.dart';

class Paths {
  static final home = "/home";
}

class AppRouter {
  static final GoRouter config = GoRouter(
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return ShellLayout(child: child);
        },
        routes: [
          GoRoute(
            path: Paths.home,
            builder: (context, state) {
              return const HomeScreen();
            }
          )
        ]
      )
    ]
  );
}