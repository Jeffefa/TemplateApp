// enums/app_enums.dart
// Enumerações tipadas usadas em todo o app.
// Usar enums evita "magic strings" e erros de digitação.

/// Tipos de plano de assinatura
enum PlanType {
  free,
  monthly,
  quarterly,
  yearly,
  lifetime;

  String get label {
    switch (this) {
      case PlanType.free:      return 'Gratuito';
      case PlanType.monthly:   return 'Mensal';
      case PlanType.quarterly: return 'Trimestral';
      case PlanType.yearly:    return 'Anual';
      case PlanType.lifetime:  return 'Vitalício';
    }
  }

  bool get isPaid => this != PlanType.free;
}

/// Tipo de usuário
enum UserRole {
  guest,    // visitante sem cadastro
  free,     // cadastrado, plano gratuito
  premium;  // plano pago ativo

  bool get canViewCharts => this == UserRole.premium;
  bool get hasAccount => this != UserRole.guest;
}

/// Status de carregamento genérico para controllers
enum LoadingStatus { idle, loading, success, error }

/// Tipo de gráfico disponível (extensível para novas visualizações)
enum ChartType {
  donut,
  pie,
  bar,
  line;

  String get label {
    switch (this) {
      case ChartType.donut: return 'Rosca (Donut)';
      case ChartType.pie:   return 'Pizza';
      case ChartType.bar:   return 'Barras';
      case ChartType.line:  return 'Linhas';
    }
  }
}
