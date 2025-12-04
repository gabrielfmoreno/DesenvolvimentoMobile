 Projeto Final – Desenvolvimento Mobile II

Aplicativo Flutter conectado a uma API RESTful para gerenciamento de Clientes e Produtos, contendo telas de listagem, criação, edição e exclusão.
O projeto segue arquitetura organizada, validações, rotas bem definidas e integração completa com back-end via HTTP.

 Funcionalidades
 Clientes

Listar clientes

Criar novo cliente

Editar cliente existente

Excluir cliente

Exibir foto via URL (caso preenchida)

 Produtos

Listar produtos

Criar novo produto

Editar produto

Excluir produto

Tecnologias Utilizadas

Flutter 3.x

Dart

HTTP package

Material Design

Arquitetura organizada com:

models/

repositories/

screens/

widgets/

utils/validators.dart

 Como Executar o Projeto
 1. Clonar o repositório
git clone https://github.com/SEU-USUARIO/seu-projeto.git
cd seu-projeto

 2. Instalar dependências
flutter pub get

 3. Configurar a URL da API

Edite o arquivo:
lib/core/constants.dart

class Constants {
  static const String apiUrl = "http://SEU-IP-OU-LOCALHOST:3000";
}


 Se estiver testando no emulador Android, use:

http://10.0.2.2:3000

4. Executar o aplicativo
flutter run


Se estiver no VSCode, pode usar F5.

 Estrutura de Pastas
lib/
 ├─ main.dart
 ├─ app_router.dart
 ├─ core/
 │   └─ constants.dart
 ├─ models/
 │   ├─ cliente.dart
 │   └─ produto.dart
 ├─ repositories/
 │   ├─ cliente_repository.dart
 │   └─ produto_repository.dart
 ├─ screens/
 │   ├─ home_screen.dart
 │   ├─ clientes/
 │   │   ├─ clientes_list_screen.dart
 │   │   └─ cliente_form_screen.dart
 │   └─ produtos/
 │       ├─ produtos_list_screen.dart
 │       └─ produto_form_screen.dart
 ├─ widgets/
 │   ├─ card_cliente.dart
 │   └─ card_produto.dart
 └─ utils/
     └─ validators.dart

 Validações incluídas

Nome e sobrenome aceitam somente letras

Email com formato válido

Idade somente números

Preço apenas números e decimal

 Testes Recomendados

Criar cliente 

Editar cliente 

Excluir cliente 

Criar produto 

Editar produto 

Excluir produto 

Verificar foto carregando via URL 