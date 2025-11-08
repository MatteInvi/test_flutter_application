


class Ticket {
  final int id;
  final String titolo;
  final String nomeProdotto;
  final DateTime dataCreazione;
  final String stato;


  Ticket({
    required this.id,
    required this.titolo,
    required this.nomeProdotto,
    required this.dataCreazione,
    required this.stato,

  });

factory Ticket.fromJson(Map<String, dynamic> json) {
  return Ticket(
    id: json['id'] ?? 0,
    titolo: json['titolo'] ?? '—',
    nomeProdotto: json['nomeProdotto'] ?? '—',
    dataCreazione: json['dataCreazione'] != null
        ? DateTime.parse(json['dataCreazione'])
        : DateTime.now(),
    stato: json['stato'] ?? 'Sconosciuto',


  );
}

  Map<String, dynamic> toJson() => {
        'id': id,
        'titolo': titolo,
        'nomeProdotto': nomeProdotto,
        'dataCreazione': dataCreazione.toIso8601String(),
        'stato': stato,
      };
}

class Nota {
  final int id;
  final String testo;

  Nota({required this.id, required this.testo});

  factory Nota.fromJson(Map<String, dynamic> json) => Nota(
        id: json['id'],
        testo: json['testo'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'testo': testo,
      };
}

class User {
  final int id;
  final String username;

  User({required this.id, required this.username});

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id'],
        username: json['username'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'username': username,
      };
}

class Category {
  final int id;
  final String nome;

  Category({required this.id, required this.nome});

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json['id'],
        nome: json['nome'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'nome': nome,
      };
}
