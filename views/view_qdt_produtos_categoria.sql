CREATE VIEW qtd_produtos_por_categoria as
SELECT ct.nome_categoria as Categoria, COUNT(*) as Qtd
from produtos p
JOIN categorias ct
on p.categoria_id = ct.id_categoria
WHERE categoria_id = 1
UNION ALL
SELECT ct.nome_categoria as Categoria, COUNT(*) as Qtd
from produtos p
JOIN categorias ct
on p.categoria_id = ct.id_categoria
WHERE categoria_id = 2
UNION ALL
SELECT ct.nome_categoria as Categoria, COUNT(*) as Qtd
from produtos p
JOIN categorias ct
on p.categoria_id = ct.id_categoria
WHERE categoria_id = 3
UNION ALL
SELECT ct.nome_categoria as Categoria, COUNT(*) as Qtd
from produtos p
JOIN categorias ct
on p.categoria_id = ct.id_categoria
WHERE categoria_id = 4
UNION ALL
SELECT ct.nome_categoria as Categoria, COUNT(*) as Qtd
from produtos p
JOIN categorias ct
on p.categoria_id = ct.id_categoria
WHERE categoria_id = 5;