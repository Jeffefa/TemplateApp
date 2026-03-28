# 📁 config/

Esta pasta centraliza **todas as configurações globais** do app. Qualquer valor
que muda entre ambientes (dev, staging, produção) ou que precisa ser inicializado
uma única vez vive aqui.

---

## O que colocar aqui

| Arquivo                    | Propósito                                                        |
|----------------------------|------------------------------------------------------------------|
| `firebase_config.dart`     | Documentação e instruções de conexão com o Firebase *(já criado)* |
| `firebase_options.dart`    | **Gerado automaticamente** pelo `flutterfire configure` — não editar à mão |
| `env_config.dart`          | Variáveis de ambiente: URL da API, chaves públicas, flags de feature |
| `app_config.dart`          | Constantes de negócio: nome do app, versão, limites, timeouts    |
| `stripe_config.dart`       | Chave pública do Stripe, URLs de retorno do checkout             |

---

## Boas práticas

- **Nunca commite chaves secretas** nesta pasta. Use `.env` + `.gitignore` ou
  variáveis de ambiente do CI/CD para segredos.
- Chaves **públicas** (publishable key do Stripe, Firebase config) são seguras
  para commitar — elas não dão acesso ao backend.
- Separe configurações por ambiente usando uma classe de factory:

```dart
// Exemplo: env_config.dart
class EnvConfig {
  static const bool isDev = bool.fromEnvironment('IS_DEV', defaultValue: true);
  static const String apiUrl = isDev
      ? 'http://localhost:3000'
      : 'https://api.seuapp.com';
}
```

---

## Fluxo de inicialização

Tudo em `config/` deve ser inicializado em `main.dart` **antes** do `runApp()`:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}
```
