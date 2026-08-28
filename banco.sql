CREATE TYPE perfil_usuario AS ENUM ('almoxarife', 'funcionario_comum');
CREATE TYPE tipo_operacao AS ENUM ('entrada', 'saida');

CREATE TABLE usuario (
    id_usuario SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) UNIQUE NOT NULL,
    perfil perfil_usuario DEFAULT 'funcionario_comum',
    senha VARCHAR(255) NOT NULL
);

CREATE TABLE material (
    id_material SERIAL PRIMARY KEY,
    nome VARCHAR(255) UNIQUE NOT NULL,
    descricao TEXT,
    tamanho VARCHAR(300),
    peso_em_kg DECIMAL(10, 2),
    caracteristicas VARCHAR(255),
    quant_em_estoque INT NOT NULL DEFAULT 0,
    estoque_minimo INT NOT NULL DEFAULT 0 
);

CREATE TABLE movimentacao (
    id_movimentacao SERIAL PRIMARY KEY,
    id_material INT NOT NULL REFERENCES material(id_material), 
    cpf_responsavel VARCHAR(11) NOT NULL REFERENCES usuario(cpf), 
    tipo_operacao tipo_operacao NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    data_operacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
);