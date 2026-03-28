// constants/app_constants.dart
// Centraliza todos os valores fixos do app.
// Importe este arquivo em vez de espalhar strings e números pelo código.

class AppConstants {
  AppConstants._(); // impede instanciação

  // ── Informações do app ────────────────────────────────────────────────────
  static const String appName = 'ChartApp';
  static const String appVersion = '1.0.0';

  // ── Negócio ───────────────────────────────────────────────────────────────
  static const int freeChartLimit = 3;
  static const int maxEntriesPerChart = 20;

  // ── Firestore ─────────────────────────────────────────────────────────────
  static const String usersCollection = 'users';
  static const String chartsCollection = 'charts';

  // ── Rotas nomeadas (se usar GoRouter ou Navigator 2.0) ────────────────────
  static const String routeLogin = '/login';
  static const String routeHome = '/home';
  static const String routeChart = '/chart';
  static const String routePayment = '/payment';

  // ── Assets ────────────────────────────────────────────────────────────────
  static const String logoPath = 'assets/images/logo.png';
}
