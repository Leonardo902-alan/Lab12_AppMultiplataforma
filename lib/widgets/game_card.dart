import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Card, ListTile, Material;
import 'package:gamezone_store/models/videojuego.dart';
import 'package:gamezone_store/theme/app_theme.dart';

/// Tarjeta (Card) para mostrar un videojuego en la lista.
class GameCard extends StatelessWidget {
  final Videojuego videojuego;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const GameCard({
    super.key,
    required this.videojuego,
    this.onTap,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        elevation: 0,
        color: AppTheme.cardBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagen del videojuego con bordes redondeados superiores.
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Stack(
                children: [
                  Image.network(
                    videojuego.imagenUrl,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 160,
                      color: AppTheme.background,
                      child: const Icon(
                        CupertinoIcons.game_controller_solid,
                        size: 48,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        height: 160,
                        color: AppTheme.background,
                        child: const Center(
                          child: CupertinoActivityIndicator(),
                        ),
                      );
                    },
                  ),
                  // Badge de stock.
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: videojuego.stock > 10
                            ? AppTheme.accentGreen
                            : AppTheme.accentOrange,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Stock: ${videojuego.stock}',
                        style: const TextStyle(
                          color: CupertinoColors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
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
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ),
                      Text(
                        '\$${videojuego.precio.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Plataforma y género con ListTile equivalente Cupertino.
                  _InfoRow(
                    icon: CupertinoIcons.device_phone_portrait,
                    label: videojuego.plataforma,
                  ),
                  const SizedBox(height: 4),
                  _InfoRow(
                    icon: CupertinoIcons.tag,
                    label: videojuego.genero,
                  ),
                  const SizedBox(height: 12),

                  // Descripción corta.
                  Text(
                    videojuego.descripcionCorta,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Botones de editar y eliminar.
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      CupertinoButton(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        onPressed: onEdit,
                        child: const Row(
                          children: [
                            Icon(
                              CupertinoIcons.pencil,
                              size: 18,
                              color: AppTheme.primaryBlue,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Editar',
                              style: TextStyle(
                                color: AppTheme.primaryBlue,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      CupertinoButton(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        onPressed: onDelete,
                        child: const Row(
                          children: [
                            Icon(
                              CupertinoIcons.trash,
                              size: 18,
                              color: AppTheme.accentRed,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Eliminar',
                              style: TextStyle(
                                color: AppTheme.accentRed,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ListTile de Material dentro del ecosistema Cupertino (requisito del laboratorio).
class GameListTile extends StatelessWidget {
  final Videojuego videojuego;
  final VoidCallback? onTap;

  const GameListTile({
    super.key,
    required this.videojuego,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: CupertinoColors.white,
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            videojuego.imagenUrl,
            width: 50,
            height: 50,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const Icon(
              CupertinoIcons.game_controller_solid,
              color: AppTheme.textSecondary,
            ),
          ),
        ),
        title: Text(videojuego.nombre),
        subtitle: Text('${videojuego.plataforma} · \$${videojuego.precio.toStringAsFixed(2)}'),
        trailing: const Icon(CupertinoIcons.chevron_right, size: 16),
        onTap: onTap,
      ),
    );
  }
}

/// Fila de información con icono Cupertino.
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppTheme.textSecondary),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }
}
