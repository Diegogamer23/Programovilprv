import 'package:flutter/material.dart';

/// Envoltura visual de un campo del formulario CONEVAL: muestra el título de la
/// pregunta y debajo el control (input, dropdown, chips, etc.).
///
/// Es un widget presentacional puro: no conoce el estado de la encuesta, solo
/// recibe el [titulo] y el [control] ya construido por la pantalla.
class ConevalField extends StatelessWidget {
  final String titulo;
  final Widget control;

  const ConevalField({super.key, required this.titulo, required this.control});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 17),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.w600, height: 1.3),
        ),
        const SizedBox(height: 7),
        control,
      ],
    ),
  );
}

/// Tarjeta que agrupa un bloque de campos del formulario CONEVAL bajo un título
/// y una descripción opcional.
///
/// Igual que [ConevalField], es presentacional: la pantalla le pasa los
/// [children] ya armados y este widget solo los acomoda con el estilo común.
class ConevalSection extends StatelessWidget {
  final String titulo;
  final String? descripcion;
  final List<Widget> children;

  const ConevalSection({
    super.key,
    required this.titulo,
    this.descripcion,
    required this.children,
  });

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFECE1DA)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        if (descripcion != null) ...[
          const SizedBox(height: 5),
          Text(
            descripcion!,
            style: const TextStyle(
              color: Color(0xFF807671),
              fontSize: 12,
              height: 1.4,
            ),
          ),
        ],
        const SizedBox(height: 16),
        ...children,
      ],
    ),
  );
}
