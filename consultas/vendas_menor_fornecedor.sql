-- retorna as vendas em cada mes de cada ano do fornecedor que se saiu pior na ultima black friday
SELECT strftime('%Y/%m', v.data_venda) as AnoMes, COUNT(iv.produto_id) as Qtd_Vendas
from itens_venda iv
join vendas v
on iv.venda_id = v.id_venda
join produtos p
on iv.produto_id = p.id_produto
JOIN fornecedores f
on p.fornecedor_id = f.id_fornecedor
WHERE f.nome = 'NebulaNetworks'
GROUP by f.nome, AnoMes
ORDER by f.nome;