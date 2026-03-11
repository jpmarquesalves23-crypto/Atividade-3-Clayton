import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Personagem {
  final String nome;
  final String classe;
  final int nivel;
  final double vida;

  Personagem.detalhado({
    required this.nome,
    required this.classe,
    required this.nivel,
    required this.vida,
  });

  factory Personagem.fromMap(Map<String, dynamic> map) {
    return Personagem.detalhado(
      nome: map['nome'] as String,
      classe: map['classe'] as String,
      nivel: map['nivel'] as int,
      vida: (map['vida'] as num).toDouble(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Card de Jogador RPG',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const PersonagemPage(),
    );
  }
}

class PersonagemPage extends StatefulWidget {
  const PersonagemPage({super.key});

  @override
  State<PersonagemPage> createState() => _PersonagemPageState();
}

class _PersonagemPageState extends State<PersonagemPage> {
  final Random _random = Random();
  Personagem? _personagem;

  final List<String> _nomes = ['Ayla', 'Thorin', 'Luna', 'Ragnar', 'Kael'];
  final List<String> _classes = ['Guerreiro', 'Mago', 'Arqueiro'];

  void _gerarPersonagemAleatorio() {
    final dadosBrutos = <String, dynamic>{
      'nome': _nomes[_random.nextInt(_nomes.length)],
      'classe': _classes[_random.nextInt(_classes.length)],
      'nivel': _random.nextInt(50) + 1,
      'vida': (_random.nextDouble() * 100).clamp(1, 100).toDouble(),
    };

    setState(() {
      _personagem = Personagem.fromMap(dadosBrutos);
    });
  }

  @override
  Widget build(BuildContext context) {
    final personagem = _personagem;
    final corBorda = personagem != null && personagem.vida < 20.0
        ? Colors.red
        : Colors.blue;

    return Scaffold(
      appBar: AppBar(title: const Text('Card de Jogador RPG')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: personagem == null
              ? const Text('Clique no botão para gerar um personagem.')
              : Container(
                  width: 320,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: corBorda, width: 3),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        personagem.nome,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text('Classe: ${personagem.classe}'),
                      Text('Nível: ${personagem.nivel}'),
                      Text('Vida: ${personagem.vida.toStringAsFixed(1)}'),
                    ],
                  ),
                ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _gerarPersonagemAleatorio,
        icon: const Icon(Icons.casino),
        label: const Text('Gerar Personagem Aleatório'),
      ),
    );
  }
}
