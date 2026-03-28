# 📁 controllers/

Esta pasta implementa a camada de **lógica de negócio** entre a UI (telas) e
os dados (repositories). Segue o padrão **MVC adaptado ao Flutter** usando
`ChangeNotifier` + `Provider`.

---

## O papel do Controller

```
Tela (View)  ──→  Controller  ──→  Repository  ──→  Firebase / API
     ↑                  │
     └──── notifyListeners() ─────────────────────────────────────
```

O Controller:
- Recebe ações do usuário vindas da tela
- Chama o Repository correto
- Trata erros e os transforma em mensagens amigáveis
- Notifica a UI quando o estado muda

---

## Arquivos criados

| Arquivo                  | Responsabilidade                                    |
|--------------------------|-----------------------------------------------------|
| `auth_controller.dart`   | Login, cadastro, logout, recuperação de senha       |
| `chart_controller.dart`  | CRUD de gráficos + verificação de limite gratuito   |

---

## O que mais criar aqui

| Arquivo sugerido             | Quando criar                                          |
|------------------------------|-------------------------------------------------------|
| `payment_controller.dart`    | Iniciar checkout, confirmar pagamento, cancelar plano |
| `profile_controller.dart`    | Edição de nome, foto, preferências do usuário         |
| `notification_controller.dart` | Gerenciar permissões e tokens de push              |
| `theme_controller.dart`      | Alternância de tema claro/escuro                      |

---

## Boas práticas

### ✅ Controllers devem:
- Herdar de `ChangeNotifier`
- Ter propriedades `isLoading`, `errorMessage` e estado principal
- Converter exceções técnicas em mensagens humanas
- Ser registrados no `Provider` em `main.dart`

### ❌ Controllers NÃO devem:
- Ter `BuildContext` como parâmetro permanente
- Chamar Firebase/HTTP diretamente — isso é trabalho do Repository
- Ter lógica de UI (cores, navegação, snackbars)

---

## Como registrar no main.dart

```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AuthController()),
    ChangeNotifierProvider(create: (_) => ChartController()),
    // ChangeNotifierProvider(create: (_) => PaymentController()),
  ],
  child: const MyApp(),
)
```

## Como usar na tela

```dart
// Leitura reativa (reconstrói quando muda):
final auth = context.watch<AuthController>();

// Chamada de ação (sem rebuild):
context.read<AuthController>().login(email, password);
```
