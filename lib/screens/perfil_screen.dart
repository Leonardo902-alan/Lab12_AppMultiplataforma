import 'package:flutter/cupertino.dart';
import 'package:gamezone_store/routes.dart';
import 'package:gamezone_store/services/game_service.dart';
import 'package:gamezone_store/theme/app_theme.dart';
import 'package:gamezone_store/widgets/custom_button.dart';

/// Pantalla de perfil del administrador estilo iOS.
class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  /// Diálogo de confirmación para cerrar sesión.
  void _confirmarLogout(BuildContext context) {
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
    final cantidad = GameService.instance.cantidad;

    return CupertinoPageScaffold(
      backgroundColor: AppTheme.background,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Mi Perfil'),
        backgroundColor: CupertinoColors.white,
        border: null,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Foto de perfil con diseño elegante.
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [AppTheme.primaryBlue, AppTheme.lightBlue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.35),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Container(
                  margin: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: CupertinoColors.white,
                  ),
                  child: const Icon(
                    CupertinoIcons.person_fill,
                    size: 56,
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Nombre del administrador.
              const Text(
                'Administrador',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'admin@gamezone.store',
                style: TextStyle(
                  fontSize: 15,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 8),

              // Badge de rol.
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Rol: Administrador',
                  style: TextStyle(
                    color: AppTheme.primaryBlue,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Tarjeta de estadísticas.
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: AppTheme.cardDecoration,
                child: Column(
                  children: [
                    const Icon(
                      CupertinoIcons.chart_bar_alt_fill,
                      size: 40,
                      color: AppTheme.primaryBlue,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '$cantidad',
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                    const Text(
                      'Videojuegos registrados',
                      style: TextStyle(
                        fontSize: 15,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Información adicional con CupertinoListTile.
              Container(
                decoration: AppTheme.cardDecoration,
                child: Column(
                  children: [
                    CupertinoListTile(
                      leading: const Icon(
                        CupertinoIcons.person,
                        color: AppTheme.primaryBlue,
                      ),
                      title: const Text('Usuario'),
                      additionalInfo: const Text('admin'),
                    ),
                    Container(
                      height: 0.5,
                      margin: const EdgeInsets.only(left: 56),
                      color: CupertinoColors.systemGrey5,
                    ),
                    CupertinoListTile(
                      leading: const Icon(
                        CupertinoIcons.mail,
                        color: AppTheme.primaryBlue,
                      ),
                      title: const Text('Correo'),
                      additionalInfo: const Text('admin@gamezone.store'),
                    ),
                    Container(
                      height: 0.5,
                      margin: const EdgeInsets.only(left: 56),
                      color: CupertinoColors.systemGrey5,
                    ),
                    CupertinoListTile(
                      leading: const Icon(
                        CupertinoIcons.shield,
                        color: AppTheme.primaryBlue,
                      ),
                      title: const Text('Rol'),
                      additionalInfo: const Text('Administrador'),
                    ),
                    Container(
                      height: 0.5,
                      margin: const EdgeInsets.only(left: 56),
                      color: CupertinoColors.systemGrey5,
                    ),
                    CupertinoListTile(
                      leading: const Icon(
                        CupertinoIcons.game_controller_solid,
                        color: AppTheme.primaryBlue,
                      ),
                      title: const Text('Tienda'),
                      additionalInfo: const Text('GameZone Store'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Botón cerrar sesión.
              CustomButton(
                label: 'Cerrar Sesión',
                icon: CupertinoIcons.square_arrow_right,
                color: AppTheme.accentRed,
                onPressed: () => _confirmarLogout(context),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
