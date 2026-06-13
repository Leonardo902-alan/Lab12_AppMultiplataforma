import 'package:flutter/cupertino.dart';
import 'package:gamezone_store/models/videojuego.dart';
import 'package:gamezone_store/routes.dart';
import 'package:gamezone_store/screens/detalle_screen.dart';
import 'package:gamezone_store/screens/home_screen.dart';
import 'package:gamezone_store/screens/login_screen.dart';
import 'package:gamezone_store/screens/registrar_screen.dart';
import 'package:gamezone_store/screens/welcome_screen.dart';
import 'package:gamezone_store/services/game_service.dart';
import 'package:gamezone_store/theme/app_theme.dart';

void main() {
  // Inicializar servicio con videojuegos precargados.
  GameService.instance.inicializar();
  runApp(const GameZoneApp());
}

/// Aplicación principal GameZone Store con diseño Cupertino estilo iPhone.
class GameZoneApp extends StatelessWidget {
  const GameZoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'GameZone Store',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: AppRoutes.welcome,
      onGenerateRoute: _generarRuta,
    );
  }

  /// Generador de rutas nombradas con Navigator.pushNamed.
  static Route<dynamic> _generarRuta(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.welcome:
        return CupertinoPageRoute(
          builder: (_) => const WelcomeScreen(),
          settings: settings,
        );
      case AppRoutes.login:
        return CupertinoPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );
      case AppRoutes.main:
        return CupertinoPageRoute(
          builder: (_) => const MainShell(),
          settings: settings,
        );
      case AppRoutes.detalle:
        final videojuego = settings.arguments as Videojuego;
        return CupertinoPageRoute(
          builder: (_) => DetalleScreen(videojuego: videojuego),
          settings: settings,
        );
      case AppRoutes.registrar:
        return CupertinoPageRoute(
          builder: (_) => const RegistrarScreen(),
          settings: settings,
        );
      default:
        return CupertinoPageRoute(
          builder: (_) => const WelcomeScreen(),
          settings: settings,
        );
    }
  }
}
