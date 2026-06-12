import 'package:flutter/cupertino.dart';
import '../models/alumno.dart';
import '../data/alumnos_data.dart';

class RegistrarAlumnoScreen extends StatefulWidget {
  const RegistrarAlumnoScreen({super.key});

  @override
  State<RegistrarAlumnoScreen> createState() => _RegistrarAlumnoScreenState();
}

class _RegistrarAlumnoScreenState extends State<RegistrarAlumnoScreen> {
  final _nombreCtrl = TextEditingController();
  final _correoCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();
  final _edadCtrl = TextEditingController();
  final _direccionCtrl = TextEditingController();
  final _carreraCtrl = TextEditingController();
  final _cicloCtrl = TextEditingController();

  String? _error;

  Widget _campo({
    required TextEditingController controller,
    required String placeholder,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: CupertinoTextField(
        controller: controller,
        placeholder: placeholder,
        keyboardType: keyboardType,
        prefix: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Icon(icon, color: const Color(0xFF765CB2)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: CupertinoColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _guardar() {
    if (_nombreCtrl.text.isEmpty ||
        _correoCtrl.text.isEmpty ||
        _telefonoCtrl.text.isEmpty ||
        _edadCtrl.text.isEmpty ||
        _direccionCtrl.text.isEmpty ||
        _carreraCtrl.text.isEmpty ||
        _cicloCtrl.text.isEmpty) {
      setState(() => _error = 'Completa todos los campos');
      return;
    }

    if (!_correoCtrl.text.contains('@')) {
      setState(() => _error = 'Correo no válido');
      return;
    }

    final edad = int.tryParse(_edadCtrl.text);
    if (edad == null) {
      setState(() => _error = 'La edad debe ser un número');
      return;
    }

    final nuevo = Alumno(
      nombre: _nombreCtrl.text,
      correo: _correoCtrl.text,
      telefono: _telefonoCtrl.text,
      edad: edad,
      direccion: _direccionCtrl.text,
      carrera: _carreraCtrl.text,
      ciclo: _cicloCtrl.text,
    );

    AlumnosData.agregarAlumno(nuevo);

    setState(() => _error = null);

    _nombreCtrl.clear();
    _correoCtrl.clear();
    _telefonoCtrl.clear();
    _edadCtrl.clear();
    _direccionCtrl.clear();
    _carreraCtrl.clear();
    _cicloCtrl.clear();

    showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('Éxito'),
        content: const Text('Alumno registrado correctamente ✅'),
        actions: [
          CupertinoDialogAction(
            child: const Text('OK'),
            onPressed: () => Navigator.pop(ctx),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFFFC6F4),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF131A36),
        middle: Text('Registrar Alumno', style: TextStyle(color: CupertinoColors.white)),
        previousPageTitle: 'Atrás',
        border: null,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _campo(controller: _nombreCtrl, placeholder: 'Nombre completo', icon: CupertinoIcons.person),
              _campo(controller: _correoCtrl, placeholder: 'Correo', icon: CupertinoIcons.mail, keyboardType: TextInputType.emailAddress),
              _campo(controller: _telefonoCtrl, placeholder: 'Teléfono', icon: CupertinoIcons.phone, keyboardType: TextInputType.phone),
              _campo(controller: _edadCtrl, placeholder: 'Edad', icon: CupertinoIcons.gift, keyboardType: TextInputType.number),
              _campo(controller: _direccionCtrl, placeholder: 'Dirección', icon: CupertinoIcons.home),
              _campo(controller: _carreraCtrl, placeholder: 'Carrera', icon: CupertinoIcons.book),
              _campo(controller: _cicloCtrl, placeholder: 'Ciclo', icon: CupertinoIcons.number),

              if (_error != null) ...[
                Text(_error!, style: const TextStyle(color: CupertinoColors.destructiveRed, fontSize: 13)),
                const SizedBox(height: 10),
              ],

              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  color: const Color(0xFF131A36),
                  borderRadius: BorderRadius.circular(12),
                  onPressed: _guardar,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(CupertinoIcons.floppy_disk, color: CupertinoColors.white),
                      SizedBox(width: 8),
                      Text('Guardar', style: TextStyle(color: CupertinoColors.white, fontSize: 16)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
