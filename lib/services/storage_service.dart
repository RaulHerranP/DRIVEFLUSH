import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction.dart';
import '../models/budget.dart';

class StorageService {
  static const _txKey = 'transactions';
  static const _budgetKey = 'budget';

  Future<void> saveTransaction(Transaction tx) async {
    final prefs = await SharedPreferences.getInstance();
    final txList = await loadTransactions();
    txList.add(tx);
    final jsonList = txList.map((e) => e.toJson()).toList();
    await prefs.setString(_txKey, jsonEncode(jsonList));
  }

  Future<List<Transaction>> loadTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_txKey);
    if (jsonStr == null) return [];
    final List<dynamic> data = jsonDecode(jsonStr);
    return data.map((e) => Transaction.fromJson(e)).toList();
  }

  Future<void> saveBudget(Budget budget) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_budgetKey, jsonEncode(budget.toJson()));
  }

  Future<Budget?> loadBudget() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_budgetKey);
    if (jsonStr == null) return null;
    return Budget.fromJson(jsonDecode(jsonStr));
  }

  // Stub para sincronizar con Google Drive
  Future<void> syncTransactionsToDrive(List<Transaction> txs) async {
    // Aquí implementarás la lógica de Drive
    // Ejemplo: serializar txs y subir un archivo .json a Drive
  }
}