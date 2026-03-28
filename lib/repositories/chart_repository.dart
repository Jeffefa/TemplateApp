// repositories/chart_repository.dart
//
// Responsabilidade: CRUD dos gráficos na sub-coleção
// Firestore: users/{uid}/charts/{chartId}

import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/chart_model.dart';

class ChartRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Referência à sub-coleção de gráficos do usuário
  CollectionReference<Map<String, dynamic>> _chartsCol(String uid) =>
      _db.collection('users').doc(uid).collection('charts');

  // ── Criar ────────────────────────────────────────────────────────────────
  Future<void> create(String uid, ChartModel chart) =>
      _chartsCol(uid).doc(chart.id).set(chart.toJson());

  // ── Listar (stream em tempo real) ────────────────────────────────────────
  Stream<List<ChartModel>> watchAll(String uid) =>
      _chartsCol(uid)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snap) => snap.docs
              .map((d) => ChartModel.fromJson({...d.data(), 'id': d.id}))
              .toList());

  // ── Deletar ───────────────────────────────────────────────────────────────
  Future<void> delete(String uid, String chartId) =>
      _chartsCol(uid).doc(chartId).delete();

  // ── Contar (para verificar limite gratuito) ───────────────────────────────
  Future<int> count(String uid) async {
    final snap = await _chartsCol(uid).count().get();
    return snap.count ?? 0;
  }
}
