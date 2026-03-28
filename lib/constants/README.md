# 📁 constants/

Esta pasta guarda **valores fixos e imutáveis** que são usados em mais de um
lugar no app. A regra é simples: se você escreveu a mesma string ou número
duas vezes, ele deveria estar aqui.

---

## Arquivos criados

| Arquivo                 | Conteúdo                                                  |
|-------------------------|-----------------------------------------------------------|
| `app_constants.dart`    | Nome do app, limites, nomes de coleções, rotas, assets    |

---

## O que mais criar aqui

| Arquivo sugerido          | Conteúdo                                                  |
|---------------------------|-----------------------------------------------------------|
| `api_endpoints.dart`      | URLs base e paths da sua API REST                         |
| `error_messages.dart`     | Strings de erro padronizadas para exibir ao usuário       |
| `durations.dart`          | Durações de animação, timeouts de requisição              |
| `regex_patterns.dart`     | Expressões regulares para validação (email, CPF, etc.)    |

---

## Boas práticas

- Todas as classes de constantes devem ter **construtor privado** (`ClassName._()`)
  para não serem instanciadas.
- Prefira `static const` em vez de `static final` para constantes que são
  verdadeiramente conhecidas em tempo de compilação.
- Nunca coloque aqui segredos ou chaves de API — use `config/env_config.dart`.

---

## Exemplo de uso

```dart
import '../constants/app_constants.dart';

// Em vez de:
if (charts.length >= 3) { ... }

// Use:
if (charts.length >= AppConstants.freeChartLimit) { ... }
```

Isso facilita alterar o limite sem precisar fazer busca global no código.
