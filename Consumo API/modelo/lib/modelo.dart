class Liga {
  int id;
  String nome;
  String estadio;
  String pais;
  String cidade;
  String esporte;
 
  Liga({
    required this.id,
    required this.nome,
    required this.estadio,
    required this.pais,
    required this.cidade,
    required this.esporte,
  });
 
 
  factory Liga.fromJson(Map<String, dynamic> json) {
    return Liga(
      id: int.tryParse(json['idTeam']?.toString() ?? '0') ?? 0,
      nome: json['strTeam'] ?? 'Desconhecido',
      estadio: json['strStadium'] ?? 'Desconhecido',
      pais: json['strCountry'] ?? 'Desconhecido',
      cidade: json['strLocation'] ?? 'Desconhecida',
      esporte: json['strSport'] ?? 'Desconhecido',
    );
  }
 

  Map<String, dynamic> toJson() {
    return {
      'idTeam': id.toString(),
      'strTeam': nome,
      'strStadium': estadio,
      'strCountry': pais,
      'strLocation': cidade,
      'strSport': esporte,
    };
  }
 
  @override
  String toString() {
    return 'Time: $nome | Estádio: $estadio | Cidade: $cidade | País: $pais';
  }
}