// controllers/chart_controller.dart
//
// Responsabilidade: orquestrar criação, listagem e exclusão de gráficos,
// respeitando o limite do plano gratuito.

import 'package:flutter/material.dart';
import '../models/chart_model.dart';
import '../repositories/chart_repository.dart';

const int kFreeChartLimit = 3;

class ChartController extends ChangeNotifier {
  final ChartRepository _repo = ChartRepository();

  List<ChartModel> _charts = [];
  bool _loading = false;
  String? _error;

  List<ChartModel> get charts => _charts;
  bool get loading => _loading;
  String? get error => _error;

  bool hasReachedLimit(bool isPremium) =>
      !isPremium && _charts.length >= kFreeChartLimit;

  // ── Escuta gráficos em tempo real do Firestore ────────────────────────────
  void watchCharts(String uid) {
    _repo.watchAll(uid).listen((list) {
      _charts = list;
      notifyListeners();
    });
  }

  // ── Criar novo gráfico ────────────────────────────────────────────────────
  Future<bool> addChart({
    required String uid,
    required bool isPremium,
    required ChartModel chart,
  }) async {
    if (hasReachedLimit(isPremium)) return false; // bloqueia na camada de lógica
    _loading = true;
    notifyListeners();
    try {
      await _repo.create(uid, chart);
      return true;
    } catch (e) {
      _error = 'Erro ao salvar gráfico.';
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  // ── Deletar gráfico ───────────────────────────────────────────────────────
  Future<void> deleteChart(String uid, String chartId) async {
    await _repo.delete(uid, chartId);
    // O stream watchAll atualiza _charts automaticamente
  }
}
