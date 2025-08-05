import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_state.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/add_transaction_screen.dart';
import 'screens/budget_screen.dart';
import 'screens/report_screen.dart';
import 'services/auth_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: MaterialApp(
        title: 'Gestión Uber & Personal',
        initialRoute: '/',
        routes: {
          '/': (context) => LoginScreen(authService: authService),
          '/dashboard': (context) => const DashboardScreen(),
          '/add_transaction': (context) => const AddTransactionScreen(),
          '/budget': (context) => const BudgetScreen(),
          '/report': (context) => const ReportScreen(),
        },
      ),
    );
  }
}