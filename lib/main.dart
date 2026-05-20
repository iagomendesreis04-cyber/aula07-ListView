import 'package:flutter/material.dart';
import 'package:cineflutter/model/filme_model.dart';
import 'package:cineflutter/database.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final List<Filme> filmes = Database.getFilmes();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A1A1A),
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Color(0xFFE53935),
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('FlutterFix'),
        ),
        body: ListView.builder(
          itemCount: filmes.length,
          itemBuilder: (context, index) {
            final filme = filmes[index];

            // Desafio 1: cor da estrela baseada na nota
            final Color starColor =
                filme.imdb > 8.5 ? Colors.amber : Colors.grey;

            return ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFFE53935),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.movie,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              title: Text(
                filme.titulo,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              subtitle: Text(
                '${filme.anoLancamento}',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),
              trailing: Text(
                '${filme.imdb}',
                style: TextStyle(
                  color: const Color(0xFFE53935),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                print('Clicou em ${filme.titulo}');
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Clicou em ${filme.titulo}'),
                    duration: const Duration(seconds: 1),
                    backgroundColor: const Color(0xFFE53935),
                  ),
                );
              },
              // Desafio 2: LongPress
              onLongPress: () {
                print('Você clicou LongPress no filme ${filme.titulo}');
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content:
                        Text('Você clicou LongPress no filme ${filme.titulo}'),
                    duration: const Duration(seconds: 2),
                    backgroundColor: Colors.grey[800],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
