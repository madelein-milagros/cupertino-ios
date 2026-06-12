import 'package:flutter/cupertino.dart';
import '../data/alumnos_data.dart';
import 'login_screen.dart';
import 'perfil_screen.dart';
import 'registrar_alumno_screen.dart';
import 'listar_alumno_screen.dart';
import 'faq_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _cerrarSesion(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text('¿Seguro que deseas cerrar sesión?'),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.pop(ctx),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            child: const Text('Sí, salir'),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                CupertinoPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _opcionCard(BuildContext context, {
    required IconData icon,
    required String titulo,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: CupertinoColors.white,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.25),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 32, color: color),
            ),
            const SizedBox(height: 10),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: const Color(0xFF131A36),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalAlumnos = AlumnosData.alumnos.length;
    final porCarrera = AlumnosData.totalPorCarrera();

    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFFFC6F4),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF131A36),
        middle: Text('Dashboard', style: TextStyle(color: CupertinoColors.white)),
        border: null,
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Bienvenido(a) 👋',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF131A36),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Selecciona una opción para continuar',
                style: TextStyle(color: Color(0xFF3B366E)),
              ),
              const SizedBox(height: 16),

              // --- Resumen / estadísticas ---
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF3B366E), Color(0xFF765CB2)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(CupertinoIcons.group_solid, color: CupertinoColors.white, size: 28),
                        const SizedBox(width: 10),
                        Text(
                          'Total de alumnos: $totalAlumnos',
                          style: const TextStyle(
                            color: CupertinoColors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: porCarrera.entries.map((e) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: CupertinoColors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '${e.key}: ${e.value}',
                            style: const TextStyle(color: CupertinoColors.white, fontSize: 12),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    _opcionCard(
                      context,
                      icon: CupertinoIcons.person_fill,
                      titulo: 'Perfil',
                      color: const Color(0xFF3B366E),
                      onTap: () => Navigator.push(
                        context,
                        CupertinoPageRoute(builder: (_) => const PerfilScreen()),
                      ),
                    ),
                    _opcionCard(
                      context,
                      icon: CupertinoIcons.person_add_solid,
                      titulo: 'Registrar Alumno',
                      color: const Color(0xFF765CB2),
                      onTap: () => Navigator.push(
                        context,
                        CupertinoPageRoute(builder: (_) => const RegistrarAlumnoScreen()),
                      ),
                    ),
                    _opcionCard(
                      context,
                      icon: CupertinoIcons.list_bullet,
                      titulo: 'Listar Alumnos',
                      color: const Color(0xFFCD89FA),
                      onTap: () => Navigator.push(
                        context,
                        CupertinoPageRoute(builder: (_) => const ListarAlumnoScreen()),
                      ),
                    ),
                    _opcionCard(
                      context,
                      icon: CupertinoIcons.question_circle_fill,
                      titulo: 'Preguntas Frecuentes',
                      color: const Color(0xFF131A36),
                      onTap: () => Navigator.push(
                        context,
                        CupertinoPageRoute(builder: (_) => const FaqScreen()),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  color: const Color(0xFF131A36),
                  borderRadius: BorderRadius.circular(12),
                  onPressed: () => _cerrarSesion(context),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(CupertinoIcons.square_arrow_right, color: CupertinoColors.white),
                      SizedBox(width: 8),
                      Text('Cerrar sesión', style: TextStyle(color: CupertinoColors.white)),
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
