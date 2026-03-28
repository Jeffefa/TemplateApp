// config/firebase_config.dart
//
// ════════════════════════════════════════════════════════════════════════════
// CONFIGURAÇÃO DO FIREBASE — leia antes de rodar o projeto
// ════════════════════════════════════════════════════════════════════════════
//
// PASSO A PASSO PARA CONECTAR AO FIREBASE:
//
// 1. Acesse https://console.firebase.google.com e crie um projeto
//
// 2. Instale a CLI do Firebase e o FlutterFire:
//      npm install -g firebase-tools
//      dart pub global activate flutterfire_cli
//
// 3. Faça login e configure automaticamente:
//      firebase login
//      flutterfire configure
//    → Esse comando gera o arquivo `firebase_options.dart` nesta pasta
//      com todas as chaves preenchidas automaticamente. NÃO edite à mão.
//
// 4. No console do Firebase, ative:
//    ✅ Authentication → Email/Senha
//    ✅ Firestore Database → criar em modo de teste inicialmente
//
// 5. Regras do Firestore recomendadas (cole no console):
//
//    rules_version = '2';
//    service cloud.firestore.beta {
//      match /databases/{database}/documents {
//        match /users/{userId} {
//          allow read, write: if request.auth != null
//                             && request.auth.uid == userId;
//          match /charts/{chartId} {
//            allow read, write: if request.auth != null
//                               && request.auth.uid == userId;
//          }
//        }
//      }
//    }
//
// 6. Estrutura dos documentos no Firestore:
//
//    users/ (coleção)
//    └── {uid}/ (documento)
//        ├── email: string
//        ├── name: string
//        ├── isPremium: bool
//        ├── createdAt: timestamp
//        └── charts/ (sub-coleção)
//            └── {chartId}/ (documento)
//                ├── title: string
//                ├── createdAt: timestamp
//                └── entries: [ { label, value } ]
//
// ════════════════════════════════════════════════════════════════════════════

// Após rodar `flutterfire configure`, importe assim no main.dart:
//   import 'firebase_options.dart';
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
