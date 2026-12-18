import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'core/theme/app_theme.dart';
import 'features/todo/presentation/screens/home_screen.dart';
import 'features/todo/presentation/screens/todo_details_screen.dart';

class TodoApp extends StatefulWidget {
  const TodoApp({super.key});

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  late final GoRouter _router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/todos/:id',
        builder: (context, state) =>
            TodoDetailsScreen(todoId: state.pathParameters['id'] ?? ''),
      ),
    ],
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(theme: AppTheme.light, routerConfig: _router);
  }
}
