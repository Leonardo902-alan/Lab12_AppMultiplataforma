import 'package:flutter/cupertino.dart';
import 'package:gamezone_store/routes.dart';
import 'package:gamezone_store/theme/app_theme.dart';
import 'package:gamezone_store/widgets/custom_button.dart';

/// Pantalla de inicio de sesión estilo iPhone.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usuarioController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _usuarioController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// Valida credenciales: usuario admin, contraseña 1234.
  void _iniciarSesion() {
    final usuario = _usuarioController.text.trim();
    final password = _passwordController.text.trim();

    // Validación: campos no vacíos.
    if (usuario.isEmpty || password.isEmpty) {
      _mostrarAlerta('Error', 'Por favor complete todos los campos.');
      return;
    }

    setState(() => _isLoading = true);

    // Simular pequeña demora para efecto de carga.
    Future.delayed(const Duration(milliseconds: 800), () {
      if (!mounted) return;
      setState(() => _isLoading = false);

      if (usuario == 'admin' && password == '1234') {
        Navigator.pushReplacementNamed(context, AppRoutes.main);
      } else {
        _mostrarAlerta(
          'Credenciales incorrectas',
          'Usuario o contraseña inválidos.\n\nUsuario: admin\nContraseña: 1234',
        );
      }
    });
  }

  /// Muestra un CupertinoAlertDialog.
  void _mostrarAlerta(String titulo, String mensaje) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text(titulo),
        content: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(mensaje),
        ),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.background,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 60),

              // Logo de GameZone Store.
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.primaryBlue, AppTheme.lightBlue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.4),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(
                  CupertinoIcons.game_controller_solid,
                  size: 52,
                  color: CupertinoColors.white,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'GameZone Store',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Inicia sesión para continuar',
                style: TextStyle(
                  fontSize: 15,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 48),

              // Campo Usuario.
              _buildLabel('Usuario'),
              const SizedBox(height: 8),
              CupertinoTextField(
                controller: _usuarioController,
                placeholder: 'Ingrese su usuario',
                prefix: const Padding(
                  padding: EdgeInsets.only(left: 12),
                  child: Icon(
                    CupertinoIcons.person,
                    color: AppTheme.textSecondary,
                    size: 20,
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
                decoration: AppTheme.inputDecoration,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 20),

              // Campo Contraseña.
              _buildLabel('Contraseña'),
              const SizedBox(height: 8),
              CupertinoTextField(
                controller: _passwordController,
                placeholder: 'Ingrese su contraseña',
                obscureText: _obscurePassword,
                prefix: const Padding(
                  padding: EdgeInsets.only(left: 12),
                  child: Icon(
                    CupertinoIcons.lock,
                    color: AppTheme.textSecondary,
                    size: 20,
                  ),
                ),
                suffix: CupertinoButton(
                  padding: const EdgeInsets.only(right: 8),
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                  child: Icon(
                    _obscurePassword
                        ? CupertinoIcons.eye_slash
                        : CupertinoIcons.eye,
                    color: AppTheme.textSecondary,
                    size: 20,
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
                decoration: AppTheme.inputDecoration,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _iniciarSesion(),
              ),
              const SizedBox(height: 36),

              // Botón Iniciar Sesión.
              CustomButton(
                label: 'Iniciar Sesión',
                icon: CupertinoIcons.arrow_right_circle,
                isLoading: _isLoading,
                onPressed: _iniciarSesion,
              ),
              const SizedBox(height: 24),

              // Hint de credenciales para el laboratorio.
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(
                      CupertinoIcons.info_circle,
                      color: AppTheme.primaryBlue,
                      size: 20,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Demo: admin / 1234',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppTheme.textPrimary,
        ),
      ),
    );
  }
}
