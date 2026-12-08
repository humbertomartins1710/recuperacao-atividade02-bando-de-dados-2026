CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
	rua VARCHAR (100) NOT NULL,
	telefone NUMBER NOT NULL,
	numeroDaCasa NUMBER NOT NULL,
);

 CREATE TABLE produtos (
    id_produto SERIAL PRIMARY KEY,
	nome VARCHAR (100) NOT NULL,
	categoria VARCHAR (20) NOT NULL
 );

 CREATE TABLE categoria (
    id_categora SERIAL PRIMARY KEY,
	nome VARCHAR (100) NOT NULL,
 );

CREATE TABLE pedido (
   id_pedido SERIAL PRIMARY KEY,
   cliente_id INT NOT NULL REFERENCES clientes (id_cliente),
   produtos_id INT NOT NULL REFERENCES produtos(id_produto),
   valor NUMBER NOT NULL ;
);

 CREATE TABLE pagamento (
    id_pagamento SERIAL PRIMARY KEY,
	pedido_id INT NOT NULL REFERENCES pedido(id_pedido),
	data_pagamento DATE
 );