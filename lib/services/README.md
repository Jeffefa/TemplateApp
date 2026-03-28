# 📁 services/

Esta pasta contém **serviços de infraestrutura** do app — classes responsáveis
por configuração visual, estado global de sessão e integrações com SDKs de
terceiros que não se encaixam no padrão Repository.

---

## Diferença entre services/ e repositories/

| services/                              | repositories/                         |
|----------------------------------------|---------------------------------------|
| Configuração, tema, estado de sessão   | Acesso a dados (Firestore, API, cache)|
| Inicializados uma vez na app           | Instanciados dentro dos Controllers   |
| Ex: tema, analytics, notificações      | Ex: auth, charts, pagamento           |

---

## Arquivos criados

| Arquivo            | O que faz                                                      |
|--------------------|----------------------------------------------------------------|
| `app_theme.dart`   | Definição completa do tema: cores, tipografia, botões, inputs  |
| `app_state.dart`   | *(legado — substituído pelos Controllers na versão atual)*     |

---

## O que mais criar aqui

| Arquivo sugerido            | O que faz                                                   |
|-----------------------------|-------------------------------------------------------------|
| `analytics_service.dart`    | Eventos do Firebase Analytics ou Mixpanel                   |
| `notification_service.dart` | Inicialização e permissões do Firebase Cloud Messaging      |
| `crashlytics_service.dart`  | Captura de erros em produção via Firebase Crashlytics       |
| `remote_config_service.dart`| Feature flags via Firebase Remote Config                    |
| `local_storage_service.dart`| Wrapper do SharedPreferences com tipagem                    |
| `connectivity_service.dart` | Monitora status da conexão de internet                      |

---

## Boas práticas

- Serviços devem ser **singletons** ou registrados como `Provider` na raiz.
- Inicialize serviços em `main.dart` antes do `runApp()`:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(...);
  await NotificationService().init();
  runApp(const MyApp());
}
```

- Serviços não devem depender uns dos outros — se precisar, use injeção
  de dependência explícita.
