# 📊 ChartApp — Template Flutter

Template de produção para apps Flutter com autenticação Firebase, Firestore,
gráficos e paywall. Copie, renomeie e adapte para qualquer novo projeto.

---

## 🚀 Início rápido

```bash
# 1. Instale as dependências
flutter pub get

# 2. Configure o Firebase (veja seção abaixo)
flutterfire configure

# 3. Rode no emulador
flutter run
```

**Contas de teste (sem Firebase):**

| Tipo      | Email                      | Senha |
|-----------|----------------------------|-------|
| Premium   | premium@email.com          | 123456 |
| Gratuito  | qualquer@email.com         | 1234  |
| Visitante | botão "Usar gratuitamente" | —     |

---

## 🗂 Arquitetura — Mapa completo

```
chart_template/
│
├── lib/
│   ├── main.dart                    # Entrada: inicializa Firebase e Providers
│   │
│   ├── config/                      # ⚙️  Configurações globais
│   │   ├── firebase_config.dart     # Instruções de conexão Firebase
│   │   ├── firebase_options.dart    # GERADO por `flutterfire configure`
│   │   └── README.md
│   │
│   ├── constants/                   # 🔢 Valores fixos do app
│   │   ├── app_constants.dart       # Limites, rotas, nomes de coleções
│   │   └── README.md
│   │
│   ├── enums/                       # 🏷️  Tipos enumerados
│   │   ├── app_enums.dart           # PlanType, UserRole, ChartType...
│   │   └── README.md
│   │
│   ├── models/                      # 📦 Classes de dados (sem lógica)
│   │   ├── user_model.dart          # Usuário <-> Firestore
│   │   ├── chart_model.dart         # Gráfico <-> Firestore
│   │   └── README.md
│   │
│   ├── repositories/                # 🗄️  Acesso a dados (Firebase, API)
│   │   ├── auth_repository.dart     # Firebase Auth + doc do usuário
│   │   ├── chart_repository.dart    # CRUD de gráficos no Firestore
│   │   └── README.md
│   │
│   ├── controllers/                 # 🧠 Lógica de negócio + estado da UI
│   │   ├── auth_controller.dart     # Login, cadastro, logout
│   │   ├── chart_controller.dart    # Criar, listar, deletar gráficos
│   │   └── README.md
│   │
│   ├── middleware/                  # 🛡️  Guardas e interceptores
│   │   ├── auth_guard.dart          # Protege rotas para autenticados
│   │   └── README.md
│   │
│   ├── services/                    # 🔧 Infraestrutura e config visual
│   │   ├── app_theme.dart           # Tema: cores, fontes, botões, inputs
│   │   └── README.md
│   │
│   ├── utils/                       # 🛠️  Funções puras reutilizáveis
│   │   ├── validators.dart          # Validação de email, senha, campos
│   │   ├── formatters.dart          # Datas, moedas, números abreviados
│   │   └── README.md
│   │
│   ├── extensions/                  # ✨ Extensões de tipos do Flutter
│   │   ├── context_extensions.dart  # Atalhos: theme, push, showSnack
│   │   └── README.md
│   │
│   ├── widgets/                     # 🧩 Componentes reutilizáveis
│   │   ├── loading_button.dart      # Botão com spinner integrado
│   │   ├── empty_state.dart         # Tela vazia com ícone e ação
│   │   └── README.md
│   │
│   └── screens/                     # 📱 Telas do app
│       ├── login_screen.dart
│       ├── home_screen.dart
│       ├── chart_screen.dart
│       ├── payment_screen.dart
│       └── README.md
│
├── assets/
│   ├── images/
│   └── icons/
│
├── test/
│   └── README.md
│
└── README.md
```

---

## 🔄 Fluxo de dados

```
Tela (Screen)
    │  context.read<Controller>().acao()
    ▼
Controller  <-- notifyListeners() --> Tela atualiza
    │  _repository.metodo()
    ▼
Repository
    │  FirebaseAuth / Firestore / HTTP
    ▼
Firebase / API externa
```

**Regra de ouro:** cada camada só conhece a camada imediatamente abaixo dela.

---

## 🔥 Configurando o Firebase

### Passo 1 — Criar projeto
1. Acesse https://console.firebase.google.com
2. Crie um novo projeto
3. Ative **Authentication → Email/Senha**
4. Crie um **Firestore Database** (modo de teste inicialmente)

### Passo 2 — Conectar ao Flutter
```bash
npm install -g firebase-tools
dart pub global activate flutterfire_cli
firebase login
flutterfire configure
```

### Passo 3 — Ativar no código
Em `lib/main.dart`, descomente as linhas marcadas com `[FIREBASE]`.

### Passo 4 — Regras do Firestore
```javascript
rules_version = '2';
service cloud.firestore.beta {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null
                         && request.auth.uid == userId;
      match /charts/{chartId} {
        allow read, write: if request.auth != null
                           && request.auth.uid == userId;
      }
    }
  }
}
```

---

## 💳 Integrando pagamento (Stripe)

Pontos de integração marcados com `// TODO` em:
- `lib/screens/payment_screen.dart`
- `lib/controllers/auth_controller.dart`

**Passo a passo:**
1. Crie conta em https://stripe.com
2. Backend: `POST /api/checkout` → retorna URL do Checkout
3. Backend: `POST /api/webhook` → no evento `payment_intent.succeeded`, atualiza `isPremium: true` no Firestore
4. App: abra a URL com `url_launcher`, depois chame `authController.confirmPremium()`

---

## 🎨 Personalizando o template

| O que mudar              | Arquivo                                    |
|--------------------------|--------------------------------------------|
| Nome do app              | `pubspec.yaml` + `constants/app_constants.dart` |
| Cores e fontes           | `services/app_theme.dart`                  |
| Limite gratuito          | `constants/app_constants.dart`             |
| Preços dos planos        | `screens/payment_screen.dart`              |
| Lógica de login          | `repositories/auth_repository.dart`        |
| Tipo de gráfico          | `screens/chart_screen.dart`                |

---

## 📋 Checklist para novo projeto

- [ ] Renomear `name:` no `pubspec.yaml`
- [ ] Criar novo projeto no Firebase Console
- [ ] Rodar `flutterfire configure`
- [ ] Descomentar linhas `[FIREBASE]` no `main.dart`
- [ ] Atualizar `AppConstants.appName`
- [ ] Ajustar cores em `AppTheme`
- [ ] Definir limite gratuito em `AppConstants.freeChartLimit`
- [ ] Configurar preços reais em `payment_screen.dart`
- [ ] Adicionar regras de segurança no Firestore
- [ ] Integrar Stripe (backend + frontend)
- [ ] Atualizar este README com informações do novo projeto

## Link util
- [Romain Girou] https://www.youtube.com/watch?v=MQ1_wPyVLVc&list=LL&index=47
