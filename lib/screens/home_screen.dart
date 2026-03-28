// screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/chart_model.dart';
import '../services/app_state.dart';
import '../services/app_theme.dart';
import 'chart_screen.dart';
import 'payment_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _titleCtrl = TextEditingController();
  final List<_EntryRow> _rows = [_EntryRow()];
  final _uuid = const Uuid();

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  void _addRow() => setState(() => _rows.add(_EntryRow()));

  void _clearForm() {
    setState(() {
      _titleCtrl.clear();
      _rows.clear();
      _rows.add(_EntryRow());
    });
  }

  Future<void> _submit() async {
    final state = context.read<AppState>();

    // Verifica limite gratuito ANTES de submeter
    if (state.hasReachedFreeLimit) {
      _showPaywall();
      return;
    }

    final title = _titleCtrl.text.trim();
    if (title.isEmpty) {
      _showError('Adicione um título ao gráfico.');
      return;
    }

    final entries = _rows
        .where((r) => r.labelCtrl.text.isNotEmpty && r.valueCtrl.text.isNotEmpty)
        .map((r) => ChartEntry(
              label: r.labelCtrl.text.trim(),
              value: double.tryParse(r.valueCtrl.text.trim()) ?? 0,
            ))
        .toList();

    if (entries.isEmpty) {
      _showError('Preencha ao menos um par X / Y.');
      return;
    }

    final chart = ChartModel(
      id: _uuid.v4(),
      title: title,
      entries: entries,
      createdAt: DateTime.now(),
    );

    await state.addChart(chart);
    _clearForm();

    if (!mounted) return;
    // Abre o gráfico recém-criado
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => ChartScreen(chart: chart)));
  }

  void _showPaywall() {
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => const PaymentScreen()));
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.redAccent));
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppTheme.accent,
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Text('CHARTAPP',
                  style: TextStyle(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w900,
                      fontSize: 11,
                      letterSpacing: 2)),
            ),
            const SizedBox(width: 12),
            Text('Olá, ${state.userName}',
                style: const TextStyle(
                    color: AppTheme.textSecondary, fontSize: 13)),
          ],
        ),
        actions: [
          if (state.isPremium)
            Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.accent.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.accent.withOpacity(0.5)),
              ),
              child: const Text('★ PREMIUM',
                  style: TextStyle(
                      color: AppTheme.accent,
                      fontSize: 11,
                      fontWeight: FontWeight.w700)),
            ),
          if (!state.isPremium)
            TextButton(
              onPressed: _showPaywall,
              child: const Text('Ver planos',
                  style: TextStyle(color: AppTheme.accent)),
            ),
          IconButton(
            icon: const Icon(Icons.logout, color: AppTheme.textSecondary),
            onPressed: () {
              state.logout();
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()));
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Formulário ──────────────────────────────────────
            _SectionLabel('Novo Gráfico'),
            const SizedBox(height: 12),

            // Aviso de limite
            if (state.hasReachedFreeLimit)
              _PaywallBanner(onUpgrade: _showPaywall),

            if (!state.hasReachedFreeLimit) ...[
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _titleCtrl,
                      style: const TextStyle(color: AppTheme.textPrimary),
                      decoration:
                          const InputDecoration(labelText: 'Título do gráfico'),
                    ),
                    const SizedBox(height: 20),
                    // Cabeçalho colunas
                    const Row(
                      children: [
                        Expanded(
                            child: Text('Eixo X (label)',
                                style: TextStyle(
                                    color: AppTheme.textSecondary,
                                    fontSize: 12))),
                        SizedBox(width: 12),
                        Expanded(
                            child: Text('Eixo Y (valor)',
                                style: TextStyle(
                                    color: AppTheme.textSecondary,
                                    fontSize: 12))),
                        SizedBox(width: 36),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ..._rows.asMap().entries.map((e) => _RowInput(
                          row: e.value,
                          onRemove: _rows.length > 1
                              ? () => setState(() => _rows.removeAt(e.key))
                              : null,
                        )),
                    const SizedBox(height: 8),
                    TextButton.icon(
                      onPressed: _addRow,
                      icon: const Icon(Icons.add, color: AppTheme.accent, size: 18),
                      label: const Text('Adicionar linha',
                          style: TextStyle(color: AppTheme.accent)),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _clearForm,
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: AppTheme.border),
                              foregroundColor: AppTheme.textSecondary,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text('Apagar'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _submit,
                            child: const Text('Submeter'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 32),

            // ── Lista de gráficos ────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _SectionLabel('Gráficos Criados'),
                if (!state.isPremium)
                  Text(
                    '${state.charts.length}/$freeChartLimit',
                    style: const TextStyle(
                        color: AppTheme.textSecondary, fontSize: 13),
                  ),
              ],
            ),
            const SizedBox(height: 12),

            if (state.charts.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Text('Nenhum gráfico ainda.',
                      style: Theme.of(context).textTheme.bodyMedium),
                ),
              )
            else
              ...state.charts.map((chart) => _ChartListItem(
                    chart: chart,
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => ChartScreen(chart: chart))),
                    onDelete: () => state.deleteChart(chart.id),
                  )),
          ],
        ),
      ),
    );
  }
}

// ── Widgets auxiliares ────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(text,
      style: const TextStyle(
          color: AppTheme.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700));
}

class _EntryRow {
  final TextEditingController labelCtrl = TextEditingController();
  final TextEditingController valueCtrl = TextEditingController();
}

class _RowInput extends StatelessWidget {
  final _EntryRow row;
  final VoidCallback? onRemove;
  const _RowInput({required this.row, this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: row.labelCtrl,
              style: const TextStyle(color: AppTheme.textPrimary),
              decoration: const InputDecoration(hintText: 'ex: Janeiro'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: row.valueCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              style: const TextStyle(color: AppTheme.textPrimary),
              decoration: const InputDecoration(hintText: 'ex: 150'),
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            icon: Icon(Icons.close,
                color: onRemove != null
                    ? Colors.redAccent
                    : AppTheme.border,
                size: 18),
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}

class _ChartListItem extends StatelessWidget {
  final ChartModel chart;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  const _ChartListItem(
      {required this.chart, required this.onTap, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.border),
        ),
        child: Row(
          children: [
            const Icon(Icons.donut_large,
                color: AppTheme.accent, size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(chart.title,
                      style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(
                    '${chart.entries.length} entradas • ${_fmtDate(chart.createdAt)}',
                    style: const TextStyle(
                        color: AppTheme.textSecondary, fontSize: 12),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline,
                  color: AppTheme.textSecondary, size: 20),
              onPressed: onDelete,
            ),
            const Icon(Icons.chevron_right,
                color: AppTheme.textSecondary, size: 20),
          ],
        ),
      ),
    );
  }

  String _fmtDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}

class _PaywallBanner extends StatelessWidget {
  final VoidCallback onUpgrade;
  const _PaywallBanner({required this.onUpgrade});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.accent.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.accent.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('🔒 Limite atingido',
              style: TextStyle(
                  color: AppTheme.accent,
                  fontWeight: FontWeight.w700,
                  fontSize: 16)),
          const SizedBox(height: 6),
          const Text(
              'Você criou 3 gráficos gratuitos. Faça upgrade para criar gráficos ilimitados.',
              style: TextStyle(color: AppTheme.textSecondary)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: onUpgrade,
            child: const Text('Ver planos →'),
          ),
        ],
      ),
    );
  }
}
