# 📁 repositories/

Esta pasta implementa o padrão **Repository Pattern**: uma camada que isola
toda a comunicação com fontes de dados externas (Firebase, REST API, banco
local, cache) do restante do app.

---

## Por que usar repositories?

| Sem Repository                         | Com Repository                              |
|----------------------------------------|---------------------------------------------|
| Telas acessam Firestore diretamente    | Telas só conhecem o Controller              |
| Lógica de dados espalhada por todo app | Toda query num lugar só                     |
| Trocar Firebase por outra API = refatorar tudo | Só muda o Repository, o resto não sabe |
| Difícil de testar                      | Fácil de mockar nos testes                  |

---

## Arquivos criados

| Arquivo                  | Responsabilidade                                  |
|--------------------------|---------------------------------------------------|
| `auth_repository.dart`   | Firebase Auth: login, cadastro, logout, reset     |
| `chart_repository.dart`  | Firestore CRUD para gráficos do usuário           |

---

## O que mais criar aqui

| Arquivo sugerido            | Quando criar                                       |
|-----------------------------|----------------------------------------------------|
| `payment_repository.dart`   | Chamadas à sua API de pagamento (Stripe webhook)   |
| `user_repository.dart`      | Leitura/escrita do perfil do usuário               |
| `notification_repository.dart` | Firebase Cloud Messaging                        |
| `storage_repository.dart`   | Upload de imagens no Firebase Storage              |

---

## Regra de ouro

> **Repositories não conhecem widgets, não têm BuildContext e não chamam
> `setState`. Eles só falam com dados.**

O fluxo correto é sempre:

```
Tela → Controller → Repository → Firebase/API
```

Nunca:
```
Tela → Firebase  ← ERRADO
```

---

## Exemplo de uso no Controller

```dart
// No AuthController:
final _repo = AuthRepository();

Future<void> login(String email, String password) async {
  try {
    final user = await _repo.signIn(email, password);  // só chama o repo
    _currentUser = user;
    notifyListeners();
  } on FirebaseAuthException catch (e) {
    _handleAuthError(e);
  }
}
```
