-- Baralho A1 "At Home": mistura os três tipos de conjunto. Cozinha é
-- palavra + imagem, Móveis é só palavra, Bichos é imagem com a palavra
-- em cima e o desenho embaixo. A carta do conjunto continua com o nome.
-- O desenho ainda é um placeholder. Serve para aprender
-- qualquer idioma. Junto com os outros baralhos ilustrados, fica na faixa de 20–30%.

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_home', 'A1', 28, NULL, 30);

INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_home', 'en', 'At Home'),
	('a1_home', 'pt_br', 'Em Casa'),
	('a1_home', 'es', 'En Casa');

INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_home.kitchen', 'a1_home', 1, 'image'),
	('a1_home.furniture', 'a1_home', 2, 'word'),
	('a1_home.pets', 'a1_home', 3, 'icon');

INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_home.kitchen', 'en', 'Kitchen', 'Things you use to cook and eat.'),
	('a1_home.kitchen', 'pt_br', 'Cozinha', 'Coisas que você usa para cozinhar e comer.'),
	('a1_home.kitchen', 'es', 'Cocina', 'Cosas que usas para cocinar y comer.'),
	('a1_home.furniture', 'en', 'Furniture', 'The big pieces of a room.'),
	('a1_home.furniture', 'pt_br', 'Móveis', 'As peças grandes de um cômodo.'),
	('a1_home.furniture', 'es', 'Muebles', 'Las piezas grandes de una habitación.'),
	('a1_home.pets', 'en', 'Pets', 'Animals that live with people.'),
	('a1_home.pets', 'pt_br', 'Bichos', 'Animais que vivem com as pessoas.'),
	('a1_home.pets', 'es', 'Mascotas', 'Animales que viven con las personas.');

INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_home.spoon', 'a1_home.kitchen', 1),
	('a1_home.plate', 'a1_home.kitchen', 2),
	('a1_home.pot', 'a1_home.kitchen', 3),
	('a1_home.knife', 'a1_home.kitchen', 4),
	('a1_home.chair', 'a1_home.furniture', 1),
	('a1_home.bed', 'a1_home.furniture', 2),
	('a1_home.lamp', 'a1_home.furniture', 3),
	('a1_home.sofa', 'a1_home.furniture', 4),
	('a1_home.cat', 'a1_home.pets', 1),
	('a1_home.dog', 'a1_home.pets', 2),
	('a1_home.bird', 'a1_home.pets', 3),
	('a1_home.fish', 'a1_home.pets', 4);

INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_home.spoon', 'en', 'spoon'), ('a1_home.spoon', 'pt_br', 'colher'), ('a1_home.spoon', 'es', 'cuchara'),
	('a1_home.plate', 'en', 'plate'), ('a1_home.plate', 'pt_br', 'prato'), ('a1_home.plate', 'es', 'plato'),
	('a1_home.pot', 'en', 'pot'), ('a1_home.pot', 'pt_br', 'panela'), ('a1_home.pot', 'es', 'olla'),
	('a1_home.knife', 'en', 'knife'), ('a1_home.knife', 'pt_br', 'faca'), ('a1_home.knife', 'es', 'cuchillo'),
	('a1_home.chair', 'en', 'chair'), ('a1_home.chair', 'pt_br', 'cadeira'), ('a1_home.chair', 'es', 'silla'),
	('a1_home.bed', 'en', 'bed'), ('a1_home.bed', 'pt_br', 'cama'), ('a1_home.bed', 'es', 'cama'),
	('a1_home.lamp', 'en', 'lamp'), ('a1_home.lamp', 'pt_br', 'lâmpada'), ('a1_home.lamp', 'es', 'lámpara'),
	('a1_home.sofa', 'en', 'sofa'), ('a1_home.sofa', 'pt_br', 'sofá'), ('a1_home.sofa', 'es', 'sofá'),
	('a1_home.cat', 'en', 'cat'), ('a1_home.cat', 'pt_br', 'gato'), ('a1_home.cat', 'es', 'gato'),
	('a1_home.dog', 'en', 'dog'), ('a1_home.dog', 'pt_br', 'cachorro'), ('a1_home.dog', 'es', 'perro'),
	('a1_home.bird', 'en', 'bird'), ('a1_home.bird', 'pt_br', 'pássaro'), ('a1_home.bird', 'es', 'pájaro'),
	('a1_home.fish', 'en', 'fish'), ('a1_home.fish', 'pt_br', 'peixe'), ('a1_home.fish', 'es', 'pez');
