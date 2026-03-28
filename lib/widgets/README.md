# 📁 widgets/

Esta pasta contém **componentes visuais reutilizáveis** que aparecem em mais
de uma tela. Widgets específicos de uma única tela ficam no próprio arquivo
da tela ou em uma subpasta `screens/nome_da_tela/`.

---

## Arquivos criados

| Arquivo               | O que é                                                    |
|-----------------------|------------------------------------------------------------|
| `loading_button.dart` | Botão com estado de loading integrado (spinner automático) |
| `empty_state.dart`    | Tela vazia com ícone, título, subtítulo e ação opcional    |

---

## O que mais criar aqui

| Arquivo sugerido          | O que é                                                    |
|---------------------------|------------------------------------------------------------|
| `app_bar_custom.dart`     | AppBar com logo, ações e badge premium padronizados        |
| `confirmation_dialog.dart`| Dialog de confirmação reutilizável (ex: "Deletar gráfico?")|
| `paywall_banner.dart`     | Banner de upgrade para telas com conteúdo bloqueado        |
| `shimmer_placeholder.dart`| Skeleton loading para listas enquanto dados carregam       |
| `avatar_widget.dart`      | Avatar circular com iniciais ou foto do usuário            |
| `badge_widget.dart`       | Badge de status (Premium, Novo, Ativo)                     |
| `chart_card.dart`         | Card de gráfico da lista reutilizável entre telas          |

---

## Regras para widgets desta pasta

1. **Sem lógica de negócio** — recebem dados via parâmetros, emitem callbacks.
2. **Sem acesso direto ao Provider** — se precisar de estado, receba via parâmetro.
   *(Exceção: widgets de layout global como AppBar podem ler o AuthController.)*
3. **Documentados** — sempre descreva os parâmetros não óbvios.
4. **Sem navegação hardcoded** — recebam callbacks (`onTap`, `onAction`).

---

## Exemplo de uso

```dart
// LoadingButton — substitui ElevatedButton em formulários:
LoadingButton(
  label: 'ENTRAR',
  isLoading: controller.status == AuthStatus.loading,
  onPressed: () => controller.login(email, password),
)

// EmptyState — em listas vazias:
if (charts.isEmpty)
  EmptyState(
    icon: Icons.donut_large_outlined,
    title: 'Nenhum gráfico ainda',
    subtitle: 'Crie seu primeiro gráfico acima.',
  )
```
