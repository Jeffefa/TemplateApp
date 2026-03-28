# 📁 test/

Esta pasta espelha a estrutura de `lib/` e contém os **testes automatizados**
do app. Testar não é opcional em templates — é o que garante que o código
continua funcionando conforme o projeto cresce.

---

## Tipos de teste no Flutter

| Tipo            | O que testa                              | Velocidade | Onde criar          |
|-----------------|------------------------------------------|------------|---------------------|
| **Unit**        | Funções, models, controllers isolados    | ⚡ Rápido  | `test/unit/`        |
| **Widget**      | Renderização e interação de widgets      | 🚀 Médio   | `test/widget/`      |
| **Integration** | Fluxo completo do app (end-to-end)       | 🐢 Lento   | `integration_test/` |

---

## Estrutura recomendada

```
test/
├── unit/
│   ├── validators_test.dart      # testa utils/validators.dart
│   ├── formatters_test.dart      # testa utils/formatters.dart
│   ├── chart_model_test.dart     # testa serialização do model
│   └── auth_controller_test.dart # testa lógica do controller (com mock)
├── widget/
│   ├── login_screen_test.dart
│   ├── loading_button_test.dart
│   └── empty_state_test.dart
└── mocks/
    ├── mock_auth_repository.dart # fake do repository para testes
    └── mock_chart_repository.dart
```

---

## Como rodar os testes

```bash
# Todos os testes:
flutter test

# Um arquivo específico:
flutter test test/unit/validators_test.dart

# Com cobertura de código:
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

---

## Exemplo de teste unitário

```dart
// test/unit/validators_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:chart_template/utils/validators.dart';

void main() {
  group('Validators.email', () {
    test('retorna null para email válido', () {
      expect(Validators.email('teste@email.com'), isNull);
    });

    test('retorna erro para email inválido', () {
      expect(Validators.email('naoeumemail'), isNotNull);
    });

    test('retorna erro para campo vazio', () {
      expect(Validators.email(''), isNotNull);
    });
  });
}
```

---

## Pacotes úteis para testes

Adicione ao `dev_dependencies` no `pubspec.yaml`:

```yaml
dev_dependencies:
  mockito: ^5.4.4          # gera mocks automaticamente
  build_runner: ^2.4.9     # necessário para mockito
  fake_cloud_firestore: ^3.0.2  # Firestore em memória para testes
  firebase_auth_mocks: ^0.14.0  # Firebase Auth falso para testes
```
