# 📁 middleware/

Esta pasta contém **interceptores e guardas** que atuam entre uma ação e seu
destino — verificando condições antes de permitir que algo aconteça.

O nome "middleware" vem do backend, mas o conceito se aplica igualmente ao
Flutter: lógica que roda *entre* o usuário e a tela/ação de destino.

---

## Arquivos criados

| Arquivo           | O que faz                                                         |
|-------------------|-------------------------------------------------------------------|
| `auth_guard.dart` | `AuthGuard`: bloqueia telas para não autenticados → redireciona para login |
|                   | `GuestGuard`: bloqueia login para já autenticados → redireciona para home  |

---

## O que mais criar aqui

| Arquivo sugerido          | O que faz                                                   |
|---------------------------|-------------------------------------------------------------|
| `premium_guard.dart`      | Bloqueia funcionalidades premium para usuários gratuitos    |
| `api_interceptor.dart`    | Adiciona token JWT em todas as requisições HTTP             |
| `error_interceptor.dart`  | Captura erros globais de rede e exibe mensagem padrão       |
| `analytics_middleware.dart` | Registra eventos de navegação automaticamente             |
| `rate_limit_guard.dart`   | Impede ações repetidas muito rápidas (ex: envio de form)    |

---

## Como usar os guards

```dart
// Proteger uma tela inteira:
Navigator.push(context,
  MaterialPageRoute(builder: (_) => AuthGuard(child: HomeScreen()))
);

// Com GoRouter (recomendado para apps maiores):
GoRoute(
  path: '/home',
  redirect: (context, state) {
    final auth = context.read<AuthController>();
    return auth.isAuthenticated ? null : '/login';
  },
  builder: (_, __) => const HomeScreen(),
)
```

---

## Diferença entre Guard e Validator

| Guard (middleware/)           | Validator (utils/)                   |
|-------------------------------|--------------------------------------|
| Age sobre **navegação/acesso** | Age sobre **dados de formulário**    |
| Conhece `BuildContext`        | Função pura, sem contexto            |
| Redireciona ou bloqueia telas | Retorna string de erro ou null       |

---

## Boas práticas

- Guards não devem conter lógica de negócio complexa — apenas verificar
  condições e redirecionar.
- Prefira `addPostFrameCallback` para navegação dentro do `build()` para evitar
  erros de "setState during build".
- Para apps com muitas rotas protegidas, migre para **GoRouter** com `redirect`
  centralizado — é mais robusto que guards por widget.
