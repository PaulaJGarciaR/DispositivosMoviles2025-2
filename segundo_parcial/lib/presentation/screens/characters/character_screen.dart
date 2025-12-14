import 'package:flutter/material.dart';
import 'package:segundo_parcial/helpers/pokemon_petition.dart';
import 'package:segundo_parcial/model/pokemon_model.dart';
import 'package:segundo_parcial/presentation/widget/layout/drawer_widget.dart';
import 'package:segundo_parcial/presentation/screens/characters/pokemon_detail.dart';

class CharacterScreen extends StatefulWidget {
  static const String name = 'character_screen';
  const CharacterScreen({super.key});

  @override
  State<CharacterScreen> createState() => _CharacterScreenState();
}

class _CharacterScreenState extends State<CharacterScreen> {
  final petition = PokemonPetition();
  final List<PokemonModel> pokemons = [];
  final ScrollController _scrollController = ScrollController();

  // Colores de la paleta
  static const Color pastelYellow = Color(0xFFFFF8AD);
  static const Color pastelMint = Color(0xFFE0FFF4);
  static const Color pastelCream = Color(0xFFFFFAC7);
  static const Color pastelPurple = Color(0xFFC3ADFF);
  static const Color pastelPink = Color(0xFFFFC7BA);
  static const Color pastelRed = Color(0xFFFFB3BA); // Rojo pastel

  bool isLoading = false;
  int limit = 2;
  int offset = 0;

  @override
  void initState() {
    super.initState();
    _loadPokemons();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        _loadPokemons();
      }
    });
  }

  Future<void> _loadPokemons() async {
    if (isLoading) return;
    setState(() => isLoading = true);
    await Future.delayed(const Duration(seconds: 1));

    final newPokemons = await petition.getPokemons(
      limit: limit,
      offset: offset,
    );

    setState(() {
      pokemons.addAll(newPokemons);
      offset += limit;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pokémon List"),
        backgroundColor: pastelRed,
      ),
      drawer: DrawerWidget(),
      body: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(12),
        itemCount: pokemons.length + 1,
        itemBuilder: (context, index) {
          if (index == pokemons.length) {
            return const Padding(
              padding: EdgeInsets.all(20),
              child: Center(
                child: CircularProgressIndicator(color: pastelRed),
              ),
            );
          }

          final p = pokemons[index];

          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: pastelRed.withOpacity(0.5), width: 1.5),
            ),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PokemonDetailScreen(pokemon: p),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Imagen del Pokémon
                    Container(
                      decoration: BoxDecoration(
                        color: pastelYellow.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          p.image,
                          width: size.width * 0.20,
                          height: size.width * 0.20,
                          fit: BoxFit.contain,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return SizedBox(
                              width: size.width * 0.20,
                              height: size.width * 0.20,
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: pastelRed,
                                ),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              'assets/images/pokemon_error.png',
                              width: size.width * 0.20,
                              height: size.width * 0.20,
                              fit: BoxFit.cover,
                            );
                          },
                        ),
                      ),
                    ),
                    
                    const SizedBox(width: 16),

                    // Información del Pokémon
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.name.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: pastelRed,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(Icons.category, size: 14, color: pastelPink),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  p.types.join(' / '),
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey[700],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.tag, size: 14, color: pastelMint),
                              const SizedBox(width: 4),
                              Text(
                                "ID: ${p.id}",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Ícono de flecha
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: pastelRed.withOpacity(0.6),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}