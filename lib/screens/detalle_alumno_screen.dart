import 'package:flutter/cupertino.dart';
import '../models/alumno.dart';
import '../data/alumnos_data.dart';

class DetalleAlumnoScreen extends StatelessWidget {
  final Alumno alumno;

  const DetalleAlumnoScreen({super.key, required this.alumno});

  void _confirmarEliminar(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('Eliminar alumno'),
        content: Text('¿Seguro que deseas eliminar a ${alumno.nombre}?'),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.pop(ctx),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            child: const Text('Eliminar'),
            onPressed: () {
              AlumnosData.eliminarAlumno(alumno);
              Navigator.pop(ctx); // cierra el dialog
              Navigator.pop(context); // vuelve al listado
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFFFC6F4),
      navigationBar: CupertinoNavigationBar(
        backgroundColor: const Color(0xFF131A36),
        middle: const Text('Detalle del Alumno', style: TextStyle(color: CupertinoColors.white)),
        previousPageTitle: 'Atrás',
        border: null,
        trailing: GestureDetector(
          onTap: () => _confirmarEliminar(context),
          child: const Icon(CupertinoIcons.delete, color: CupertinoColors.destructiveRed),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Color(0xFF765CB2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(CupertinoIcons.person_fill, size: 50, color: CupertinoColors.white),
              ),
              const SizedBox(height: 12),
              Text(
                alumno.nombre,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF131A36)),
              ),
              const SizedBox(height: 4),
              Text(
                '${alumno.carrera} - Ciclo ${alumno.ciclo}',
                style: const TextStyle(color: Color(0xFF3B366E)),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _fila(CupertinoIcons.mail, 'Correo', alumno.correo),
                    _divider(),
                    _fila(CupertinoIcons.phone, 'Teléfono', alumno.telefono),
                    _divider(),
                    _fila(CupertinoIcons.gift, 'Edad', '${alumno.edad} años'),
                    _divider(),
                    _fila(CupertinoIcons.home, 'Dirección', alumno.direccion),
                    _divider(),
                    _fila(CupertinoIcons.book, 'Carrera', alumno.carrera),
                    _divider(),
                    _fila(CupertinoIcons.number, 'Ciclo', alumno.ciclo),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _divider() {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      color: const Color(0xFFFFC6F4),
    );
  }

  Widget _fila(IconData icon, String label, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF765CB2)),
          const SizedBox(width: 12),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF131A36))),
          Expanded(
            child: Text(
              valor,
              textAlign: TextAlign.right,
              style: const TextStyle(color: Color(0xFF3B366E)),
            ),
          ),
        ],
      ),
    );
  }
}
