// screens/payment_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';
import '../services/app_theme.dart';

// ─────────────────────────────────────────────────────────────────────────────
// GUIA DE INTEGRAÇÃO COM STRIPE (leia antes de publicar)
// ─────────────────────────────────────────────────────────────────────────────
// 1. Crie uma conta gratuita em https://stripe.com
// 2. No seu backend (Node.js, Python, etc.) instale o Stripe SDK:
//      npm install stripe   (Node)
//      pip install stripe   (Python)
// 3. Crie um endpoint: POST /api/checkout
//    Ele deve retornar: { url: "https://checkout.stripe.com/pay/..." }
// 4. Adicione o pacote url_launcher ao pubspec.yaml e abra essa URL:
//      await launchUrl(Uri.parse(checkoutUrl));
// 5. Configure um Webhook no dashboard do Stripe apontando para:
//      POST /api/webhook
//    Ouça o evento: payment_intent.succeeded
//    Nesse evento, marque o usuário como premium no seu banco de dados.
// 6. Após o pagamento, chame state.checkPaymentStatus() para atualizar o app.
// ─────────────────────────────────────────────────────────────────────────────

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedPlan = 'monthly';
  int _selectedContrib = 1; // índice 0, 1, 2
  bool _loading = false;

  // Planos com periodicidade
  final _plans = [
    _Plan(id: 'monthly', label: 'Mensal', price: 'R\$ 19,90/mês', badge: null),
    _Plan(
        id: 'quarterly',
        label: 'Trimestral',
        price: 'R\$ 49,90/trim.',
        badge: '16% off'),
    _Plan(id: 'yearly', label: 'Anual', price: 'R\$ 149,90/ano', badge: '37% off'),
    _Plan(
        id: 'lifetime',
        label: 'Pagamento único',
        price: 'Escolha o valor',
        badge: '♾ vitalício'),
  ];

  // Opções de contribuição para pagamento único
  final _contributions = [
    _Contrib(label: 'Básico', price: 'R\$ 29,90', desc: 'Acesso completo'),
    _Contrib(label: 'Apoiador', price: 'R\$ 59,90', desc: 'Acesso + agradecimento'),
    _Contrib(label: 'Patrono', price: 'R\$ 99,90', desc: 'Acesso + badge exclusivo'),
  ];

  Future<void> _handleCheckout() async {
    setState(() => _loading = true);

    // TODO: substitua pelo código real de abertura do Stripe Checkout:
    //
    // final response = await http.post(
    //   Uri.parse('https://sua-api.com/api/checkout'),
    //   headers: {'Content-Type': 'application/json'},
    //   body: jsonEncode({
    //     'plan': _selectedPlan,
    //     'contrib': _selectedPlan == 'lifetime' ? _selectedContrib : null,
    //   }),
    // );
    // final url = jsonDecode(response.body)['url'];
    // await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    //
    // Depois que o usuário pagar, o Stripe redireciona de volta.
    // Chame checkPaymentStatus() para confirmar:

    await context.read<AppState>().checkPaymentStatus(); // simulação

    if (!mounted) return;
    setState(() => _loading = false);
    _showSuccess();
  }

  void _showSuccess() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppTheme.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('🎉 Pagamento confirmado!',
            style: TextStyle(color: AppTheme.textPrimary)),
        content: const Text(
            'Bem-vindo ao premium! Agora você tem acesso ilimitado.',
            style: TextStyle(color: AppTheme.textSecondary)),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // fecha dialog
              Navigator.pop(context); // volta para home
            },
            child: const Text('Continuar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppTheme.textPrimary),
        title: const Text('Planos',
            style: TextStyle(
                color: AppTheme.textPrimary, fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cabeçalho
            const Text('Escolha seu plano',
                style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 28,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text('Acesso ilimitado a todos os gráficos.',
                style: TextStyle(color: AppTheme.textSecondary)),
            const SizedBox(height: 32),

            // Planos de periodicidade
            ..._plans.map((plan) => _PlanCard(
                  plan: plan,
                  selected: _selectedPlan == plan.id,
                  onTap: () => setState(() => _selectedPlan = plan.id),
                )),

            // Opções de contribuição (só para pagamento único)
            if (_selectedPlan == 'lifetime') ...[
              const SizedBox(height: 24),
              const Text('Quanto vale para você?',
                  style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 16)),
              const SizedBox(height: 12),
              Row(
                children: _contributions.asMap().entries.map((e) {
                  final selected = _selectedContrib == e.key;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedContrib = e.key),
                      child: Container(
                        margin: EdgeInsets.only(
                            right: e.key < 2 ? 10 : 0),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: selected
                              ? AppTheme.accent.withOpacity(0.12)
                              : AppTheme.card,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                              color: selected
                                  ? AppTheme.accent
                                  : AppTheme.border,
                              width: selected ? 2 : 1),
                        ),
                        child: Column(
                          children: [
                            Text(e.value.label,
                                style: TextStyle(
                                    color: selected
                                        ? AppTheme.accent
                                        : AppTheme.textPrimary,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13)),
                            const SizedBox(height: 4),
                            Text(e.value.price,
                                style: const TextStyle(
                                    color: AppTheme.textPrimary,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15)),
                            const SizedBox(height: 4),
                            Text(e.value.desc,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: AppTheme.textSecondary,
                                    fontSize: 11)),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],

            const SizedBox(height: 32),

            // Benefícios incluídos
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.card,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('O que está incluso:',
                      style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  ...[
                    'Gráficos ilimitados',
                    'Histórico completo',
                    'Exportação de dados',
                    'Suporte prioritário',
                  ].map((f) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            const Icon(Icons.check_circle,
                                color: AppTheme.accent, size: 18),
                            const SizedBox(width: 10),
                            Text(f,
                                style: const TextStyle(
                                    color: AppTheme.textSecondary)),
                          ],
                        ),
                      )),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // Botão de pagamento
            SizedBox(
              width: double.infinity,
              child: _loading
                  ? const Center(
                      child: CircularProgressIndicator(color: AppTheme.accent))
                  : ElevatedButton(
                      onPressed: _handleCheckout,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                      ),
                      child: const Text('ASSINAR AGORA →'),
                    ),
            ),

            const SizedBox(height: 12),
            const Center(
              child: Text(
                'Pagamento seguro via Stripe • Cancele quando quiser',
                style: TextStyle(color: AppTheme.textSecondary, fontSize: 11),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Widgets auxiliares ────────────────────────────────────────────────────────

class _Plan {
  final String id, label, price;
  final String? badge;
  const _Plan(
      {required this.id,
      required this.label,
      required this.price,
      this.badge});
}

class _Contrib {
  final String label, price, desc;
  const _Contrib({required this.label, required this.price, required this.desc});
}

class _PlanCard extends StatelessWidget {
  final _Plan plan;
  final bool selected;
  final VoidCallback onTap;
  const _PlanCard(
      {required this.plan, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: selected ? AppTheme.accent.withOpacity(0.1) : AppTheme.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: selected ? AppTheme.accent : AppTheme.border,
              width: selected ? 2 : 1),
        ),
        child: Row(
          children: [
            Radio<String>(
              value: plan.id,
              groupValue: selected ? plan.id : '',
              onChanged: (_) => onTap(),
              activeColor: AppTheme.accent,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(plan.label,
                  style: TextStyle(
                      color: selected
                          ? AppTheme.textPrimary
                          : AppTheme.textSecondary,
                      fontWeight: FontWeight.w600,
                      fontSize: 15)),
            ),
            if (plan.badge != null)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppTheme.accent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(plan.badge!,
                    style: const TextStyle(
                        color: AppTheme.accent,
                        fontSize: 11,
                        fontWeight: FontWeight.w700)),
              ),
            const SizedBox(width: 12),
            Text(plan.price,
                style: TextStyle(
                    color: selected ? AppTheme.accent : AppTheme.textSecondary,
                    fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}
