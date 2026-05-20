-- Tabelas  --

CREATE TABLE ger_clientes (
    cod_cliente INTEGER primary key,
    num_cpf VARCHAR(11) not null,
    des_cliente VARCHAR(100) not null
);

CREATE TABLE ger_carros (
    cod_carro INTEGER primary key,
    des_modelo VARCHAR(50) not null,
    ano_lancamento INTEGER not null
);

CREATE TABLE ger_vendas (
    cod_venda INTEGER primary key,
    cod_carro INTEGER,
    cod_cliente INTEGER,
    dta_venda DATE not null,
	vlr_venda NUMERIC(10, 2) not null,
    FOREIGN KEY (cod_cliente) REFERENCES ger_clientes(cod_cliente),
    FOREIGN KEY (cod_carro) REFERENCES ger_carros(cod_carro)
);


--- Total de vendas do Marea ---

SELECT count(v.cod_venda) tot_vendas
FROM ger_vendas v,ger_carros c
WHERE v.cod_carro = c.cod_carro AND c.des_modelo = 'Marea';


-- Vendas do Uno --

SELECT cliente.cod_cliente, cliente.des_cliente, count(venda.cod_venda) qtd_vendas_uno
FROM ger_clientes cliente, ger_vendas venda, ger_carros carro
WHERE cliente.cod_cliente = venda.cod_cliente 
AND venda.cod_carro = carro.cod_carro 
AND carro.des_modelo = 'Uno'
GROUP BY cliente.cod_cliente,cliente.des_cliente;


-- Quantidade de clientes que não fizeram compras --

SELECT count(c.cod_cliente) clientes_sem_compra
FROM ger_clientes c LEFT JOIN ger_vendas v ON c.cod_cliente = v.cod_cliente
WHERE v.cod_venda is null;


--- Seleciona os clientes que saíram no sorteio ---

SELECT cli.cod_cliente, cli.des_cliente, min(ven.dta_venda) dta_venda
FROM ger_clientes cli, ger_vendas ven, ger_carros car
WHERE cli.cod_cliente = ven.cod_cliente 
AND ven.cod_carro = car.cod_carro 
AND cli.num_cpf like '0%' 
AND car.ano_lancamento = 2021 
AND car.des_modelo = 'Marea'
GROUP BY cli.cod_cliente,cli.des_cliente
HAVING count(ven.cod_venda) = 1
ORDER BY 3 asc
LIMIT 15;


--- Exclui as vendas dos clientes que sobraram e não foram sorteados ---

DELETE FROM ger_vendas
WHERE not exists (SELECT 1 FROM 
					(SELECT cli.cod_cliente
					FROM ger_clientes cli, ger_vendas ven, ger_carros car
					WHERE cli.cod_cliente = ven.cod_cliente 
					AND ven.cod_carro = car.cod_carro 
					AND cli.num_cpf like '0%' 
					AND car.ano_lancamento = 2021 
					AND car.des_modelo = 'Marea'
					GROUP BY cli.cod_cliente
					HAVING count(ven.cod_venda) = 1
					ORDER BY min(ven.dta_venda) asc
					LIMIT 15) as cli_sort
				 WHERE cli_sort.cod_cliente = ger_vendas.cod_cliente);