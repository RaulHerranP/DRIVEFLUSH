import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final ingresos = appState.transactions.where((t) => t.type == 'ingreso').fold(0.0, (s, t) => s + t.amount);
    final gastos = appState.transactions.where((t) => t.type == 'gasto').fold(0.0, (s, t) => s + t.amount);
    final saldo = ingresos - gastos;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              appState.signOut();
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Card(
              child: ListTile(
                title: Text('Ingresos: \$${ingresos.toStringAsFixed(2)}'),
                leading: const Icon(Icons.arrow_downward, color: Colors.green),
              ),
            ),
            Card(
              child: ListTile(
                title: Text('Gastos: \$${gastos.toStringAsFixed(2)}'),
                leading: const Icon(Icons.arrow_upward, color: Colors.red),
              ),
            ),
            Card(
              child: ListTile(
                title: Text('Saldo: \$${saldo.toStringAsFixed(2)}'),
                leading: const Icon(Icons.account_balance, color: Colors.blue),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Agregar ingreso/gasto'),
              onPressed: () => Navigator.pushNamed(context, '/add_transaction'),
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.pie_chart),
              label: const Text('Ver reportes'),
              onPressed: () => Navigator.pushNamed(context, '/report'),
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.wallet),
              label: const Text('Presupuesto'),
              onPressed: () => Navigator.pushNamed(context, '/budget'),
            ),
          ],
        ),
      ),
    );
  }
}