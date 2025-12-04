const express = require('express');
const app = express();
app.use(express.json());

// Produtos
let produtos = [
  { id: 1, nome: 'Produto 1', descricao: 'Descrição 1', preco: 10.0, data_atualizado: new Date().toISOString() },
  { id: 2, nome: 'Produto 2', descricao: 'Descrição 2', preco: 20.0, data_atualizado: new Date().toISOString() },
];

// GET todos os produtos
app.get('/produtos', (req, res) => {
  res.json(produtos);
});

// POST novo produto
app.post('/produtos', (req, res) => {
  const { nome, descricao, preco } = req.body;
  if (!nome || preco == null) {
    return res.status(400).json({ error: 'Nome e preço são obrigatórios' });
  }
  const novo = {
    id: produtos.length + 1,
    nome,
    descricao: descricao || '',
    preco: parseFloat(preco),
    data_atualizado: new Date().toISOString(),
  };
  produtos.push(novo);
  res.json(novo);
});

// PUT atualizar produto
app.put('/produtos/:id', (req, res) => {
  const id = parseInt(req.params.id);
  const index = produtos.findIndex(p => p.id === id);
  if (index === -1) return res.status(404).json({ error: 'Produto não encontrado' });

  const { nome, descricao, preco } = req.body;
  produtos[index] = {
    id,
    nome: nome || produtos[index].nome,
    descricao: descricao ?? produtos[index].descricao,
    preco: preco != null ? parseFloat(preco) : produtos[index].preco,
    data_atualizado: new Date().toISOString(),
  };
  res.json(produtos[index]);
});

// DELETE produto
app.delete('/produtos/:id', (req, res) => {
  const id = parseInt(req.params.id);
  produtos = produtos.filter(p => p.id !== id);
  res.sendStatus(204);
});

// Clientes
let clientes = [
  { id: 1, nome: 'Cliente', sobrenome: 'Sobrenome', email: 'cliente1@email.com', idade: 30, foto: '' },
  { id: 2, nome: 'Cliente', sobrenome: 'Sobrenome', email: 'cliente2@email.com', idade: 25, foto: '' },
];

// GET todos os clientes
app.get('/clientes', (req, res) => {
  res.json(clientes);
});

// POST novo cliente
app.post('/clientes', (req, res) => {
  const { nome, sobrenome, email, idade, foto } = req.body;
  if (!nome || !sobrenome || !email || idade == null) {
    return res.status(400).json({ error: 'Todos os campos obrigatórios devem ser preenchidos' });
  }
  const novo = { id: clientes.length + 1, nome, sobrenome, email, idade: parseInt(idade), foto: foto || '' };
  clientes.push(novo);
  res.json(novo);
});

// PUT atualizar cliente
app.put('/clientes/:id', (req, res) => {
  const id = parseInt(req.params.id);
  const index = clientes.findIndex(c => c.id === id);
  if (index === -1) return res.status(404).json({ error: 'Cliente não encontrado' });

  const { nome, sobrenome, email, idade, foto } = req.body;
  clientes[index] = {
    id,
    nome: nome || clientes[index].nome,
    sobrenome: sobrenome || clientes[index].sobrenome,
    email: email || clientes[index].email,
    idade: idade != null ? parseInt(idade) : clientes[index].idade,
    foto: foto ?? clientes[index].foto,
  };
  res.json(clientes[index]);
});

// DELETE cliente
app.delete('/clientes/:id', (req, res) => {
  const id = parseInt(req.params.id);
  clientes = clientes.filter(c => c.id !== id);
  res.sendStatus(204);
});

// Servidor
app.listen(3000, () => console.log('Backend rodando em http://localhost:3000'));
