import 'package:flutter/cupertino.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFFFC6F4),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF131A36),
        middle: Text('Perfil', style: TextStyle(color: CupertinoColors.white)),
        previousPageTitle: 'Atrás',
        border: null,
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
                child: const Icon(
                  CupertinoIcons.person_fill,
                  size: 60,
                  color: CupertinoColors.white,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Milagros Ramos Chamorro',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF131A36),
                ),
              ),
              const Text(
                'Administrador(a)',
                style: TextStyle(color: Color(0xFF3B366E)),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: const [
                    _InfoRow(icon: CupertinoIcons.mail, label: 'Correo', valor: 'milagros.ramos@tecsup.edu.pe'),
                    _Divider(),
                    _InfoRow(icon: CupertinoIcons.phone, label: 'Teléfono', valor: '987 654 321'),
                    _Divider(),
                    _InfoRow(icon: CupertinoIcons.gift, label: 'Edad', valor: '20 años'),
                    _Divider(),
                    _InfoRow(icon: CupertinoIcons.home, label: 'Dirección', valor: 'Av. Los Ficus 123, Santa Anita'),
                    _Divider(),
                    _InfoRow(icon: CupertinoIcons.book, label: 'Carrera', valor: 'Diseño y Desarrollo de Software'),
                    _Divider(),
                    _InfoRow(icon: CupertinoIcons.number, label: 'Ciclo', valor: 'VI'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      color: const Color(0xFFFFC6F4),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String valor;

  const _InfoRow({required this.icon, required this.label, required this.valor});

  @override
  Widget build(BuildContext context) {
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
