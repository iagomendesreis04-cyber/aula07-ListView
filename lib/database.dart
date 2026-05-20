import 'package:cineflutter/model/filme_model.dart';

class Database {
  static List<Filme> getFilmes() {
    final List<Filme> filmes = [
      Filme(
        titulo: 'Matrix',
        sinopse: 'Um hacker descobre a realidade...',
        anoLancamento: 1999,
        imdb: 8.7,
      ),
      Filme(
        titulo: 'Interstellar',
        sinopse: 'Viagem espacial e relatividade...',
        anoLancamento: 2014,
        imdb: 8.7,
      ),
      Filme(
        titulo: 'O Poderoso Chefão',
        sinopse: 'A história da família Corleone...',
        anoLancamento: 1972,
        imdb: 9.2,
      ),
      Filme(
        titulo: 'A Origem',
        sinopse: 'Um ladrão que rouba segredos dos sonhos...',
        anoLancamento: 2010,
        imdb: 8.8,
      ),
      Filme(
        titulo: 'Clube da Luta',
        sinopse: 'Um homem insatisfeito forma um clube de luta...',
        anoLancamento: 1999,
        imdb: 8.8,
      ),
      Filme(
        titulo: 'Forrest Gump',
        sinopse: 'A vida de um homem simples que presenciou grandes eventos...',
        anoLancamento: 1994,
        imdb: 8.8,
      ),
      Filme(
        titulo: 'O Cavaleiro das Trevas',
        sinopse: 'Batman enfrenta o Coringa em Gotham City...',
        anoLancamento: 2008,
        imdb: 9.0,
      ),
      Filme(
        titulo: 'Gladiador',
        sinopse: 'Um general romano torna-se gladiador para vingar sua família...',
        anoLancamento: 2000,
        imdb: 8.5,
      ),
      Filme(
        titulo: 'Titanic',
        sinopse: 'Uma história de amor a bordo do navio Titanic...',
        anoLancamento: 1997,
        imdb: 7.9,
      ),
      Filme(
        titulo: 'Avatar',
        sinopse: 'Um soldado paralítico explora o planeta Pandora...',
        anoLancamento: 2009,
        imdb: 7.8,
      ),
      Filme(
        titulo: 'O Senhor dos Anéis: A Sociedade do Anel',
        sinopse: 'Um hobbit embarca em uma jornada para destruir o Um Anel...',
        anoLancamento: 2001,
        imdb: 8.8,
      ),
      Filme(
        titulo: 'O Senhor dos Anéis: As Duas Torres',
        sinopse: 'A jornada continua enquanto a guerra se aproxima...',
        anoLancamento: 2002,
        imdb: 8.7,
      ),
      Filme(
        titulo: 'O Senhor dos Anéis: O Retorno do Rei',
        sinopse: 'A batalha final pela Terra Média...',
        anoLancamento: 2003,
        imdb: 9.0,
      ),
      Filme(
        titulo: 'Pulp Fiction',
        sinopse: 'Histórias entrelaçadas no submundo de Los Angeles...',
        anoLancamento: 1994,
        imdb: 8.9,
      ),
      Filme(
        titulo: 'Whiplash',
        sinopse: 'Um jovem baterista enfrenta um professor exigente em busca da perfeição.',
        anoLancamento: 2014,
        imdb: 8.5,
      ),
    ];

    return filmes;
  }
}
