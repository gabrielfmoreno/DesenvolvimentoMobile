// lib/screens/produtos/produtos_list_screen.dart
import 'package:flutter/material.dart';
import '../../models/produto.dart';
import '../../repositories/produto_repository.dart';
import '../../widgets/card_produto.dart';

class ProdutosListScreen extends StatefulWidget {
  const ProdutosListScreen({super.key});

  @override
  State<ProdutosListScreen> createState() => _ProdutosListScreenState();
}

class _ProdutosListScreenState extends State<ProdutosListScreen> {
  final ProdutoRepository _repo = ProdutoRepository();

  List<Produto> produtos = [];
  bool loading = false;

  @override
  void initState() {
    super.initState();
    carregarProdutos();
  }

  Future<void> carregarProdutos() async {
    setState(() => loading = true);

    final lista = await _repo.getProdutos();

    setState(() {
      produtos = lista;
      loading = false;
    });
  }

  Future<void> removerProduto(int id) async {
    await _repo.deleteProduto(id);
    carregarProdutos(); // recarrega após remover
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Produtos")),
      body: RefreshIndicator(
        onRefresh: carregarProdutos,
        child: loading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: produtos.length,
                itemBuilder: (context, i) {
                  final p = produtos[i];
                  return CardProduto(
                    produto: p,
                    onDelete: () => removerProduto(p.id),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, "/produto_form").then(
            (_) => carregarProdutos(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
