SELECT * FROM categorias;

SELECT * FROM produtos
WHERE categoria_id = 5
and nome_produto LIKE '%bola%'
AND preco > 400;

UPDATE produtos
set preco = NULL
WHERE categoria_id = 5
and nome_produto LIKE '%bola%'
AND preco > 400;

SELECT * FROM produtos
WHERE categoria_id = 3
and nome_produto LIKE '%chocolate%'
AND preco < 10;

UPDATE produtos
set preco = NULL
WHERE categoria_id = 3
and nome_produto LIKE '%chocolate%'
AND preco > 250;

UPDATE produtos
set preco = NULL
WHERE categoria_id = 1
and nome_produto LIKE '%celular%'
AND preco < 80;

SELECT * from produtos
WHERE categoria_id = 4
and nome_produto like '%livro%'
and preco > 300;

UPDATE produtos
set preco = NULL
WHERE categoria_id = 4
and nome_produto like '%livro%'
and preco > 300;