-- Operações CRUD

-- CREATE (C) - INSERT

-- Inserção de dados nas tabelas:

-- Inserindo categorias
INSERT INTO categorias (nome, descricao)
VALUES ('Ficção Científica', 'Livros que exploram conceitos científicos');

INSERT INTO categorias (nome, descricao)
VALUES ('Romance', 'Narrativas centradas em relações amorosas');

INSERT INTO categorias (nome, descricao)
VALUES ('Fantasia', 'Obras com narrativas que têm elementos fantásticos e sobrenaturais');

INSERT INTO categorias (nome, descricao)
VALUES ('Terror', 'Narrativas que envolvem o sobrenatural');

INSERT INTO categorias (nome, descricao)
VALUES ('Aventura', 'Obras com um forte elemento de perigo na história');

INSERT INTO categorias (nome, descricao)
VALUES ('Drama', 'Textos voltados para a encenação teatral');

INSERT INTO categorias (nome, descricao)
VALUES ('Comédia', 'Exploram o humor engraçado');

INSERT INTO categorias (nome, descricao)
VALUES ('Biografia', 'Relatos da vida de pessoas reais');

-- Inserindo livros
INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('Fundação', '8768576572664', 1951, 1);

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('Orgulho e Preconceito', '9788544001820', 1813, 2);


INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('O Senhor dos Anéis: A Sociedade do Anel', '9788533613379',1954, 3);

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('Harry Potter e a Pedra Filosofal', '9788532530783', 1997, 3);



INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('O Iluminado', '9788576572008', 1977, 4);

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('Drácula', '9788525411376', 1897, 4);



INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('A Ilha do Tesouro', '9788525413851', 1883, 5);

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('As Aventuras de Tom Sawyer', '9788520934527', 1876, 5);



INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('Dom Casmurro', '9788535910667', 1899, 6);

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('A Metamorfose', '9788525412594', 1915, 6);



INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('O Auto da Compadecida', '9788526004224', 1955, 7);

INSERT INTO livros (titulo, isbn, ano, categoria_id)
VALUES ('Triste Fim de Policarpo Quaresma', '9788535914849',1915 , 7);

-- READ (R) - SELECT

-- Consultas ao banco de dados:

-- Selecionar todos os livros

-- Selecionar livros com informações de categoria
-- UPDATE (U)

-- Atualização de registros:

-- Atualizando o ano de um livro

-- DELETE (D)

-- Exclusão de registros:

-- Removendo um livro específico
