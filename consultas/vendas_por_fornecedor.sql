-- Retorna a quantidade de vendas de cada fornacedor
SELECT f.nome as Nome_Fornecedor, COUNT(iv.produto_id) as Qtd_Vendas
from itens_venda iv
join vendas v
on iv.venda_id = v.id_venda
join produtos p
on iv.produto_id = p.id_produto
JOIN fornecedores f
on p.fornecedor_id = f.id_fornecedor
GROUP by Nome_Fornecedor
ORDER by Nome_Fornecedor;



-- Retorna a quantidade de vendas de cada fornacedor agrupado pelos meses de janeiro, novembro e dezembro
SELECT strftime('%Y/%m', v.data_venda) as AnoMes, f.nome as Nome_Fornecedor, COUNT(iv.produto_id) as Qtd_Vendas
from itens_venda iv
join vendas v
on iv.venda_id = v.id_venda
join produtos p
on iv.produto_id = p.id_produto
JOIN fornecedores f
on p.fornecedor_id = f.id_fornecedor
WHERE strftime('%m', v.data_venda) IN ('01', '11', '12')
GROUP by Nome_Fornecedor, AnoMes
ORDER by Nome_Fornecedor;



-- Retorna a quantidade de vendas de cada fornacedor na black friday
SELECT strftime('%Y/%m', v.data_venda) as AnoMes, f.nome as Nome_Fornecedor, COUNT(iv.produto_id) as Qtd_Vendas
from itens_venda iv
join vendas v
on iv.venda_id = v.id_venda
join produtos p
on iv.produto_id = p.id_produto
JOIN fornecedores f
on p.fornecedor_id = f.id_fornecedor
WHERE strftime('%m', v.data_venda) = '11'
GROUP by Nome_Fornecedor, AnoMes
ORDER by AnoMes, Qtd_Vendas;



-- Retorna a quantidade de vendas de cada fornacedor na black friday, somando de todos os anos
SELECT f.nome as Nome_Fornecedor, COUNT(iv.produto_id) as Qtd_Vendas
from itens_venda iv
join vendas v
on iv.venda_id = v.id_venda
join produtos p
on iv.produto_id = p.id_produto
JOIN fornecedores f
on p.fornecedor_id = f.id_fornecedor
WHERE strftime('%m', v.data_venda) = '11'
GROUP by Nome_Fornecedor
ORDER by Nome_Fornecedor;



-- soma a quantidade total de registros anlisados na base de dados, sem filtro de tempo
SELECT SUM(Qtd_Vendas)
from (
  SELECT strftime('%Y/%m', v.data_venda) as AnoMes, f.nome as Nome_Fornecedor, COUNT(iv.produto_id) as Qtd_Vendas
  from itens_venda iv
  join vendas v
  on iv.venda_id = v.id_venda
  join produtos p
  on iv.produto_id = p.id_produto
  JOIN fornecedores f
  on p.fornecedor_id = f.id_fornecedor
  GROUP by Nome_Fornecedor, AnoMes
  ORDER by Nome_Fornecedor
  );