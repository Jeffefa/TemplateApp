// utils/validators.dart
// Funções de validação reutilizáveis para campos de formulário.

class Validators {
  Validators._();

  static String? email(String? value) {
    if (value == null || value.isEmpty) return 'Campo obrigatório.';
    final regex = RegExp(r'^[\w.-]+@[\w.-]+\.[a-z]{2,}$');
    if (!regex.hasMatch(value.trim())) return 'Email inválido.';
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Campo obrigatório.';
    if (value.length < 6) return 'Mínimo 6 caracteres.';
    return null;
  }

  static String? required(String? value, {String label = 'Campo'}) {
    if (value == null || value.trim().isEmpty) return '$label obrigatório.';
    return null;
  }

  static String? positiveNumber(String? value) {
    if (value == null || value.isEmpty) return 'Campo obrigatório.';
    final n = double.tryParse(value);
    if (n == null) return 'Digite um número válido.';
    if (n <= 0) return 'O valor deve ser positivo.';
    return null;
  }
}
