import 'package:flutter/material.dart';
import '../models/produto.dart';

class CardProduto extends StatelessWidget {
  final Produto produto;
  final VoidCallback onDelete;

  const CardProduto({
    super.key,
    required this.produto,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(
          produto.nome,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Text("Preço: R\$ ${produto.preco.toStringAsFixed(2)}"),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
        onTap: () {
          Navigator.pushNamed(
            context,
            "/produto_form",
            arguments: produto,
          );
        },
      ),
    );
  }
}
