import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:nook/config.dart';
import 'package:nook/theme.dart';
import 'package:nook/screens/home_screen.dart';
import 'package:nook/screens/login_screen.dart';
import 'package:nook/screens/profile_screen.dart';
import 'package:nook/screens/shell.dart';
import 'package:nook/screens/write_screen.dart';

class NookApp extends ConsumerWidget {
  const NookApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(title: 'Nook', debugShowCheckedModeBanner: false, theme: nookTheme(), routerConfig: ref.watch(routerProvider));
  }
}
class AuthRefresh extends ChangeNotifier {
  AuthRefresh() { if (supabaseConfigured) { Supabase.instance.client.auth.onAuthStateChange.listen((_) => notifyListeners()); } }
  bool get signedIn => supabaseConfigured && Supabase.instance.client.auth.currentUser != null;
}
final authRefreshProvider = ChangeNotifierProvider((ref) => AuthRefresh());
final routerProvider = Provider<GoRouter>((ref) {
  final auth = ref.read(authRefreshProvider);
  return GoRouter(
    initialLocation: '/home', refreshListenable: auth,
    redirect: (c, s) {
      if (!supabaseConfigured) return null;
      final loggingIn = s.matchedLocation == '/login';
      if (!auth.signedIn && !loggingIn) return '/login';
      if (auth.signedIn && loggingIn) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (c, s) => const LoginScreen()),
      StatefulShellRoute.indexedStack(
        builder: (c, s, shell) => AppShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(routes: [GoRoute(path: '/home', builder: (c, s) => const HomeScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/write', builder: (c, s) => const WriteScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/profile', builder: (c, s) => const ProfileScreen())]),
        ],
      ),
    ],
  );
});
