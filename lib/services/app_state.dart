// services/app_state.dart
// Gerencia o estado global: usuário logado, plano e gráficos salvos.
// Em produção, substitua SharedPreferences por chamadas à sua API/backend.

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/chart_model.dart';

const int freeChartLimit = 3; // Limite de gráficos para usuário gratuito

class AppState extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isPremium = false;
  String _userName = '';
  List<ChartModel> _charts = [];

  bool get isLoggedIn => _isLoggedIn;
  bool get isPremium => _isPremium;
  String get userName => _userName;
  List<ChartModel> get charts => _charts;
  bool get hasReachedFreeLimit =>
      !_isPremium && _charts.length >= freeChartLimit;

  // ─── AUTENTICAÇÃO ────────────────────────────────────────────────────────────

  /// Login simples. Em produção, chame sua API aqui:
  /// POST /api/auth/login { email, password }
  /// Resposta: { token, isPremium, userName }
  Future<bool> login(String email, String password) async {
    // SIMULAÇÃO — substitua pelo fetch real à sua API
    await Future.delayed(const Duration(milliseconds: 800));

    // Usuário pago de exemplo
    if (email == 'premium@email.com' && password == '123456') {
      _isLoggedIn = true;
      _isPremium = true;
      _userName = 'Usuário Premium';
      await _loadCharts();
      notifyListeners();
      return true;
    }

    // Qualquer outro email/senha = usuário gratuito
    if (email.contains('@') && password.length >= 4) {
      _isLoggedIn = true;
      _isPremium = false;
      _userName = email.split('@')[0];
      await _loadCharts();
      notifyListeners();
      return true;
    }

    return false;
  }

  /// Acesso como visitante (sem cadastro)
  void loginAsGuest() {
    _isLoggedIn = true;
    _isPremium = false;
    _userName = 'Visitante';
    _charts = [];
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _isPremium = false;
    _userName = '';
    _charts = [];
    notifyListeners();
  }

  // ─── GRÁFICOS ────────────────────────────────────────────────────────────────

  Future<void> addChart(ChartModel chart) async {
    _charts.insert(0, chart);
    await _saveCharts();
    notifyListeners();
  }

  Future<void> deleteChart(String id) async {
    _charts.removeWhere((c) => c.id == id);
    await _saveCharts();
    notifyListeners();
  }

  Future<void> _saveCharts() async {
    final prefs = await SharedPreferences.getInstance();
    final data = _charts.map((c) => jsonEncode(c.toJson())).toList();
    await prefs.setStringList('charts_$_userName', data);
  }

  Future<void> _loadCharts() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('charts_$_userName') ?? [];
    _charts = data.map((s) => ChartModel.fromJson(jsonDecode(s))).toList();
  }

  // ─── PAGAMENTO ───────────────────────────────────────────────────────────────

  /// Verifica com seu backend se o pagamento foi confirmado.
  /// Passo a passo para integrar o Stripe:
  ///
  /// 1. Crie uma conta em https://stripe.com
  /// 2. No seu backend (Node/Python/etc), instale o SDK do Stripe
  /// 3. Crie um endpoint POST /api/payment/create-checkout-session
  ///    que retorna uma URL do Stripe Checkout
  /// 4. Abra essa URL no app (url_launcher)
  /// 5. Configure um Webhook no Stripe → POST /api/payment/webhook
  ///    Quando o evento "payment_intent.succeeded" chegar, marque o usuário
  ///    como premium no seu banco de dados
  /// 6. Chame checkPaymentStatus() para confirmar
  Future<void> checkPaymentStatus() async {
    // TODO: substitua pela chamada real:
    // final response = await http.get(Uri.parse('https://sua-api.com/api/user/status'),
    //   headers: {'Authorization': 'Bearer $token'});
    // if (jsonDecode(response.body)['isPremium']) { ... }

    // SIMULAÇÃO de confirmação:
    await Future.delayed(const Duration(seconds: 1));
    _isPremium = true;
    notifyListeners();
  }
}
