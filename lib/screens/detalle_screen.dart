import 'package:flutter/cupertino.dart';
import 'package:gamezone_store/models/videojuego.dart';
import 'package:gamezone_store/screens/registrar_screen.dart';
import 'package:gamezone_store/theme/app_theme.dart';

/// Pantalla de detalle de un videojuego con navegación pushNamed.
class DetalleScreen extends StatelessWidget {
  final Videojuego videojuego;

  const DetalleScreen({super.key, required this.videojuego});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.background,
      navigationBar: CupertinoNavigationBar(
        middle: Text(
          videojuego.nombre,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: CupertinoColors.white,
        border: null,
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {
            Navigator.push(
              context,
              CupertinoPageRoute(
                builder: (_) =>
                    RegistrarScreen(videojuegoEditar: videojuego),
              ),
            );
          },
          child: const Icon(CupertinoIcons.pencil),
        ),
      ),
      child: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Imagen grande del videojuego.
            SliverToBoxAdapter(
              child: Hero(
                tag: 'game_${videojuego.id}',
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(24),
                  ),
                  child: Image.network(
                    videojuego.imagenUrl,
                    height: 260,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 260,
                      color: AppTheme.background,
                      child: const Icon(
                        CupertinoIcons.game_controller_solid,
                        size: 80,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nombre y precio.
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            videojuego.nombre,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryBlue.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '\$${videojuego.precio.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryBlue,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Detalles con ListTile Cupertino.
                    Container(
                      decoration: AppTheme.cardDecoration,
                      child: Column(
                        children: [
                          CupertinoListTile(
                            leading: const Icon(
                              CupertinoIcons.device_phone_portrait,
                              color: AppTheme.primaryBlue,
                            ),
                            title: const Text('Plataforma'),
                            additionalInfo: Text(videojuego.plataforma),
                          ),
                          Container(
                            height: 0.5,
                            margin: const EdgeInsets.only(left: 56),
                            color: CupertinoColors.systemGrey5,
                          ),
                          CupertinoListTile(
                            leading: const Icon(
                              CupertinoIcons.tag,
                              color: AppTheme.primaryBlue,
                            ),
                            title: const Text('Género'),
                            additionalInfo: Text(videojuego.genero),
                          ),
                          Container(
                            height: 0.5,
                            margin: const EdgeInsets.only(left: 56),
                            color: CupertinoColors.systemGrey5,
                          ),
                          CupertinoListTile(
                            leading: const Icon(
                              CupertinoIcons.cube_box,
                              color: AppTheme.primaryBlue,
                            ),
                            title: const Text('Stock'),
                            additionalInfo: Text('${videojuego.stock} unidades'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Descripción completa.
                    const Text(
                      'Descripción',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: AppTheme.cardDecoration,
                      child: Text(
                        videojuego.descripcion,
                        style: const TextStyle(
                          fontSize: 15,
                          color: AppTheme.textSecondary,
                          height: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
