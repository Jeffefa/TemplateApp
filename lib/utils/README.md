# 📁 utils/

Esta pasta contém **funções utilitárias puras e reutilizáveis** — helpers que
não pertencem a nenhuma feature específica, mas são usados em todo o app.

---

## O que é uma "util"?

Uma util é uma função que:
- Recebe entrada → retorna saída
- Não tem estado
- Não conhece widgets, Firebase ou contexto
- Pode ser testada de forma isolada

Se a função precisar de `BuildContext`, ela pertence a um widget, não aqui.

---

## Arquivos criados

| Arquivo              | Conteúdo                                                       |
|----------------------|----------------------------------------------------------------|
| `validators.dart`    | Validação de email, senha, campos obrigatórios, números        |
| `formatters.dart`    | Formatação de datas, moedas (R$), números abreviados (1.2k)    |

---

## O que mais criar aqui

| Arquivo sugerido         | Conteúdo                                                    |
|--------------------------|-------------------------------------------------------------|
| `logger.dart`            | Wrapper de log com níveis (debug, info, error)              |
| `debouncer.dart`         | Atrasa execução de função (útil em buscas em tempo real)    |
| `image_utils.dart`       | Compressão de imagem, conversão base64                      |
| `platform_utils.dart`    | Detectar se é Android/iOS/Web                               |
| `color_utils.dart`       | Gerar cores dinâmicas a partir de strings ou índices        |

---

## Como usar

```dart
import '../utils/validators.dart';
import '../utils/formatters.dart';

// Em um formulário:
TextFormField(validator: Validators.email)

// Exibindo data:
Text(Formatters.date(chart.createdAt))

// Exibindo valor monetário:
Text(Formatters.currency(plan.price))
```

---

## Boas práticas

- Funções puras → mesma entrada sempre dá mesma saída.
- Todas as classes têm construtor privado (`._()`) para indicar que são
  namespaces de funções estáticas, não objetos.
- Prefira funções pequenas e com nome descritivo a funções genéricas enormes.
- Escreva testes unitários para utils — são os mais fáceis de testar.
