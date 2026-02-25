/* Na tabela de detalhe do pedido, quias produtos tem o mesmo percentual de desconto? */

SELECT * FROM [Order Details];
-- OBS: Aqui é preciso '[]' pois tem um espaço no nome da tabela.


SELECT a.ProductID, a.Discount, b.ProductID, b.Discount
FROM [Order Details] AS "a", [Order Details] AS "b"
WHERE a.Discount = b.Discount;