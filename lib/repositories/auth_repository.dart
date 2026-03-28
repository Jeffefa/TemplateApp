// repositories/auth_repository.dart
//
// Responsabilidade: toda comunicação com Firebase Auth e o documento
// do usuário no Firestore. Controllers chamam este arquivo; telas não.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Referência ao documento do usuário logado
  DocumentReference<Map<String, dynamic>> _userDoc(String uid) =>
      _db.collection('users').doc(uid);

  // ── Stream de estado de autenticação ────────────────────────────────────
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // ── Login com email e senha ──────────────────────────────────────────────
  Future<UserModel> signIn(String email, String password) async {
    final cred = await _auth.signInWithEmailAndPassword(
        email: email, password: password);
    return _fetchUserModel(cred.user!.uid);
  }

  // ── Cadastro ─────────────────────────────────────────────────────────────
  Future<UserModel> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
        email: email, password: password);

    final user = UserModel(
      uid: cred.user!.uid,
      email: email,
      name: name,
      isPremium: false,
      createdAt: DateTime.now(),
    );

    // Cria documento no Firestore
    await _userDoc(user.uid).set(user.toFirestore());
    return user;
  }

  // ── Logout ────────────────────────────────────────────────────────────────
  Future<void> signOut() => _auth.signOut();

  // ── Busca dados do usuário no Firestore ──────────────────────────────────
  Future<UserModel> _fetchUserModel(String uid) async {
    final snap = await _userDoc(uid).get();
    if (!snap.exists) throw Exception('Usuário não encontrado no Firestore.');
    return UserModel.fromFirestore(snap);
  }

  // ── Atualiza status premium (chamado após confirmação de pagamento) ───────
  Future<void> setPremium(String uid, {required bool value}) =>
      _userDoc(uid).update({'isPremium': value});

  // ── Recuperação de senha ─────────────────────────────────────────────────
  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email);
}
