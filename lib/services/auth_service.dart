// lib/services/auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;
  final _db   = FirebaseFirestore.instance;

  // ── Current user stream ───────────────────────────────────
  Stream<User?> get userStream => _auth.authStateChanges();
  User? get currentUser       => _auth.currentUser;

  // ── Register ──────────────────────────────────────────────
  Future<UserModel?> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      // Update display name
      await cred.user!.updateDisplayName(name);

      // Save user profile to Firestore
      final userModel = UserModel(
        uid:   cred.user!.uid,
        name:  name.trim(),
        email: email.trim(),
        phone: phone.trim(),
      );
      await _db
          .collection('users')
          .doc(cred.user!.uid)
          .set(userModel.toMap());

      return userModel;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthError(e);
    }
  }

  // ── Login ─────────────────────────────────────────────────
  Future<UserModel?> login({
    required String email,
    required String password,
  }) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      // Fetch user profile from Firestore
      return await getUserProfile(cred.user!.uid);
    } on FirebaseAuthException catch (e) {
      throw _handleAuthError(e);
    }
  }

  // ── Logout ────────────────────────────────────────────────
  Future<void> logout() async => _auth.signOut();

  // ── Get user profile from Firestore ──────────────────────
  Future<UserModel?> getUserProfile(String uid) async {
    try {
      final doc = await _db.collection('users').doc(uid).get();
      if (doc.exists && doc.data() != null) {
        return UserModel.fromMap(doc.data()!);
      }
      return null;
    } catch (_) { return null; }
  }

  // ── Update user profile ───────────────────────────────────
  Future<void> updateProfile(UserModel user) async {
    await _db
        .collection('users')
        .doc(user.uid)
        .update(user.toMap());
    await _auth.currentUser?.updateDisplayName(user.name);
  }

  // ── Reset password ────────────────────────────────────────
  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  // ── Friendly error messages ───────────────────────────────
  String _handleAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':      return 'No account found with this email.';
      case 'wrong-password':      return 'Incorrect password. Please try again.';
      case 'email-already-in-use': return 'An account with this email already exists.';
      case 'weak-password':       return 'Password must be at least 6 characters.';
      case 'invalid-email':       return 'Please enter a valid email address.';
      case 'user-disabled':       return 'This account has been disabled.';
      case 'too-many-requests':   return 'Too many attempts. Please try again later.';
      default:                    return e.message ?? 'Authentication failed.';
    }
  }
}
