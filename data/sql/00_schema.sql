-- Loom: esquema do banco de conteúdo (data/loom.db).
--
-- Os arquivos desta pasta são a fonte da verdade; o loom.db é gerado a partir
-- deles, em ordem alfabética, pelo DatabaseBuilder (automaticamente ao rodar o
-- jogo pelo editor sempre que algum .sql for mais novo que o banco).
--
-- Convenção: cada instrução termina com ';' no fim da linha.
--
-- Todo texto visível vive em uma tabela *_texts com uma linha por idioma. Para
-- adicionar um idioma basta inserir em `languages` e acrescentar as linhas de
-- texto correspondentes; nenhuma tabela precisa mudar.

CREATE TABLE languages (
	code TEXT PRIMARY KEY,
	-- Nome do idioma escrito nele mesmo, mostrado na tela de escolha de idiomas.
	native_name TEXT NOT NULL,
	sort_order INTEGER NOT NULL
);

CREATE TABLE ui_texts (
	text_key TEXT NOT NULL,
	language_code TEXT NOT NULL REFERENCES languages (code),
	value TEXT NOT NULL,
	PRIMARY KEY (text_key, language_code)
);

CREATE TABLE decks (
	id TEXT PRIMARY KEY,
	level TEXT NOT NULL CHECK (level IN ('A1', 'A2', 'B1', 'B2')),
	max_moves INTEGER NOT NULL CHECK (max_moves > 0),
	-- NULL: o baralho serve para aprender qualquer idioma. Preenchido: o conteúdo
	-- só existe naquele idioma (ex.: phrasal verbs do inglês) e o baralho só
	-- aparece para quem está aprendendo esse idioma.
	learning_language TEXT REFERENCES languages (code),
	sort_order INTEGER NOT NULL
);

CREATE TABLE deck_texts (
	deck_id TEXT NOT NULL REFERENCES decks (id) ON DELETE CASCADE,
	language_code TEXT NOT NULL REFERENCES languages (code),
	title TEXT NOT NULL,
	PRIMARY KEY (deck_id, language_code)
);

-- `media` vale para o conjunto inteiro, nunca carta a carta:
--   word  — só a palavra
--   image — palavra e imagem
--   icon  — só a imagem; a palavra continua no banco e aparece na inspeção
-- Um baralho pode misturar os três. Um baralho não pode ser feito só de `icon`.
-- No catálogo, 20–30% dos baralhos podem ter algum conjunto `image` ou `icon`
-- (o DatabaseBuilder recusa o banco fora dessa faixa).
CREATE TABLE categories (
	id TEXT PRIMARY KEY,
	deck_id TEXT NOT NULL REFERENCES decks (id) ON DELETE CASCADE,
	sort_order INTEGER NOT NULL,
	media TEXT NOT NULL CHECK (media IN ('word', 'image', 'icon'))
);

-- `title` é lido no idioma que o jogador está aprendendo e `hint` no idioma que
-- ele entende. Em baralhos de um idioma só, as linhas dos outros idiomas trazem
-- apenas `hint` e a linha do próprio idioma traz apenas `title`.
CREATE TABLE category_texts (
	category_id TEXT NOT NULL REFERENCES categories (id) ON DELETE CASCADE,
	language_code TEXT NOT NULL REFERENCES languages (code),
	title TEXT,
	hint TEXT,
	PRIMARY KEY (category_id, language_code)
);

CREATE TABLE cards (
	id TEXT PRIMARY KEY,
	category_id TEXT NOT NULL REFERENCES categories (id) ON DELETE CASCADE,
	sort_order INTEGER NOT NULL
);

-- A mesma palavra em cada idioma: a carta mostra a do idioma em aprendizado e o
-- tooltip mostra a do idioma que o jogador entende.
CREATE TABLE card_texts (
	card_id TEXT NOT NULL REFERENCES cards (id) ON DELETE CASCADE,
	language_code TEXT NOT NULL REFERENCES languages (code),
	word TEXT NOT NULL,
	PRIMARY KEY (card_id, language_code)
);
