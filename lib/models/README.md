# 📁 models/

Esta pasta contém as **classes de dados** do app — os "objetos" que circulam
entre telas, controllers e repositories.

---

## Filosofia

Models são **puros**: não têm lógica de negócio, não acessam banco, não conhecem
widgets. Eles apenas representam dados e sabem se serializar/deserializar.

---

## Arquivos criados

| Arquivo            | Representa                                      |
|--------------------|-------------------------------------------------|
| `user_model.dart`  | Usuário autenticado (Firebase Auth + Firestore) |
| `chart_model.dart` | Gráfico criado pelo usuário                     |

---

## Padrão de serialização adotado

Cada model tem:

| Método / Factory            | Direção                     |
|-----------------------------|-----------------------------|
| `fromFirestore(snap)`       | Firestore → Model           |
| `toFirestore()`             | Model → Firestore           |
| `fromJson(map)`             | JSON/Map → Model            |
| `toJson()`                  | Model → JSON/Map            |
| `copyWith(...)`             | Cria cópia com campos alterados |

---

## O que mais criar aqui

| Arquivo sugerido             | Quando criar                              |
|------------------------------|-------------------------------------------|
| `subscription_model.dart`    | Dados do plano do usuário (tipo, validade)|
| `notification_model.dart`    | Estrutura de notificações push            |
| `api_error_model.dart`       | Padronização de erros da API              |

---

## Boas práticas

- Use `final` em todos os campos — models são imutáveis.
- Use `copyWith` para atualizações parciais em vez de setters.
- Nunca coloque chamadas de rede dentro de models.
- Documente campos não óbvios com comentários inline.
