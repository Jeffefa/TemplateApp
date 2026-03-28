# 📁 extensions/

Esta pasta contém **extensões de tipos nativos e do Flutter** — uma forma de
adicionar métodos a classes existentes sem herdar delas.

Extensions deixam o código mais legível e expressivo, eliminando funções
utilitárias soltas e chamadas verbosas.

---

## Arquivos criados

| Arquivo                    | Estende           | O que adiciona                                      |
|----------------------------|-------------------|-----------------------------------------------------|
| `context_extensions.dart`  | `BuildContext`    | Atalhos para theme, size, navegação, snackbar       |

---

## O que mais criar aqui

| Arquivo sugerido           | Estende           | Exemplos                                            |
|----------------------------|-------------------|-----------------------------------------------------|
| `datetime_extensions.dart` | `DateTime`        | `.isToday`, `.toLabel()`, `.daysUntil(other)`       |
| `list_extensions.dart`     | `List<T>`         | `.safeGet(index)`, `.groupBy(key)`, `.sumBy(fn)`    |
| `num_extensions.dart`      | `num` / `double`  | `.toCurrency()`, `.toPercent()`, `.clampMin(0)`     |
| `widget_extensions.dart`   | `Widget`          | `.padAll(16)`, `.centered()`, `.withOpacity(0.5)`   |

---

## Exemplo de uso

```dart
// Sem extension:
Navigator.of(context).push(MaterialPageRoute(builder: (_) => HomePage()));
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erro!')));
Theme.of(context).colorScheme.primary;

// Com extension:
context.push(HomePage());
context.showSnack('Erro!', isError: true);
context.colors.primary;
```

---

## Boas práticas

- Nomeie extensões com sufixo `X` ou `Ext`: `ContextX`, `StringExt`.
- Evite adicionar lógica de negócio em extensions — elas são para conveniência
  de sintaxe, não para regras do app.
- Extensions em tipos muito genéricos (`Object`, `dynamic`) causam conflitos —
  prefira tipos específicos.
- Documente cada método com um comentário de uma linha quando o nome não for
  autoexplicativo.
