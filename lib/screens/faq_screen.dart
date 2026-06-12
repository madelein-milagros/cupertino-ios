import 'package:flutter/cupertino.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  final List<Map<String, String>> faqs = const [
    {
      'pregunta': '¿Cómo registro un alumno?',
      'respuesta': 'Ve al dashboard, presiona "Registrar Alumno", llena el formulario y presiona "Guardar".'
    },
    {
      'pregunta': '¿Dónde veo el total de alumnos?',
      'respuesta': 'En "Listar Alumnos" se muestra el total arriba, y también en el dashboard junto con el resumen por carrera.'
    },
    {
      'pregunta': '¿Puedo ver el detalle de un alumno?',
      'respuesta': 'Sí, toca cualquier alumno en el listado para ver su información completa.'
    },
    {
      'pregunta': '¿Puedo eliminar un alumno?',
      'respuesta': 'Sí, dentro del detalle del alumno presiona el ícono de basurero y confirma.'
    },
    {
      'pregunta': '¿Cómo cierro sesión?',
      'respuesta': 'En el dashboard presiona el botón "Cerrar sesión" y confirma la acción.'
    },
  ];

  int? _expandido;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFFFC6F4),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF131A36),
        middle: Text('Preguntas Frecuentes', style: TextStyle(color: CupertinoColors.white)),
        previousPageTitle: 'Atrás',
        border: null,
      ),
      child: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: faqs.length,
          itemBuilder: (context, index) {
            final faq = faqs[index];
            final expandido = _expandido == index;
            return GestureDetector(
              onTap: () {
                setState(() => _expandido = expandido ? null : index);
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(CupertinoIcons.question_circle, color: Color(0xFF765CB2)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            faq['pregunta']!,
                            style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF131A36)),
                          ),
                        ),
                        Icon(
                          expandido ? CupertinoIcons.chevron_up : CupertinoIcons.chevron_down,
                          color: const Color(0xFFCD89FA),
                          size: 18,
                        ),
                      ],
                    ),
                    if (expandido) ...[
                      const SizedBox(height: 10),
                      Text(
                        faq['respuesta']!,
                        style: const TextStyle(color: Color(0xFF3B366E)),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}