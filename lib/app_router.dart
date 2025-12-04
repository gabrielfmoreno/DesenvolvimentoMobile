import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/clientes/clientes_list_screen.dart';
import 'screens/clientes/cliente_form_screen.dart';
import 'screens/produtos/produtos_list_screen.dart';
import 'screens/produtos/produto_form_screen.dart';
import 'models/cliente.dart';
import 'models/produto.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Tela inicial
      case '/':
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      // Clientes
      case '/clientes':
        return MaterialPageRoute(builder: (_) => const ClientesListScreen());

      case '/cliente_form':
        final cliente = settings.arguments as Cliente?;
        return MaterialPageRoute(
          builder: (_) => ClienteFormScreen(cliente: cliente),
        );

      // Produtos
      case '/produtos':
        return MaterialPageRoute(builder: (_) => const ProdutosListScreen());

      case '/produto_form':
        final produto = settings.arguments as Produto?;
        return MaterialPageRoute(
          builder: (_) => ProdutoFormScreen(produto: produto),
        );

      // Rota padrão caso não exista
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Rota não encontrada')),
          ),
        );
    }
  }
}
