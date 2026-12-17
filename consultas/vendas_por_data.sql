-- responde à pergunta: de quais anos é a nossa base de dados de vendas?
SELECT 
DISTINCT(strftime('%Y',data_venda)) as Ano 
from vendas
ORDER by Ano;

-- calcula a quantidade de vendas por ano
SELECT 
	strftime('%Y',data_venda) as Ano, 
	COUNT(id_venda) as Total_Vendas
from vendas
GROUP by Ano
ORDER by Ano;

-- calcula a quantidade de vendas por mes e ano
SELECT 
	strftime('%Y',data_venda) as Ano, 
    strftime('%m',data_venda) as Mes,
	COUNT(id_venda) as Total_Vendas
from vendas
GROUP by Ano, Mes
ORDER by Ano;

-- filtra os dados de janeiro, novembro e dezembro
SELECT 
	strftime('%Y',data_venda) as Ano, 
    strftime('%m',data_venda) as Mes,
	COUNT(id_venda) as Total_Vendas
from vendas
WHERE Mes = '01'
or Mes = '11'
or Mes = '12'
GROUP by Ano, Mes
ORDER by Ano;