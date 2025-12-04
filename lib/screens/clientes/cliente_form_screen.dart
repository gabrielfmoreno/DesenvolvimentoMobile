import 'package:flutter/material.dart';
import '../../models/cliente.dart';
import '../../repositories/cliente_repository.dart';
import '../../utils/validators.dart';

class ClienteFormScreen extends StatefulWidget {
  final Cliente? cliente;

  const ClienteFormScreen({super.key, this.cliente});

  @override
  State<ClienteFormScreen> createState() => _ClienteFormScreenState();
}

class _ClienteFormScreenState extends State<ClienteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _repo = ClienteRepository();

  late TextEditingController nomeController;
  late TextEditingController sobrenomeController;
  late TextEditingController emailController;
  late TextEditingController idadeController;
  late TextEditingController fotoController;

  @override
  void initState() {
    super.initState();

    nomeController = TextEditingController(text: widget.cliente?.nome ?? '');
    sobrenomeController = TextEditingController(text: widget.cliente?.sobrenome ?? '');
    emailController = TextEditingController(text: widget.cliente?.email ?? '');
    idadeController = TextEditingController(text: widget.cliente?.idade.toString() ?? '');
    fotoController = TextEditingController(text: widget.cliente?.foto ?? '');
  }

  @override
  void dispose() {
    nomeController.dispose();
    sobrenomeController.dispose();
    emailController.dispose();
    idadeController.dispose();
    fotoController.dispose();
    super.dispose();
  }

  Future<void> _salvar() async {
    if (!_formKey.currentState!.validate()) return;

    final novoCliente = Cliente(
      id: widget.cliente?.id ?? 0,
      nome: nomeController.text.trim(),
      sobrenome: sobrenomeController.text.trim(),
      email: emailController.text.trim(),
      idade: int.tryParse(idadeController.text) ?? 0,
      foto: fotoController.text.trim(),
    );

    if (widget.cliente == null) {
      await _repo.createCliente(novoCliente);
    } else {
      await _repo.updateCliente(novoCliente);
    }

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.cliente != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? "Editar Cliente" : "Novo Cliente")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nomeController,
                decoration: const InputDecoration(labelText: "Nome"),
                validator: validateNotEmpty,
              ),
              TextFormField(
                controller: sobrenomeController,
                decoration: const InputDecoration(labelText: "Sobrenome"),
              ),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "Email"),
                validator: validateNotEmpty,
              ),
              TextFormField(
                controller: idadeController,
                decoration: const InputDecoration(labelText: "Idade"),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: fotoController,
                decoration: const InputDecoration(labelText: "Foto (URL)"),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _salvar,
                child: Text(isEditing ? "Atualizar" : "Cadastrar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
