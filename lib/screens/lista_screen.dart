import 'package:flutter/cupertino.dart';
import 'package:gamezone_store/models/videojuego.dart';
import 'package:gamezone_store/routes.dart';
import 'package:gamezone_store/screens/registrar_screen.dart';
import 'package:gamezone_store/services/game_service.dart';
import 'package:gamezone_store/theme/app_theme.dart';
import 'package:gamezone_store/widgets/game_card.dart';

/// Pantalla de lista de videojuegos con buscador y pull to refresh.
class ListaScreen extends StatefulWidget {
  const ListaScreen({super.key});

  @override
  State<ListaScreen> createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {
  final _gameService = GameService.instance;
  final _searchController = TextEditingController();
  List<Videojuego> _videojuegos = [];
  String _query = '';

  @override
  void initState() {
    super.initState();
    _cargarVideojuegos();
    _searchController.addListener(() {
      setState(() {
        _query = _searchController.text;
        _videojuegos = _gameService.buscar(_query);
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _cargarVideojuegos() {
    setState(() {
      _videojuegos = _gameService.buscar(_query);
    });
  }

  /// Pull to Refresh: recarga la lista desde el servicio.
  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 800));
    _cargarVideojuegos();
  }

  /// Confirmación antes de eliminar un videojuego.
  void _confirmarEliminar(Videojuego videojuego) {
    showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('Eliminar Videojuego'),
        content: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            '¿Está seguro que desea eliminar "${videojuego.nombre}"?',
          ),
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              _gameService.eliminar(videojuego.id);
              Navigator.pop(ctx);
              _cargarVideojuegos();
              _mostrarSnackBar('Videojuego eliminado');
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  /// Mensaje tipo Snackbar usando overlay Cupertino.
  void _mostrarSnackBar(String mensaje) {
    showCupertinoDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) {
        Future.delayed(const Duration(seconds: 2), () {
          if (ctx.mounted) Navigator.pop(ctx);
        });
        return Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 40),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: AppTheme.textPrimary.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              mensaje,
              style: const TextStyle(
                color: CupertinoColors.white,
                fontSize: 15,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        );
      },
    );
  }

  void _editarVideojuego(Videojuego videojuego) {
    Navigator.push(
      context,
      CupertinoPageRoute(
        builder: (_) => RegistrarScreen(videojuegoEditar: videojuego),
      ),
    ).then((_) => _cargarVideojuegos());
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.background,
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Lista de Videojuegos'),
        backgroundColor: CupertinoColors.white,
        border: null,
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppTheme.primaryBlue.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '${_gameService.cantidad}',
            style: const TextStyle(
              color: AppTheme.primaryBlue,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Buscador de videojuegos.
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: CupertinoSearchTextField(
                controller: _searchController,
                placeholder: 'Buscar por nombre, plataforma o género...',
                backgroundColor: CupertinoColors.white,
                borderRadius: BorderRadius.circular(12),
                prefixIcon: const Icon(CupertinoIcons.search),
                suffixIcon: const Icon(CupertinoIcons.xmark_circle_fill),
              ),
            ),

            // Contador de resultados.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                children: [
                  const Icon(
                    CupertinoIcons.game_controller_solid,
                    size: 16,
                    color: AppTheme.textSecondary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '${_videojuegos.length} videojuego(s) encontrado(s)',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // ListView.builder con Cards y Pull to Refresh.
            Expanded(
              child: _videojuegos.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            CupertinoIcons.search,
                            size: 64,
                            color: AppTheme.textSecondary.withValues(alpha: 0.5),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _query.isEmpty
                                ? 'No hay videojuegos registrados'
                                : 'No se encontraron resultados',
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    )
                  : CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        CupertinoSliverRefreshControl(
                          onRefresh: _onRefresh,
                        ),
                        SliverList.builder(
                          itemCount: _videojuegos.length,
                          itemBuilder: (context, index) {
                            final videojuego = _videojuegos[index];
                            return GameCard(
                              videojuego: videojuego,
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.detalle,
                                  arguments: videojuego,
                                );
                              },
                              onEdit: () => _editarVideojuego(videojuego),
                              onDelete: () => _confirmarEliminar(videojuego),
                            );
                          },
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 16)),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
