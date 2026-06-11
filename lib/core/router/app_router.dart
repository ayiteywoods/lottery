import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/otp_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/games/presentation/game_play_screen.dart';
import '../../features/games/presentation/games_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/profile/presentation/kyc_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/profile/presentation/settings_screen.dart';
import '../../features/results/presentation/results_screen.dart';
import '../../features/shell/presentation/main_shell.dart';
import '../../features/splash/presentation/splash_screen.dart';
import '../../features/support/presentation/support_screen.dart';
import '../../features/tickets/presentation/ticket_detail_screen.dart';
import '../../features/tickets/presentation/tickets_screen.dart';
import '../../features/wallet/presentation/deposit_screen.dart';
import '../../features/wallet/presentation/wallet_screen.dart';
import '../../features/wallet/presentation/withdraw_screen.dart';
import 'app_routes.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

GoRouter createAppRouter() {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.otp,
        builder: (context, state) => const OtpScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: DashboardScreen(),
            ),
            routes: [
              GoRoute(
                path: 'games',
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: GamesScreen(),
                ),
                routes: [
                  GoRoute(
                    path: 'play/:gameId',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => GamePlayScreen(
                      gameId: state.pathParameters['gameId']!,
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: 'tickets',
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: TicketsScreen(),
                ),
                routes: [
                  GoRoute(
                    path: ':ticketId',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => TicketDetailScreen(
                      ticketId: state.pathParameters['ticketId']!,
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: 'wallet',
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: WalletScreen(),
                ),
                routes: [
                  GoRoute(
                    path: 'deposit',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const DepositScreen(),
                  ),
                  GoRoute(
                    path: 'withdraw',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const WithdrawScreen(),
                  ),
                ],
              ),
              GoRoute(
                path: 'results',
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: ResultsScreen(),
                ),
              ),
              GoRoute(
                path: 'profile',
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: ProfileScreen(),
                ),
                routes: [
                  GoRoute(
                    path: 'settings',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const SettingsScreen(),
                  ),
                  GoRoute(
                    path: 'kyc',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const KycScreen(),
                  ),
                ],
              ),
              GoRoute(
                path: 'support',
                parentNavigatorKey: _rootNavigatorKey,
                builder: (context, state) => const SupportScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
