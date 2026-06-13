import 'package:flutter/cupertino.dart';
import 'package:gamezone_store/models/videojuego.dart';
import 'package:gamezone_store/services/game_service.dart';
import 'package:gamezone_store/theme/app_theme.dart';
import 'package:gamezone_store/widgets/custom_button.dart';

/// Formulario para registrar o editar videojuegos.
class RegistrarScreen extends StatefulWidget {
  final Videojuego? videojuegoEditar;

  const RegistrarScreen({super.key, this.videojuegoEditar});

  @override
  State<RegistrarScreen> createState() => _RegistrarScreenState();
}

class _RegistrarScreenState extends State<RegistrarScreen> {
  final _gameService = GameService.instance;

  late final TextEditingController _nombreController;
  late final TextEditingController _generoController;
  late final TextEditingController _precioController;
  late final TextEditingController _stockController;
  late final TextEditingController _imagenController;
  late final TextEditingController _descripcionController;

  String _plataformaSeleccionada = GameService.plataformas.first;
  bool _esEdicion = false;

  @override
  void initState() {
    super.initState();
    _esEdicion = widget.videojuegoEditar != null;
    final v = widget.videojuegoEditar;

    _nombreController = TextEditingController(text: v?.nombre ?? '');
    _generoController = TextEditingController(text: v?.genero ?? '');
    _precioController = TextEditingController(
      text: v != null ? v.precio.toString() : '',
    );
    _stockController = TextEditingController(
      text: v != null ? v.stock.toString() : '',
    );
    _imagenController = TextEditingController(text: v?.imagenUrl ?? '');
    _descripcionController = TextEditingController(text: v?.descripcion ?? '');
    if (v != null) _plataformaSeleccionada = v.plataforma;
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _generoController.dispose();
    _precioController.dispose();
    _stockController.dispose();
    _imagenController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }

  /// Valida y guarda el videojuego.
  void _guardar() {
    final nombre = _nombreController.text.trim();
    final genero = _generoController.text.trim();
    final precioStr = _precioController.text.trim();
    final stockStr = _stockController.text.trim();
    final imagen = _imagenController.text.trim();
    final descripcion = _descripcionController.text.trim();

    // Validación: ningún campo vacío.
    if (nombre.isEmpty ||
        genero.isEmpty ||
        precioStr.isEmpty ||
        stockStr.isEmpty ||
        imagen.isEmpty ||
        descripcion.isEmpty) {
      _mostrarMensaje('Error', 'Todos los campos son obligatorios.');
      return;
    }

    // Validación: precio y stock numéricos.
    final precio = double.tryParse(precioStr);
    final stock = int.tryParse(stockStr);

    if (precio == null || precio <= 0) {
      _mostrarMensaje('Error', 'El precio debe ser un número válido mayor a 0.');
      return;
    }
    if (stock == null || stock < 0) {
      _mostrarMensaje('Error', 'El stock debe ser un número entero válido.');
      return;
    }

    final videojuego = Videojuego(
      id: _esEdicion
          ? widget.videojuegoEditar!.id
          : _gameService.generarId(),
      nombre: nombre,
      plataforma: _plataformaSeleccionada,
      genero: genero,
      precio: precio,
      stock: stock,
      imagenUrl: imagen,
      descripcion: descripcion,
    );

    if (_esEdicion) {
      _gameService.actualizar(videojuego);
    } else {
      _gameService.agregar(videojuego);
    }

    _mostrarExito();
  }

  void _mostrarMensaje(String titulo, String mensaje) {
    showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text(titulo),
        content: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(mensaje),
        ),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _mostrarExito() {
    showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('¡Éxito!'),
        content: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            _esEdicion
                ? 'Videojuego actualizado correctamente.'
                : 'Videojuego registrado correctamente.',
          ),
        ),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(ctx);
              if (!_esEdicion) _limpiarFormulario();
              if (_esEdicion) Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _limpiarFormulario() {
    _nombreController.clear();
    _generoController.clear();
    _precioController.clear();
    _stockController.clear();
    _imagenController.clear();
    _descripcionController.clear();
    setState(() => _plataformaSeleccionada = GameService.plataformas.first);
  }

  /// Selector de plataforma estilo iOS.
  void _mostrarSelectorPlataforma() {
    showCupertinoModalPopup(
      context: context,
      builder: (ctx) => Container(
        height: 250,
        color: CupertinoColors.systemBackground.resolveFrom(context),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CupertinoButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('Cancelar'),
                  ),
                  CupertinoButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('Listo'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: CupertinoPicker(
                itemExtent: 40,
                scrollController: FixedExtentScrollController(
                  initialItem: GameService.plataformas
                      .indexOf(_plataformaSeleccionada),
                ),
                onSelectedItemChanged: (index) {
                  setState(() {
                    _plataformaSeleccionada = GameService.plataformas[index];
                  });
                },
                children: GameService.plataformas
                    .map((p) => Center(child: Text(p)))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.background,
      navigationBar: CupertinoNavigationBar(
        middle: Text(_esEdicion ? 'Editar Videojuego' : 'Registrar Videojuego'),
        backgroundColor: CupertinoColors.white,
        border: null,
        leading: _esEdicion
            ? CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () => Navigator.pop(context),
                child: const Icon(CupertinoIcons.back),
              )
            : null,
      ),
      child: SafeArea(
        child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _buildSectionTitle('Información del Videojuego'),
              const SizedBox(height: 16),
              _buildField('Nombre del videojuego', _nombreController,
                  CupertinoIcons.gamecontroller),
              const SizedBox(height: 16),

              // Selector de plataforma.
              _buildLabel('Plataforma'),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _mostrarSelectorPlataforma,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  decoration: AppTheme.inputDecoration,
                  child: Row(
                    children: [
                      const Icon(
                        CupertinoIcons.device_phone_portrait,
                        color: AppTheme.textSecondary,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(_plataformaSeleccionada)),
                      const Icon(
                        CupertinoIcons.chevron_down,
                        color: AppTheme.textSecondary,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              _buildField('Género', _generoController, CupertinoIcons.tag),
              const SizedBox(height: 16),
              _buildField(
                'Precio',
                _precioController,
                CupertinoIcons.money_dollar,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              _buildField(
                'Stock',
                _stockController,
                CupertinoIcons.cube_box,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              _buildField(
                'URL de imagen',
                _imagenController,
                CupertinoIcons.photo,
              ),
              const SizedBox(height: 16),
              _buildField(
                'Descripción',
                _descripcionController,
                CupertinoIcons.text_alignleft,
                maxLines: 4,
              ),
              const SizedBox(height: 32),
              CustomButton(
                label: _esEdicion ? 'Actualizar' : 'Registrar Videojuego',
                icon: CupertinoIcons.checkmark_alt_circle,
                onPressed: _guardar,
              ),
            ],
          ),
        ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: AppTheme.textPrimary,
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppTheme.textPrimary,
      ),
    );
  }

  Widget _buildField(
    String label,
    TextEditingController controller,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        const SizedBox(height: 8),
        CupertinoTextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          prefix: Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Icon(icon, color: AppTheme.textSecondary, size: 20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: AppTheme.inputDecoration,
        ),
      ],
    );
  }
}
