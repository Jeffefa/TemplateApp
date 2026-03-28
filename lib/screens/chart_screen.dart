// screens/chart_screen.dart
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/chart_model.dart';
import '../services/app_state.dart';
import '../services/app_theme.dart';
import 'payment_screen.dart';

// Paleta de cores para as fatias do gráfico
const List<Color> _sliceColors = [
  Color(0xFFE8FF47),
  Color(0xFF47FFD4),
  Color(0xFFFF6B6B),
  Color(0xFF6B8AFF),
  Color(0xFFFFB347),
  Color(0xFFB47FFF),
  Color(0xFF47FF8A),
  Color(0xFFFF47B4),
];

class ChartScreen extends StatefulWidget {
  final ChartModel chart;
  const ChartScreen({super.key, required this.chart});

  @override
  State<ChartScreen> createState() => _ChartScreenState();
}

class _ChartScreenState extends State<ChartScreen> {
  int _touchedIndex = -1;

  double get _total =>
      widget.chart.entries.fold(0, (sum, e) => sum + e.value);

  @override
  Widget build(BuildContext context) {
    final isPremium = context.watch<AppState>().isPremium;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppTheme.textPrimary),
        title: Text(widget.chart.title,
            style: const TextStyle(
                color: AppTheme.textPrimary, fontWeight: FontWeight.w700)),
      ),
      body: Stack(
        children: [
          // ── Conteúdo principal ──────────────────────────────────────────────
          SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gráfico donut
                Center(
                  child: SizedBox(
                    height: 280,
                    child: PieChart(
                      PieChartData(
                        pieTouchData: PieTouchData(
                          touchCallback: (event, response) {
                            setState(() {
                              if (!event.isInterestedForInteractions ||
                                  response == null ||
                                  response.touchedSection == null) {
                                _touchedIndex = -1;
                              } else {
                                _touchedIndex = response
                                    .touchedSection!.touchedSectionIndex;
                              }
                            });
                          },
                        ),
                        borderData: FlBorderData(show: false),
                        sectionsSpace: 3,
                        centerSpaceRadius: 60,
                        sections: _buildSections(),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Legenda
                const Text('Legenda',
                    style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 16)),
                const SizedBox(height: 16),
                ...widget.chart.entries.asMap().entries.map((e) {
                  final color = _sliceColors[e.key % _sliceColors.length];
                  final pct = _total > 0
                      ? (e.value.value / _total * 100).toStringAsFixed(1)
                      : '0';
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                              color: color,
                              borderRadius: BorderRadius.circular(4)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(e.value.label,
                              style: const TextStyle(
                                  color: AppTheme.textPrimary)),
                        ),
                        Text(
                          '${e.value.value.toStringAsFixed(1)} ($pct%)',
                          style: const TextStyle(
                              color: AppTheme.textSecondary, fontSize: 13),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),

          // ── Overlay fosco para usuário gratuito ─────────────────────────────
          if (!isPremium) _PaywallOverlay(),
        ],
      ),
    );
  }

  List<PieChartSectionData> _buildSections() {
    return widget.chart.entries.asMap().entries.map((e) {
      final isTouched = e.key == _touchedIndex;
      final color = _sliceColors[e.key % _sliceColors.length];
      return PieChartSectionData(
        color: color,
        value: e.value.value,
        title: isTouched ? e.value.label : '',
        radius: isTouched ? 90 : 75,
        titleStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppTheme.primary),
      );
    }).toList();
  }
}

// Overlay que bloqueia visualização para usuário gratuito
class _PaywallOverlay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        children: [
          // Blur / fosco
          Container(
            color: AppTheme.primary.withOpacity(0.85),
          ),
          // Mensagem central
          Center(
            child: Container(
              margin: const EdgeInsets.all(32),
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: AppTheme.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.accent.withOpacity(0.5)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🔒',
                      style: TextStyle(fontSize: 40)),
                  const SizedBox(height: 16),
                  const Text(
                    'Conteúdo Bloqueado',
                    style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Você atingiu o limite de 3 gráficos gratuitos.\nFaça upgrade para visualizar e criar mais.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const PaymentScreen())),
                    child: const Text('Ver Planos →'),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Voltar',
                        style: TextStyle(color: AppTheme.textSecondary)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
