// main.dart — Ponto de entrada do app
//
// Para ativar o Firebase:
// 1. Execute no terminal: flutterfire configure
// 2. Descomente as linhas marcadas com [FIREBASE]

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// [FIREBASE] Descomente após rodar `flutterfire configure`:
// import 'package:firebase_core/firebase_core.dart';
// import 'config/firebase_options.dart';

import 'controllers/auth_controller.dart';
import 'controllers/chart_controller.dart';
import 'services/app_theme.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // [FIREBASE] Descomente após configurar:
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => ChartController()),
        // Adicione novos controllers aqui conforme o projeto crescer:
        // ChangeNotifierProvider(create: (_) => PaymentController()),
      ],
      child: const ChartTemplateApp(),
    ),
  );
}

class ChartTemplateApp extends StatelessWidget {
  const ChartTemplateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ChartApp Template',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const LoginScreen(),
    );
  }
}
