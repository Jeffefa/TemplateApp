// controllers/auth_controller.dart
//
// Responsabilidade: lógica de autenticação entre a UI e o AuthRepository.
// Gerencia estado de loading, erros e usuário atual.
// As telas só interagem com este controller — nunca com Firebase diretamente.

import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../repositories/auth_repository.dart';

enum AuthStatus { idle, loading, authenticated, unauthenticated, error }

class AuthController extends ChangeNotifier {
  final AuthRepository _repo = AuthRepository();

  AuthStatus _status = AuthStatus.idle;
  UserModel? _user;
  String? _errorMessage;

  AuthStatus get status => _status;
  UserModel? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;
  bool get isPremium => _user?.isPremium ?? false;
  String get displayName => _user?.name ?? 'Visitante';

  // ── Login ─────────────────────────────────────────────────────────────────
  Future<bool> login(String email, String password) async {
    _setLoading();
    try {
      _user = await _repo.signIn(email.trim(), password.trim());
      _status = AuthStatus.authenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _setError(_friendlyError(e));
      return false;
    }
  }

  // ── Cadastro ──────────────────────────────────────────────────────────────
  Future<bool> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    _setLoading();
    try {
      _user = await _repo.signUp(email: email, password: password, name: name);
      _status = AuthStatus.authenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _setError(_friendlyError(e));
      return false;
    }
  }

  // ── Acesso como visitante (sem Firebase) ──────────────────────────────────
  void loginAsGuest() {
    _user = null; // visitante não tem UserModel
    _status = AuthStatus.authenticated;
    notifyListeners();
  }

  // ── Logout ────────────────────────────────────────────────────────────────
  Future<void> logout() async {
    await _repo.signOut();
    _user = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }

  // ── Atualiza premium localmente após pagamento confirmado ─────────────────
  Future<void> confirmPremium() async {
    if (_user == null) return;
    await _repo.setPremium(_user!.uid, value: true);
    _user = _user!.copyWith(isPremium: true);
    notifyListeners();
  }

  // ── Recuperação de senha ──────────────────────────────────────────────────
  Future<bool> sendPasswordReset(String email) async {
    _setLoading();
    try {
      await _repo.sendPasswordReset(email.trim());
      _status = AuthStatus.idle;
      notifyListeners();
      return true;
    } catch (e) {
      _setError(_friendlyError(e));
      return false;
    }
  }

  // ── Helpers privados ──────────────────────────────────────────────────────
  void _setLoading() {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();
  }

  void _setError(String msg) {
    _status = AuthStatus.error;
    _errorMessage = msg;
    notifyListeners();
  }

  String _friendlyError(Object e) {
    final msg = e.toString();
    if (msg.contains('user-not-found')) return 'Usuário não encontrado.';
    if (msg.contains('wrong-password')) return 'Senha incorreta.';
    if (msg.contains('email-already-in-use')) return 'Email já cadastrado.';
    if (msg.contains('weak-password')) return 'Senha muito fraca (mín. 6 caracteres).';
    if (msg.contains('invalid-email')) return 'Email inválido.';
    if (msg.contains('network-request-failed')) return 'Sem conexão com a internet.';
    return 'Erro inesperado. Tente novamente.';
  }
}
