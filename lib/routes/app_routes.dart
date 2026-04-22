import 'package:go_router/go_router.dart';

import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/reset_password_screen.dart';

import '../screens/dashboard/dashboard_screen.dart';
import '../screens/notification/notification_screen.dart';
import '../screens/profile/profile_screen.dart';

import '../screens/ticket/ticket_list_screen.dart';
import '../screens/ticket/ticket_detail_screen.dart';
import '../screens/ticket/create_ticket_screen.dart';

import '../models/ticket_model.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/reset-password',
      builder: (context, state) => const ResetPasswordScreen(),
    ),

    GoRoute(
      path: '/dashboard',
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),

    GoRoute(
      path: '/ticket-list',
      builder: (context, state) => const TicketListScreen(),
    ),
    GoRoute(
      path: '/create-ticket',
      builder: (context, state) => const CreateTicketScreen(),
    ),
    GoRoute(
      path: '/ticket-detail',
      builder: (context, state) {
        final ticket = state.extra as TicketModel;
        return TicketDetailScreen(ticket: ticket);
      },
    ),
  ],
);