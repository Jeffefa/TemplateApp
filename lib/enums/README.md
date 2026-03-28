# 📁 enums/

Esta pasta contém **enumerações tipadas** — uma forma de representar um conjunto
fixo de opções com tipo seguro, sem usar strings soltas ou inteiros mágicos.

---

## Por que usar enums?

```dart
// ❌ Sem enum — frágil, sem autocomplete, typos silenciosos:
if (user.plan == 'premim') { ... }  // erro de digitação não detectado

// ✅ Com enum — seguro, autocompletado, detectado pelo compilador:
if (user.role == UserRole.premium) { ... }
```

---

## Arquivos criados

| Arquivo           | Enums definidos                                              |
|-------------------|--------------------------------------------------------------|
| `app_enums.dart`  | `PlanType`, `UserRole`, `LoadingStatus`, `ChartType`         |

---

## O que mais criar aqui

| Enum sugerido         | Quando criar                                                |
|-----------------------|-------------------------------------------------------------|
| `AppRoute`            | Rotas nomeadas tipadas (alternativa a strings)              |
| `NotificationType`    | Categorias de notificação push                              |
| `SortOrder`           | Ordenação de listas (ascendente, descendente)               |
| `ThemeMode`           | Claro, escuro, sistema (se não usar o nativo do Flutter)    |
| `ApiErrorCode`        | Códigos de erro da sua API para tratamento específico       |

---

## Boas práticas

- **Adicione métodos e getters** aos enums para encapsular lógica relacionada:
  ```dart
  enum PlanType {
    free, premium;
    bool get isPaid => this != PlanType.free;  // lógica junto ao dado
  }
  ```
- **Use `switch` exhaustivo** — o compilador avisa se você esqueceu um caso.
- **Evite enums com muitos casos** (mais de ~10): considere uma classe selada
  (`sealed class`) para casos com dados associados complexos.
- Mantenha todos os enums do app nesta pasta para facilitar a localização.
