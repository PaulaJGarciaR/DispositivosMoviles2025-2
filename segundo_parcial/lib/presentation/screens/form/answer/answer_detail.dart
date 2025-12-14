import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AnswerDetail extends StatelessWidget {
  final Map<String, dynamic> formData;

  const AnswerDetail({super.key, required this.formData});

  @override
  Widget build(BuildContext context) {
    final nombre = formData['nombre'] ?? "Sin nombre";
    final apellido = formData['apellido'] ?? "Sin apellido";
    final grado = formData['grado'] ?? "Sin grado";
    final genero = formData['genero'] ?? "Sin género";
    final imageUrl = formData['imageUrl'] ?? "";

    final List areas = (formData['areasFavoritas'] is List)
        ? formData['areasFavoritas']
        : [];

    final aceptaTerminos = formData['aceptaTerminos'] ?? false;

    String fecha = "Sin fecha";
    try {
      if (formData['timestamp'] != null) {
        final Timestamp timestamp = formData['timestamp'];
        fecha = timestamp.toDate().toString().substring(0, 19);
      }
    } catch (_) {
      fecha = "Fecha inválida";
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle del formulario"),
        backgroundColor: const Color(0xFFC3ADFF),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      nombre,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      apellido,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                _row("Grado", grado),
                _row("Género", genero),

                const SizedBox(height: 16),
                const Text(
                  "Áreas favoritas:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(areas.isEmpty ? "Ninguna" : areas.join(", ")),

                const SizedBox(height: 16),
                Text("Términos aceptados: ${aceptaTerminos ? 'Sí' : 'No'}"),

                const SizedBox(height: 20),

                // 🔥 IMAGEN
                if (imageUrl.isNotEmpty) ...[
                  const Text(
                    "Imagen:",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        imageUrl,
                        height: 200,
                        width: 200,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) {
                          return Container(
                            height: 200,
                            width: 200,
                            color: Colors.grey[300],
                            child: const Icon(Icons.broken_image, size: 50),
                          );
                        },
                      ),
                    ),
                  ),
                ] else ...[
                  const Text("No hay imagen disponible"),
                ],

                const SizedBox(height: 20),
                Text(
                  "Fecha: $fecha",
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text("$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
