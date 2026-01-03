import 'package:cloud_firestore/cloud_firestore.dart';
import 'auth_service.dart';

class PredictionService {
  static final _db = FirebaseFirestore.instance;

  static Future<void> savePrediction({
    required String type,
    required int risk,
    required String label,
    required Map<String, dynamic> inputs,
  }) async {
    final user = AuthService.uid;

    if (user.isEmpty) return;

    await _db.collection('predictions').add({
      'uid': user,
      'userName': AuthService.name,
      'userEmail': AuthService.email,
      'type': type,
      'risk': risk,
      'label': label,
      'inputs': inputs,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// للـ user العادي
  static Stream<QuerySnapshot> userPredictions() {
    return _db
        .collection('predictions')
        .where('uid', isEqualTo: AuthService.uid)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  /// للـ admin
  static Stream<QuerySnapshot> allPredictions() {
    return _db
        .collection('predictions')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }
}

