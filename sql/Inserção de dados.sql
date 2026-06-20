INSERT INTO clientes
(nome,email,cidade,data_cadastro)
VALUES
('João Silva','joao@email.com','São Paulo','2026-01-10'),
('Maria Souza','maria@email.com','Rio de Janeiro','2026-02-05'),
('Carlos Lima','carlos@email.com','Belo Horizonte','2026-03-01');

INSERT INTO produtos
(nome,categoria,preco,estoque)
VALUES
('Notebook Dell Inspiron','Notebook',4200,15),
('Monitor LG 27','Monitor',1300,25),
('Mouse Logitech G502','Periférico',280,50),
('Teclado Mecânico Redragon','Periférico',350,40);

INSERT INTO pedidos
(id_cliente,data_pedido,status)
VALUES
(1,'2026-05-10','ENTREGUE'),
(2,'2026-05-12','ENTREGUE'),
(1,'2026-06-01','EM TRANSPORTE'),
(3,'2026-06-02','PROCESSANDO');

INSERT INTO itens_pedido
(id_pedido,id_produto,quantidade,valor_unitario)
VALUES
(1,1,1,4200),
(1,3,1,280),

(2,2,2,1300),

(3,4,1,350),
(3,3,2,280),

(4,1,1,4200);
