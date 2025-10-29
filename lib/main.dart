import 'dart:async';
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_signup_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/event_detail_screen.dart';
import 'screens/live_stream_screen.dart';
import 'screens/networking_lounge_screen.dart';
import 'screens/agenda_screen.dart';
import 'screens/tickets_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const VirtualEventApp());
}

class VirtualEventApp extends StatelessWidget {
  const VirtualEventApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Virtual Event Platform',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/login': (_) => const LoginSignupScreen(),
        '/register': (_) => const RegisterScreen(),
        '/home': (_) => const HomeScreen(),
        '/live': (_) => const LiveStreamScreen(),
        '/networking': (_) => const NetworkingLoungeScreen(),
        '/agenda': (_) => const AgendaScreen(),
        '/tickets': (_) => const TicketsScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/eventDetail': (_) => const EventDetailScreen(),
      },
    );
  }
}
