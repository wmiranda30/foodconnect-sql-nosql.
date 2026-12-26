
# 🍔 FoodConnect — Banco de Dados SQL e NoSQL

### 📚 Estudo de Caso Acadêmico e Laboratório Prático de SQL Server

## 🎯 Sobre o projeto

O **FoodConnect** é um projeto educacional desenvolvido a partir de um estudo de caso da UNIASSELVI, durante minha formação em Análise e Desenvolvimento de Sistemas.

O projeto possui duas partes:

- **Estudo teórico:** análise de tecnologias SQL e NoSQL para uma plataforma fictícia de delivery.
- **Laboratório prático:** criação de um banco de dados no SQL Server, com clientes, pedidos, consultas e relacionamentos entre tabelas.

O objetivo é transformar os conhecimentos estudados em atividades práticas, documentadas e reproduzíveis.

## 🔎 O problema

A FoodConnect é uma plataforma fictícia que conecta clientes, restaurantes e entregadores.

No estudo acadêmico, foram considerados desafios como:

- Consultas lentas durante horários de maior movimento.
- Armazenamento de informações de diferentes formatos.
- Crescimento da plataforma.
- Acompanhamento das entregas em tempo real.
- Segurança e integridade dos dados.

## 🛠️ Tecnologias

| Tecnologia | Utilização |
|---|---|
| SQL Server | Banco de dados utilizado no laboratório prático |
| SQL Server Management Studio (SSMS) | Criação e execução das consultas SQL |
| T-SQL | Linguagem utilizada nos scripts |
| GitHub | Versionamento e documentação do projeto |
| PostgreSQL | Tecnologia analisada teoricamente |
| MongoDB | Tecnologia NoSQL analisada teoricamente |
| Redis | Tecnologia de cache analisada teoricamente |

**Importante:** PostgreSQL, MongoDB e Redis fazem parte do estudo conceitual. Não foram implementados neste laboratório.

## 🗄️ Estrutura do laboratório prático

O banco de dados utilizado é `FoodConnect_Lab`.

### Tabela Clientes

Armazena informações fictícias dos clientes:

| id_cliente | nome | cidade |
|---|---|---|
| 1 | Ana | São Luís |
| 2 | João | Imperatriz |
| 3 | Carla | Bacabal |
| 4 | Pedro | Caxias |
| 5 | Mariana | São Luís |

### Tabela Pedidos

Registra as compras fictícias:

| id_pedido | id_cliente | produto | valor |
|---|---|---|---|
| 101 | 1 | Pizza | 39,90 |
| 102 | 2 | Hambúrguer | 25,50 |
| 103 | 1 | Suco | 8,00 |
| 104 | 3 | Marmita | 22,90 |
| 105 | 5 | Salada | 18,90 |

As tabelas são relacionadas pelo campo `id_cliente`, utilizando uma chave estrangeira (*FOREIGN KEY*).

Isso permite que um cliente possua vários pedidos sem precisar ser cadastrado novamente.

## 📁 Arquivos do projeto

| Arquivo | Descrição |
|---|---|
| `README.md` | Apresentação e documentação do projeto |
| `01-consulta-clientes.sql` | Consulta inicial à tabela de clientes |
| `02-estrutura-e-dados.sql` | Criação do banco, tabela Clientes e dados fictícios |
| `03-consultas-e-contagens.sql` | Exercícios de consultas e contagens |
| `04-criacao-tabela-pedidos.sql` | Criação da tabela Pedidos e inserção de pedidos fictícios |
| `05-consulta-inner-join.sql` | Relacionamento de clientes e pedidos |

## 🚀 Como executar

### Pré-requisitos

- Microsoft SQL Server, com uma instância disponível.
- SQL Server Management Studio (SSMS).
- Acesso para criar um banco de dados e executar consultas.

### Ordem de execução

1. Abra o SSMS e conecte-se à sua instância do SQL Server.
2. Execute `02-estrutura-e-dados.sql` para criar o banco e cadastrar os clientes fictícios.
3. Execute `04-criacao-tabela-pedidos.sql` para criar a tabela de pedidos e cadastrar os pedidos.
4. Execute `03-consultas-e-contagens.sql` para praticar as consultas e contagens.
5. Execute `05-consulta-inner-join.sql` para visualizar os clientes com seus respectivos pedidos.

O arquivo `01-consulta-clientes.sql` é um exercício introdutório para consultar clientes após a criação do banco.

Os scripts 02 e 04 foram estruturados para evitar a duplicação dos identificadores fictícios já cadastrados. A reprodução completa em uma instalação limpa ainda será validada.

**Aviso:** utilize uma instância de teste. Os scripts são materiais educativos, não uma aplicação de produção.

## 💻 Exemplo de consulta SQL

Consulta para relacionar os clientes aos produtos comprados:

```sql
SELECT
    c.nome,
    p.produto,
    p.valor
FROM dbo.Clientes AS c
INNER JOIN dbo.Pedidos AS p
    ON c.id_cliente = p.id_cliente
ORDER BY c.nome;
```

**Resultado obtido no laboratório:** cinco pedidos relacionados aos seus clientes, incluindo dois pedidos realizados por Ana.

## 📖 O que aprendi

Durante o desenvolvimento, pratiquei:

- Criação de bancos de dados e tabelas.
- Inserção de registros fictícios.
- Consultas com `SELECT` e `FROM`.
- Filtros com `WHERE`.
- Ordenação com `ORDER BY`, `ASC` e `DESC`.
- Contagens utilizando `COUNT(*)`.
- Utilização de `AS` para nomear resultados.
- Chaves primárias e estrangeiras.
- Relacionamento entre tabelas com `INNER JOIN`.
- Identificação de erros de execução e registros duplicados.
- Organização e publicação de arquivos no GitHub.

O projeto também contribuiu para compreender a diferença entre selecionar, filtrar, ordenar e relacionar informações.

## ✅ Status do projeto

- [x] Estudo acadêmico de SQL e NoSQL.
- [x] Criação do banco de dados.
- [x] Cadastro dos clientes fictícios.
- [x] Criação da tabela de pedidos.
- [x] Cadastro dos pedidos.
- [x] Consultas e contagens.
- [x] Teste prático de `INNER JOIN`.
- [x] Publicação dos arquivos SQL no GitHub.
- [ ] Validação da execução completa dos scripts em ambiente de teste.
- [ ] Revisão final e encerramento do projeto.

**Situação atual:** laboratório funcional, em fase de validação e documentação final.

## 📚 Referências

- [Microsoft SQL Server](https://learn.microsoft.com/pt-br/sql/sql-server/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [MongoDB Documentation](https://www.mongodb.com/docs/)
- [Redis Documentation](https://redis.io/docs/)

---

## 💜 Minha jornada em tecnologia

Sou estudante de Análise e Desenvolvimento de Sistemas e estou construindo meu portfólio profissional por meio de projetos práticos.

O FoodConnect representa uma etapa do meu aprendizado em bancos de dados, programação e organização de projetos no GitHub.

**Aprender, praticar, compreender, documentar e evoluir!** 🚀
