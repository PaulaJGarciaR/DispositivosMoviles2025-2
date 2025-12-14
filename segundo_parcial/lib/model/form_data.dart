class FormData {
  final String nombre;
  final String apellido;
  final String grado;
  final String genero;
  final List<String> hobbies;
  final bool aceptaTerminos;
  final String imageUrl;

  FormData({
    required this.nombre,
    required this.apellido,
    required this.grado,
    required this.genero,
    required this.hobbies,
    required this.aceptaTerminos,
    required this.imageUrl,
  });
}
