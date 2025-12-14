class PokemonModel {
  final int id;
  final String name;
  final String image;
  final List<String> types;

  //  Nuevos campos para detalles adicionales
  final String backDefault;
  final String backShiny;
  final String frontShiny;

  PokemonModel({
    required this.id,
    required this.name,
    required this.image,
    required this.types,
    required this.backDefault,
    required this.backShiny,
    required this.frontShiny,
  });

  factory PokemonModel.fromJsonMap(Map<String, dynamic> json) {
    return PokemonModel(
      id: json["id"] ?? 0,
      name: json["name"] ?? "Unknown",
      image: json["sprites"]?["front_default"] ?? "",

      // Tipos
      types: (json["types"] as List?)?.map((t) {
            return t["type"]["name"].toString();
          }).toList() ??
          [],

      // Nuevos sprites
      backDefault: json["sprites"]?["back_default"] ?? "",
      backShiny: json["sprites"]?["back_shiny"] ?? "",
      frontShiny: json["sprites"]?["front_shiny"] ?? "",
    );
  }
}
