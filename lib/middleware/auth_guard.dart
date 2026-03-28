// middleware/auth_guard.dart
//
// Guarda de rota: redireciona para login se o usuário não estiver autenticado.
// Em projetos que usam GoRouter, isso seria um `redirect` callback.
// Aqui usamos um widget wrapper compatível com Navigator 1.0.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';
import '../screens/login_screen.dart';

/// Envolva qualquer tela protegida com [AuthGuard]:
///
/// ```dart
/// MaterialPageRoute(builder: (_) => AuthGuard(child: HomeScreen()))
/// ```
class AuthGuard extends StatelessWidget {
  final Widget child;
  const AuthGuard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();

    if (!auth.isAuthenticated) {
      // Redireciona para login sem deixar voltar (pushAndRemoveUntil)
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (_) => false,
        );
      });
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return child;
  }
}

/// Redireciona usuário já autenticado para fora do login.
/// Use na LoginScreen para evitar que usuários logados vejam o login.
class GuestGuard extends StatelessWidget {
  final Widget child;
  final Widget redirectTo;
  const GuestGuard({super.key, required this.child, required this.redirectTo});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();

    if (auth.isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => redirectTo),
        );
      });
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return child;
  }
}
