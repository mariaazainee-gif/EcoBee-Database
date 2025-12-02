create database EcoBee;
use EcoBee;

CREATE TABLE Cliente (
    id_cliente INT PRIMARY KEY,
    nome_completo VARCHAR(100),
    cpf VARCHAR(14),
    email VARCHAR(100),
    telefone VARCHAR(20),
    endereco_completo VARCHAR(255),
    data_cadastro DATE
);

CREATE TABLE Categoria (
    id_categoria INT PRIMARY KEY,
    nome_categoria VARCHAR(50)
);

CREATE TABLE Produto (
    id_produto INT PRIMARY KEY,
    nome VARCHAR(100),
    descricao VARCHAR(255),
    preco_venda DECIMAL(10, 2),
    quantidade_estoque INT,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria)
);

CREATE TABLE Pedido (
    id_pedido INT PRIMARY KEY,
    data_pedido DATE,
    status VARCHAR(50),
    valor_total DECIMAL(10, 2),
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

CREATE TABLE Item_Pedido (
    id_item INT PRIMARY KEY,
    quantidade INT,
    preco_unitario_praticado DECIMAL(10, 2),
    id_pedido INT,
    id_produto INT,
    FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido),
    FOREIGN KEY (id_produto) REFERENCES Produto(id_produto)
);

-- Povoando o Banco de Dados EcoBee

-- 1. Inserindo Categorias
INSERT INTO Categoria (id_categoria, nome_categoria) VALUES (1, 'Bolsas de Ombro');
INSERT INTO Categoria (id_categoria, nome_categoria) VALUES (2, 'Carteiras e Clutches');
INSERT INTO Categoria (id_categoria, nome_categoria) VALUES (3, 'Acessórios Diversos');

-- 2. Inserindo Produtos
INSERT INTO Produto (id_produto, nome, descricao, preco_venda, quantidade_estoque, id_categoria) 
VALUES (1, 'Bolsa Tote Azul', 'Bolsa grande ideal para o dia a dia, fio de malha', 150.00, 5, 1);

INSERT INTO Produto (id_produto, nome, descricao, preco_venda, quantidade_estoque, id_categoria) 
VALUES (2, 'Clutch Festa Dourada', 'Bolsa de mão elegante com fio náutico', 89.90, 3, 2);

INSERT INTO Produto (id_produto, nome, descricao, preco_venda, quantidade_estoque, id_categoria) 
VALUES (3, 'Mochila Infantil Urso', 'Mochila temática feita à mão', 120.00, 2, 1);

-- 3. Inserindo Clientes
INSERT INTO Cliente (id_cliente, nome_completo, cpf, email, telefone, endereco_completo, data_cadastro) 
VALUES (1, 'Ana Clara Silva', '123.456.789-00', 'ana.clara@email.com', '(11) 99999-1234', 'Rua das Flores, 10, SP', '2023-10-01');

INSERT INTO Cliente (id_cliente, nome_completo, cpf, email, telefone, endereco_completo, data_cadastro) 
VALUES (2, 'Beatriz Costa', '222.333.444-55', 'bia.costa@email.com', '(21) 98888-5678', 'Av. Atlântica, 500, RJ', '2023-11-15');

INSERT INTO Cliente (id_cliente, nome_completo, cpf, email, telefone, endereco_completo, data_cadastro) 
VALUES (3, 'Carlos Oliveira', '555.666.777-88', 'carlos.o@email.com', '(31) 97777-0000', 'Rua da Serra, 45, MG', '2023-12-05');

-- 4. Inserindo Pedidos
INSERT INTO Pedido (id_pedido, data_pedido, status, valor_total, id_cliente) 
VALUES (1, '2023-12-01', 'Entregue', 150.00, 1);

INSERT INTO Pedido (id_pedido, data_pedido, status, valor_total, id_cliente) 
VALUES (2, '2023-12-10', 'Aguardando Pagamento', 209.90, 2);

-- 5. Inserindo Itens dos Pedidos
-- Pedido 1 levou uma Bolsa Tote Azul
INSERT INTO Item_Pedido (id_item, quantidade, preco_unitario_praticado, id_pedido, id_produto) 
VALUES (1, 1, 150.00, 1, 1);

-- Pedido 2 levou uma Mochila e uma Clutch
INSERT INTO Item_Pedido (id_item, quantidade, preco_unitario_praticado, id_pedido, id_produto) 
VALUES (2, 1, 120.00, 2, 3);

INSERT INTO Item_Pedido (id_item, quantidade, preco_unitario_praticado, id_pedido, id_produto) 
VALUES (3, 1, 89.90, 2, 2);

-- Consultas de Análise (SELECT)

-- 1. Listar todos os produtos com preço superior a R$ 100,00
SELECT * FROM Produto 
WHERE preco_venda > 100.00;

-- 2. Consultar clientes que moram no estado de SP (filtrando pelo endereço)
SELECT nome_completo, email, endereco_completo 
FROM Cliente 
WHERE endereco_completo LIKE '%SP%';

-- 3. Relatório de vendas: Nome do cliente, data do pedido e valor total (JOIN)
-- Ordenado pelos pedidos mais recentes
SELECT c.nome_completo, p.data_pedido, p.status, p.valor_total
FROM Pedido p
JOIN Cliente c ON p.id_cliente = c.id_cliente
ORDER BY p.data_pedido DESC;

-- 4. Total de itens vendidos por produto
SELECT pr.nome, SUM(ip.quantidade) as total_vendido
FROM Item_Pedido ip
JOIN Produto pr ON ip.id_produto = pr.id_produto
GROUP BY pr.nome;

-- Atualização e Exclusão de Dados

-- --- UPDATES (Atualizações) ---

-- 1. Atualizar o preço da 'Bolsa Tote Azul' para R$ 160,00 (Aumento de preço)
UPDATE Produto 
SET preco_venda = 160.00 
WHERE id_produto = 1;

-- 2. Alterar o status do Pedido #2 para 'Pago'
UPDATE Pedido 
SET status = 'Pago' 
WHERE id_pedido = 2;

-- 3. Corrigir o telefone do cliente Carlos Oliveira
UPDATE Cliente 
SET telefone = '(31) 99999-9999' 
WHERE id_cliente = 3;


-- --- DELETES (Exclusões) ---

-- 1. Deletar um cliente que foi cadastrado por engano e não tem pedidos (Carlos)
DELETE FROM Cliente 
WHERE id_cliente = 3;

-- 2. Remover um item de pedido específico (ex: cliente desistiu de um item do carrinho)
DELETE FROM Item_Pedido 
WHERE id_item = 3;

-- 3. Excluir uma categoria que não está sendo usada (Acessórios Diversos)
DELETE FROM Categoria 
WHERE id_categoria = 3;