import 'package:flutter/cupertino.dart';
import '../data/alumnos_data.dart';
import '../models/alumno.dart';
import 'detalle_alumno_screen.dart';

class ListarAlumnoScreen extends StatefulWidget {
  const ListarAlumnoScreen({super.key});

  @override
  State<ListarAlumnoScreen> createState() => _ListarAlumnoScreenState();
}

class _ListarAlumnoScreenState extends State<ListarAlumnoScreen> {
  String _busqueda = '';

  @override
  Widget build(BuildContext context) {
    final alumnos = AlumnosData.alumnos.where((a) {
      return a.nombre.toLowerCase().contains(_busqueda.toLowerCase());
    }).toList();

    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFFFC6F4),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF131A36),
        middle: Text('Listado de Alumnos', style: TextStyle(color: CupertinoColors.white)),
        previousPageTitle: 'Atrás',
        border: null,
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: CupertinoSearchTextField(
                placeholder: 'Buscar alumno...',
                onChanged: (value) => setState(() => _busqueda = value),
              ),
            ),
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF3B366E),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(CupertinoIcons.group_solid, color: CupertinoColors.white, size: 26),
                  const SizedBox(width: 10),
                  Text(
                    'Total de alumnos: ${AlumnosData.alumnos.length}',
                    style: const TextStyle(
                      color: CupertinoColors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: alumnos.isEmpty
                  ? const Center(child: Text('No se encontraron alumnos'))
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: alumnos.length,
                      itemBuilder: (context, index) {
                        final a = alumnos[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              CupertinoPageRoute(
                                builder: (_) => DetalleAlumnoScreen(alumno: a),
                              ),
                            ).then((_) => setState(() {}));
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: CupertinoColors.white,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF765CB2),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(CupertinoIcons.person_fill, color: CupertinoColors.white, size: 20),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        a.nombre,
                                        style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF131A36)),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${a.carrera} - Ciclo ${a.ciclo}',
                                        style: const TextStyle(fontSize: 12, color: Color(0xFF3B366E)),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(CupertinoIcons.chevron_forward, color: Color(0xFFCD89FA)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
