import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/prediction_entry.dart';

class HistoryService {
  static const _kHistory = 'prediction_history';

  static Future<List<PredictionEntry>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kHistory);
    if (raw == null || raw.isEmpty) return [];
    final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    return list.map(PredictionEntry.fromJson).toList();
  }

  static Future<void> add(PredictionEntry entry) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getAll();
    current.insert(0, entry);
    final raw = jsonEncode(current.map((e) => e.toJson()).toList());
    await prefs.setString(_kHistory, raw);
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kHistory);
  }
}
