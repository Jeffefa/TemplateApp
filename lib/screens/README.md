# 📁 screens/

Esta pasta contém **todas as telas do app** — os widgets raiz que são
empurrados na pilha de navegação. Cada arquivo representa uma rota/página.

---

## Telas criadas

| Arquivo                 | Tela             | Acesso          |
|-------------------------|------------------|-----------------|
| `login_screen.dart`     | Login            | Público         |
| `home_screen.dart`      | Início           | Autenticado     |
| `chart_screen.dart`     | Gráfico          | Autenticado     |
| `payment_screen.dart`   | Planos           | Autenticado     |

---

## Convenção de nomenclatura

- Arquivo: `snake_case_screen.dart`
- Classe: `PascalCaseScreen extends StatelessWidget`
- Widgets internos (usados só nessa tela): prefixo `_` e sufixo descritivo
  → `_ChartListItem`, `_PaywallBanner`, `_FormCard`

---

## Estrutura interna recomendada por tela

```dart
class MinhaScreen extends StatefulWidget { ... }

class _MinhaScreenState extends State<MinhaScreen> {
  // 1. Controllers locais (TextEditingController, AnimationController)
  // 2. Métodos de ação (_submit, _delete, _navigate)
  // 3. build() — mantido limpo, extrai widgets em métodos privados
  // 4. Widgets privados desta tela (classes _NomePequeno)
}
```

---

## Para apps com muitas telas

Organize em subpastas por feature:

```
screens/
├── auth/
│   ├── login_screen.dart
│   └── register_screen.dart
├── charts/
│   ├── home_screen.dart
│   └── chart_screen.dart
└── payment/
    └── payment_screen.dart
```

---

## Boas práticas

- Telas não acessam Firebase diretamente — usam Controllers via `context.read/watch`.
- Toda navegação parte da tela — Controllers não conhecem `BuildContext`.
- Mantenha o método `build()` limpo: extraia seções em métodos `_buildXxx()`
  ou widgets privados.
- Telas com muitos campos ou widgets específicos: crie uma subpasta
  `screens/nome/` com o arquivo principal + widgets auxiliares separados.
