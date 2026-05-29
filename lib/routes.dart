import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/chat/ai_chat_screen.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/insights/insights_screen.dart';
import 'screens/onboarding/step1_personal_info.dart';
import 'screens/onboarding/step2_health_goals.dart';
import 'screens/onboarding/step3_health_overview.dart';
import 'screens/onboarding/step4_lifestyle.dart';
import 'screens/onboarding/step5_review_finish.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/risk_score/pmos_risk_score_screen.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/welcome/welcome_screen.dart';
import 'widgets/main_shell.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

GoRouter createRouter() {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/onboarding/1',
        builder: (context, state) => const Step1PersonalInfo(),
      ),
      GoRoute(
        path: '/onboarding/2',
        builder: (context, state) => const Step2HealthGoals(),
      ),
      GoRoute(
        path: '/onboarding/3',
        builder: (context, state) => const Step3HealthOverview(),
      ),
      GoRoute(
        path: '/onboarding/4',
        builder: (context, state) => const Step4Lifestyle(),
      ),
      GoRoute(
        path: '/onboarding/5',
        builder: (context, state) => const Step5ReviewFinish(),
      ),
      GoRoute(
        path: '/risk-score',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const PmosRiskScoreScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          final location = state.uri.path;
          var index = 0;
          if (location.startsWith('/chat')) {
            index = 1;
          } else if (location.startsWith('/insights')) {
            index = 2;
          } else if (location.startsWith('/profile')) {
            index = 3;
          }
          return MainShell(currentIndex: index, child: child);
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/chat',
            builder: (context, state) => const AiChatScreen(),
          ),
          GoRoute(
            path: '/insights',
            builder: (context, state) => const InsightsScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
    ],
  );
}
