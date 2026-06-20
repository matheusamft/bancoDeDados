
-- Essa consulta calcula quanto cada cliente gastou em cada pedido.
SELECT
    p.id_pedido,
    c.nome AS cliente,
    SUM(ip.quantidade * ip.valor_unitario) AS valor_total
FROM pedidos p
INNER JOIN clientes c
    ON c.id_cliente = p.id_cliente
INNER JOIN itens_pedido ip
    ON ip.id_pedido = p.id_pedido
GROUP BY
    p.id_pedido,
    c.nome
ORDER BY valor_total DESC;

-- Consulta muito comum em sistemas de vendas.
SELECT
    pr.nome,
    SUM(ip.quantidade) AS quantidade_vendida
FROM produtos pr
INNER JOIN itens_pedido ip
    ON pr.id_produto = ip.id_produto
GROUP BY pr.nome
ORDER BY quantidade_vendida DESC;

-- Faturamento por cliente
SELECT
    c.nome,
    SUM(ip.quantidade * ip.valor_unitario) AS faturamento
FROM clientes c
INNER JOIN pedidos p
    ON p.id_cliente = c.id_cliente
INNER JOIN itens_pedido ip
    ON ip.id_pedido = p.id_pedido
GROUP BY c.nome
ORDER BY faturamento DESC;

-- Produtos com estoque abaixo de 20 unidades
SELECT
    nome,
    estoque
FROM produtos
WHERE estoque < 20;

-- Quantidade de pedidos por status
SELECT
    status,
    COUNT(*) AS quantidade
FROM pedidos
GROUP BY status;
