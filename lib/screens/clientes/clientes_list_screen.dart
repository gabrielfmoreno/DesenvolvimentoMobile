import 'package:flutter/material.dart';
import '../../models/cliente.dart';
import '../../repositories/cliente_repository.dart';
import '../../widgets/card_cliente.dart';

class ClientesListScreen extends StatefulWidget {
  const ClientesListScreen({super.key});

  @override
  State<ClientesListScreen> createState() => _ClientesListScreenState();
}

class _ClientesListScreenState extends State<ClientesListScreen> {
  final ClienteRepository _repo = ClienteRepository();
  List<Cliente> _clientes = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadClientes();
  }

  Future<void> _loadClientes() async {
    try {
      final lista = await _repo.getClientes();
      if (!mounted) return;
      setState(() {
        _clientes = lista;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao carregar clientes: $e')),
      );
    }
  }

  Future<void> _refresh() async {
    await _loadClientes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clientes'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _refresh,
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: _clientes.length,
                itemBuilder: (context, index) {
                  final c = _clientes[index];
                  return CardCliente(
                    cliente: c,
                    onEdit: () async {
                      await Navigator.pushNamed(context, '/cliente_form', arguments: c);
                      _loadClientes();
                    },
                    onDelete: () async {
                      await _repo.deleteCliente(c.id);
                      _loadClientes();
                    },
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(context, '/cliente_form');
          _loadClientes();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
