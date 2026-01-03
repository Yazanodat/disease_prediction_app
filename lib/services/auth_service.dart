import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  static final _auth = FirebaseAuth.instance;
  static final _db = FirebaseFirestore.instance;

  static bool get isLoggedIn => _auth.currentUser != null;
  static String get uid => _auth.currentUser!.uid;

  // 🔐 LOGIN
  static Future<String?> loginFirebase({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // 🆕 SIGNUP
  static Future<String?> signupFirebase({
    required String fullName,
    required String email,
    required String password,
    String role = 'user',
  }) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await _db.collection('users').doc(cred.user!.uid).set({
        'name': fullName,
        'email': email,
        'role': role,
        'createdAt': DateTime.now(),
      });

      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  static Future<void> logout() async {
    await _auth.signOut();
  }
}
