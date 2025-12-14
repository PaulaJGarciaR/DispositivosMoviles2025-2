import 'package:flutter/material.dart';
import 'package:segundo_parcial/model/pokemon_model.dart';

class PokemonDetailScreen extends StatelessWidget {
  static const String name = 'pokemon_detail_screen';

  final PokemonModel pokemon;

  const PokemonDetailScreen({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: Text(pokemon.name.toUpperCase()),
        backgroundColor: Colors.redAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Imagen principal
            Center(
              child: Image.network(
                pokemon.image,
                height: size.height * 0.25,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 20),

            // Nombre e ID
            Text(
              "${pokemon.name.toUpperCase()} (#${pokemon.id})",
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Tipos
            Text(
              "Tipo(s): ${pokemon.types.join(' / ')}",
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Sprites
            const Text(
              "Sprites:",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                if (pokemon.backDefault.isNotEmpty)
                  spriteCard("Back Default", pokemon.backDefault),

                if (pokemon.backShiny.isNotEmpty)
                  spriteCard("Back Shiny", pokemon.backShiny),

                if (pokemon.frontShiny.isNotEmpty)
                  spriteCard("Front Shiny", pokemon.frontShiny),
              ],
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Widget reutilizable para cada sprite
  Widget spriteCard(String title, String url) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontSize: 14)),
        const SizedBox(height: 8),
        Image.network(
          url,
          width: 100,
          height: 100,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const Icon(Icons.error, size: 40),
        ),
      ],
    );
  }
}
