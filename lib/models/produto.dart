class Produto {
  final int id;
  final String nome;
  final String? descricao;
  final double preco;
  final String dataAtualizado;

  Produto({
    required this.id,
    required this.nome,
    this.descricao,
    required this.preco,
    required this.dataAtualizado,
  });

  factory Produto.fromJson(Map<String, dynamic> json) {
    return Produto(
      id: json['id'],
      nome: json['nome'],
      descricao: json['descricao'],
      preco: (json['preco'] as num).toDouble(),
      dataAtualizado: json['data_atualizado'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'descricao': descricao,
      'preco': preco,
      'data_atualizado': dataAtualizado,
    };
  }
}
