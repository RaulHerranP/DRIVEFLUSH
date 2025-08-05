import 'dart:convert';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import '../models/transaction.dart';
import '../models/budget.dart';

class GoogleDriveService {
  final GoogleSignInAccount user;

  GoogleDriveService(this.user);

  // Sincronizar transacciones
  Future<bool> uploadTransactions(List<Transaction> txs) async {
    final authHeaders = await user.authHeaders;
    final jsonContent = jsonEncode(txs.map((e) => e.toJson()).toList());

    final fileId = await _findFileId('transacciones.json', authHeaders);
    final url = fileId != null
        ? 'https://www.googleapis.com/upload/drive/v3/files/$fileId?uploadType=media'
        : 'https://www.googleapis.com/upload/drive/v3/files?uploadType=multipart';

    final headers = {
      ...authHeaders,
      'Content-Type': 'application/json',
    };

    final body = fileId != null
        ? jsonContent
        : '''--boundary
Content-Type: application/json; charset=UTF-8

{"name": "transacciones.json", "mimeType": "application/json"}
--boundary
Content-Type: application/json

$jsonContent
--boundary--''';

    final response = await http.post(Uri.parse(url), headers: headers, body: body);
    return response.statusCode == 200 || response.statusCode == 201;
  }

  // Sincronizar presupuesto
  Future<bool> uploadBudget(Budget budget) async {
    final authHeaders = await user.authHeaders;
    final jsonContent = jsonEncode(budget.toJson());

    final fileId = await _findFileId('presupuesto.json', authHeaders);
    final url = fileId != null
        ? 'https://www.googleapis.com/upload/drive/v3/files/$fileId?uploadType=media'
        : 'https://www.googleapis.com/upload/drive/v3/files?uploadType=multipart';

    final headers = {
      ...authHeaders,
      'Content-Type': 'application/json',
    };

    final body = fileId != null
        ? jsonContent
        : '''--boundary
Content-Type: application/json; charset=UTF-8

{"name": "presupuesto.json", "mimeType": "application/json"}
--boundary
Content-Type: application/json

$jsonContent
--boundary--''';

    final response = await http.post(Uri.parse(url), headers: headers, body: body);
    return response.statusCode == 200 || response.statusCode == 201;
  }

  // Descargar presupuesto
  Future<Budget?> downloadBudget() async {
    final authHeaders = await user.authHeaders;
    final fileId = await _findFileId('presupuesto.json', authHeaders);
    if (fileId == null) return null;
    final downloadResponse = await http.get(
      Uri.parse('https://www.googleapis.com/drive/v3/files/$fileId?alt=media'),
      headers: authHeaders,
    );
    if (downloadResponse.statusCode == 200) {
      final json = jsonDecode(downloadResponse.body);
      return Budget.fromJson(json);
    }
    return null;
  }

  // Descargar transacciones (para reportes)
  Future<List<Transaction>> downloadTransactions() async {
    final authHeaders = await user.authHeaders;
    final fileId = await _findFileId('transacciones.json', authHeaders);
    if (fileId == null) return [];
    final downloadResponse = await http.get(
      Uri.parse('https://www.googleapis.com/drive/v3/files/$fileId?alt=media'),
      headers: authHeaders,
    );
    if (downloadResponse.statusCode == 200) {
      final List<dynamic> data = jsonDecode(downloadResponse.body);
      return data.map((e) => Transaction.fromJson(e)).toList();
    }
    return [];
  }

  // Buscar archivo por nombre en Drive
  Future<String?> _findFileId(String filename, Map<String, String> authHeaders) async {
    final searchResponse = await http.get(
      Uri.parse('https://www.googleapis.com/drive/v3/files?q=name="$filename" and trashed=false'),
      headers: authHeaders,
    );
    if (searchResponse.statusCode == 200) {
      final files = jsonDecode(searchResponse.body)['files'] as List;
      if (files.isNotEmpty) {
        return files.first['id'];
      }
    }
    return null;
  }
}