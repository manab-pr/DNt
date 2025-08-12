import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../pages/auth/login_page.dart';
import '../pages/auth/signup_page.dart';
import '../services/auth_service.dart';

class AppRouter {
  static GoRouter router(WidgetRef ref) {
    return GoRouter(
      initialLocation: '/',
      redirect: (context, state) {
        final authState = ref.watch(authStateChangesProvider);
        
        return authState.when(
          data: (user) {
            final isAuthRoute = state.matchedLocation == '/login' || state.matchedLocation == '/signup';
            
            if (user == null) {
              return isAuthRoute ? null : '/login';
            } else {
              return isAuthRoute ? '/home' : null;
            }
          },
          loading: () => null,
          error: (_, __) => '/login',
        );
      },
      routes: [
        GoRoute(
          path: '/',
          redirect: (_, __) => '/login',
        ),
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginPage(),
        ),
        GoRoute(
          path: '/signup',
          builder: (context, state) => const SignUpPage(),
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: '/onboarding',
          builder: (context, state) => const OnboardingPage(),
        ),
      ],
    );
  }
}

// Temporary home page
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DNT Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              // Add sign out logic here
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('Welcome to DNT!'),
      ),
    );
  }
}

// Temporary onboarding page
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome'),
      ),
      body: const Center(
        child: Text('Onboarding will be implemented here'),
      ),
    );
  }
}