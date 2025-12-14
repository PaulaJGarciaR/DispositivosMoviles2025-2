import 'package:dio/dio.dart';
import 'package:segundo_parcial/model/pokemon_model.dart';

class PokemonPetition {
  static const String baseUrl = "https://pokeapi.co/api/v2/pokemon";
  final Dio _dio = Dio();

  // Obtener detalles completos de un Pokémon
  Future<PokemonModel?> getPokemonInfo(String url) async {
    try {
      final response = await _dio.get(url);
      return PokemonModel.fromJsonMap(response.data);
    } catch (e) {
      print("❌ Error fetching Pokémon info: $e");
      return null;
    }
  }

  // Obtener Pokémon paginados
  Future<List<PokemonModel>> getPokemons({
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final response = await _dio.get(
        "$baseUrl?limit=$limit&offset=$offset",
      );

      final results = response.data['results'] as List;

      List<PokemonModel> pokemons = [];

      for (var item in results) {
        final pokemon = await getPokemonInfo(item['url']);
        if (pokemon != null) pokemons.add(pokemon);
      }

      return pokemons;
    } catch (e) {
      print("❌ Error fetching Pokémon list: $e");
      return [];
    }
  }
}
