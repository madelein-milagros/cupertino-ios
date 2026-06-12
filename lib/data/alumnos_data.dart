import '../models/alumno.dart';

class AlumnosData {
  static final List<Alumno> alumnos = [
    Alumno(
      nombre: 'Mayela Ticona',
      correo: 'mayela.ticona@tecsup.edu.pe',
      telefono: '987654321',
      edad: 21,
      direccion: 'Av. Los Ficus 123, Santa Anita',
      carrera: 'Diseño y Desarrollo de Software',
      ciclo: 'VI',
    ),
    Alumno(
      nombre: 'David Carhuaz',
      correo: 'david.carhuaz@tecsup.edu.pe',
      telefono: '912345678',
      edad: 22,
      direccion: 'Jr. Las Flores 456, Ate',
      carrera: 'Diseño y Desarrollo de Software',
      ciclo: 'VI',
    ),
    Alumno(
      nombre: 'Emerson Flores',
      correo: 'emerson.flores@tecsup.edu.pe',
      telefono: '923456789',
      edad: 20,
      direccion: 'Calle Sol 789, La Molina',
      carrera: 'Diseño y Desarrollo de Software',
      ciclo: 'IV',
    ),
    Alumno(
      nombre: 'Laura Meléndez',
      correo: 'laura.melendez@tecsup.edu.pe',
      telefono: '934567890',
      edad: 35,
      direccion: 'Av. Aviación 2100, San Borja',
      carrera: 'Ingeniería de Software',
      ciclo: 'X',
    ),
  ];

  static void agregarAlumno(Alumno alumno) {
    alumnos.add(alumno);
  }

  static void eliminarAlumno(Alumno alumno) {
    alumnos.remove(alumno);
  }

  /// Devuelve un mapa con el conteo de alumnos por carrera (para estadísticas)
  static Map<String, int> totalPorCarrera() {
    final Map<String, int> resultado = {};
    for (final a in alumnos) {
      resultado[a.carrera] = (resultado[a.carrera] ?? 0) + 1;
    }
    return resultado;
  }
}