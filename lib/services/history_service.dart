import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/prediction_entry.dart';
import 'auth_service.dart';

class HistoryService {
  static final _db = FirebaseFirestore.instance;

  static Future<void> add(PredictionEntry entry) async {
    await _db
        .collection('users')
        .doc(AuthService.uid)
        .collection('predictions')
        .add(entry.toJson());
  }

  static Future<List<PredictionEntry>> getAll() async {
    final snap = await _db
        .collection('users')
        .doc(AuthService.uid)
        .collection('predictions')
        .orderBy('date', descending: true)
        .get();

    return snap.docs.map((d) => PredictionEntry.fromJson(d.data())).toList();
  }
}
