import 'package:mohe_center/config/router_listenable.dart';
import 'package:mohe_center/providers/auth_state_provider.dart';
import 'package:mohe_center/screens/login_screen.dart';
import 'package:mohe_center/screens/records_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:go_router/go_router.dart';

part 'router.g.dart';

@riverpod
GoRouter router(Ref ref) {
  final listenable = RouterListenable(ref);
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const RecordsScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    ],
    refreshListenable: listenable,
    redirect: (context, state) {
      final authState = ref.read(authStateProvider);
      final isLoggedIn = authState != null;
      final isLoggingIn = state.matchedLocation == '/login';

      if (!isLoggedIn && !isLoggingIn) {
        return '/login';
      } else if (isLoggedIn && isLoggingIn) {
        return '/';
      }
      return null;
    },
  );
}
