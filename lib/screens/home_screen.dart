import 'package:flutter/cupertino.dart';
import 'package:gamezone_store/routes.dart';
import 'package:gamezone_store/screens/lista_screen.dart';
import 'package:gamezone_store/screens/perfil_screen.dart';
import 'package:gamezone_store/screens/registrar_screen.dart';
import 'package:gamezone_store/services/game_service.dart';
import 'package:gamezone_store/theme/app_theme.dart';

/// Shell principal con CupertinoTabScaffold y navegación por pestañas.
class MainShell extends StatelessWidget {
  const MainShell({super.key});

  /// Muestra diálogo de confirmación para cerrar sesión.
  static void _confirmarLogout(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('Cerrar Sesión'),
        content: const Padding(
          padding: EdgeInsets.only(top: 8),
          child: Text('¿Está seguro que desea cerrar sesión?'),
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.login,
                (route) => false,
              );
            },
            child: const Text('Cerrar Sesión'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        backgroundColor: CupertinoColors.white.withValues(alpha: 0.95),
        activeColor: AppTheme.primaryBlue,
        inactiveColor: AppTheme.textSecondary,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.add_circled),
            label: 'Registrar',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.list_bullet),
            label: 'Lista',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person),
            label: 'Perfil',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.square_arrow_right),
            label: 'Salir',
          ),
        ],
        onTap: (index) {
          // Pestaña de cerrar sesión (índice 4).
          if (index == 4) {
            _confirmarLogout(context);
          }
        },
      ),
      tabBuilder: (context, index) {
        switch (index) {
          case 0:
            return CupertinoTabView(builder: (_) => const HomeScreen());
          case 1:
            return CupertinoTabView(builder: (_) => const RegistrarScreen());
          case 2:
            return CupertinoTabView(builder: (_) => const ListaScreen());
          case 3:
            return CupertinoTabView(builder: (_) => const PerfilScreen());
          default:
            // Pestaña logout: mostrar home mientras se confirma.
            return CupertinoTabView(builder: (_) => const HomeScreen());
        }
      },
    );
  }
}

/// Pantalla de Inicio con bienvenida y resumen de la tienda.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _gameService = GameService.instance;

  @override
  Widget build(BuildContext context) {
    final cantidad = _gameService.cantidad;
    final destacados = _gameService.obtenerTodos().take(3).toList();

    return CupertinoPageScaffold(
      backgroundColor: AppTheme.background,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('GameZone Store'),
        backgroundColor: CupertinoColors.white,
        border: null,
      ),
      child: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Encabezado grande estilo iOS.
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '¡Bienvenido!',
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Gestiona tu tienda de videojuegos',
                      style: TextStyle(
                        fontSize: 17,
                        color: AppTheme.textSecondary.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Contador de videojuegos registrados.
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: AppTheme.cardDecoration,
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryBlue.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          CupertinoIcons.game_controller_solid,
                          color: AppTheme.primaryBlue,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$cantidad',
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryBlue,
                              ),
                            ),
                            const Text(
                              'Videojuegos registrados',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        CupertinoIcons.chevron_right,
                        color: AppTheme.textSecondary,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Accesos rápidos.
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                child: Text(
                  'Accesos Rápidos',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary.withValues(alpha: 0.9),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 110,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _QuickAction(
                      icon: CupertinoIcons.add_circled_solid,
                      label: 'Registrar',
                      color: AppTheme.accentGreen,
                      onTap: () {},
                    ),
                    _QuickAction(
                      icon: CupertinoIcons.list_bullet,
                      label: 'Ver Lista',
                      color: AppTheme.primaryBlue,
                      onTap: () {},
                    ),
                    _QuickAction(
                      icon: CupertinoIcons.search,
                      label: 'Buscar',
                      color: AppTheme.accentOrange,
                      onTap: () {},
                    ),
                    _QuickAction(
                      icon: CupertinoIcons.person_crop_circle,
                      label: 'Perfil',
                      color: AppTheme.darkBlue,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),

            // Videojuegos destacados.
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                child: Text(
                  'Destacados',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary.withValues(alpha: 0.9),
                  ),
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final juego = destacados[index];
                  return CupertinoListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        juego.imagenUrl,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 50,
                          height: 50,
                          color: AppTheme.background,
                          child: const Icon(CupertinoIcons.gamecontroller),
                        ),
                      ),
                    ),
                    title: Text(juego.nombre),
                    subtitle: Text('${juego.plataforma} · \$${juego.precio.toStringAsFixed(2)}'),
                    trailing: const CupertinoListTileChevron(),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.detalle,
                        arguments: juego,
                      );
                    },
                  );
                },
                childCount: destacados.length,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}

/// Widget de acceso rápido con icono Cupertino.
class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 90,
        margin: const EdgeInsets.only(right: 12),
        decoration: AppTheme.cardDecoration,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
