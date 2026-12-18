-- Retorna a quantidade de vendas de cada categoria agrupado pelos meses de janeiro, novembro e dezembro
SELECT strftime('%Y/%m', v.data_venda) as AnoMes, ct.nome_categoria as Categoria, COUNT(iv.produto_id) as Qtd_Vendas
from itens_venda iv
join vendas v
on iv.venda_id = v.id_venda
join produtos p
on iv.produto_id = p.id_produto
JOIN categorias ct
on p.categoria_id = ct.id_categoria
WHERE strftime('%m', v.data_venda) IN ('01', '11', '12')
GROUP by Categoria, AnoMes
ORDER by Categoria;



-- Retorna a quantidade de vendas de cada categoria no período da black friday agrupado pelo ano
-- Ex.: Em 2020, na black, foram vendidos 692 produtos da categoria Alimentos.
SELECT strftime('%Y', v.data_venda) as Ano, ct.nome_categoria as Categoria, COUNT(iv.produto_id) as Qtd_Vendas
from itens_venda iv
join vendas v
on iv.venda_id = v.id_venda
join produtos p
on iv.produto_id = p.id_produto
JOIN categorias ct
on p.categoria_id = ct.id_categoria
WHERE strftime('%m', v.data_venda) = '11'
GROUP by Categoria, Ano
ORDER by Categoria;