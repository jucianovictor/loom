-- Baralho A1 "Coffee Break": serve para aprender qualquer um dos idiomas.
-- Mínimo teórico de movimentos: cartas no monte (9) + total de cartas (24) = 33.

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_cafe', 'A1', 52, NULL, 10);

INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_cafe', 'en', 'Coffee Break'),
	('a1_cafe', 'pt_br', 'Pausa para o Café'),
	('a1_cafe', 'es', 'Pausa para el Café');

INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_cafe.coffee_shop', 'a1_cafe', 1, 'word'),
	('a1_cafe.drinks', 'a1_cafe', 2, 'word'),
	('a1_cafe.snacks', 'a1_cafe', 3, 'word'),
	('a1_cafe.paying', 'a1_cafe', 4, 'word');

INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_cafe.coffee_shop', 'en', 'Coffee Shop', 'The place itself: people and things you find in a coffee shop.'),
	('a1_cafe.coffee_shop', 'pt_br', 'Cafeteria', 'O lugar em si: pessoas e objetos que você encontra em uma cafeteria.'),
	('a1_cafe.coffee_shop', 'es', 'Cafetería', 'El lugar en sí: personas y objetos que encuentras en una cafetería.'),
	('a1_cafe.drinks', 'en', 'Drinks', 'Things you can order to drink.'),
	('a1_cafe.drinks', 'pt_br', 'Bebidas', 'Bebidas que você pode pedir.'),
	('a1_cafe.drinks', 'es', 'Bebidas', 'Bebidas que puedes pedir.'),
	('a1_cafe.snacks', 'en', 'Snacks', 'Tasty things to eat with your drink.'),
	('a1_cafe.snacks', 'pt_br', 'Lanches', 'Coisas gostosas para comer junto com a sua bebida.'),
	('a1_cafe.snacks', 'es', 'Para comer', 'Cosas ricas para comer con tu bebida.'),
	('a1_cafe.paying', 'en', 'Paying', 'Words for when it''s time to pay the bill.'),
	('a1_cafe.paying', 'pt_br', 'Pagamento', 'Palavras para a hora de pagar a conta.'),
	('a1_cafe.paying', 'es', 'El pago', 'Palabras para la hora de pagar la cuenta.');

INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_cafe.waiter', 'a1_cafe.coffee_shop', 1),
	('a1_cafe.counter', 'a1_cafe.coffee_shop', 2),
	('a1_cafe.menu', 'a1_cafe.coffee_shop', 3),
	('a1_cafe.cup', 'a1_cafe.coffee_shop', 4),
	('a1_cafe.table', 'a1_cafe.coffee_shop', 5),
	('a1_cafe.coffee', 'a1_cafe.drinks', 1),
	('a1_cafe.tea', 'a1_cafe.drinks', 2),
	('a1_cafe.juice', 'a1_cafe.drinks', 3),
	('a1_cafe.water', 'a1_cafe.drinks', 4),
	('a1_cafe.lemonade', 'a1_cafe.drinks', 5),
	('a1_cafe.cake', 'a1_cafe.snacks', 1),
	('a1_cafe.cookie', 'a1_cafe.snacks', 2),
	('a1_cafe.sandwich', 'a1_cafe.snacks', 3),
	('a1_cafe.toast', 'a1_cafe.snacks', 4),
	('a1_cafe.muffin', 'a1_cafe.snacks', 5),
	('a1_cafe.cash', 'a1_cafe.paying', 1),
	('a1_cafe.card', 'a1_cafe.paying', 2),
	('a1_cafe.price', 'a1_cafe.paying', 3),
	('a1_cafe.tip', 'a1_cafe.paying', 4),
	('a1_cafe.change', 'a1_cafe.paying', 5);

INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_cafe.waiter', 'en', 'waiter'), ('a1_cafe.waiter', 'pt_br', 'garçom'), ('a1_cafe.waiter', 'es', 'camarero'),
	('a1_cafe.counter', 'en', 'counter'), ('a1_cafe.counter', 'pt_br', 'balcão'), ('a1_cafe.counter', 'es', 'mostrador'),
	('a1_cafe.menu', 'en', 'menu'), ('a1_cafe.menu', 'pt_br', 'cardápio'), ('a1_cafe.menu', 'es', 'menú'),
	('a1_cafe.cup', 'en', 'cup'), ('a1_cafe.cup', 'pt_br', 'xícara'), ('a1_cafe.cup', 'es', 'taza'),
	('a1_cafe.table', 'en', 'table'), ('a1_cafe.table', 'pt_br', 'mesa'), ('a1_cafe.table', 'es', 'mesa'),
	('a1_cafe.coffee', 'en', 'coffee'), ('a1_cafe.coffee', 'pt_br', 'café'), ('a1_cafe.coffee', 'es', 'café'),
	('a1_cafe.tea', 'en', 'tea'), ('a1_cafe.tea', 'pt_br', 'chá'), ('a1_cafe.tea', 'es', 'té'),
	('a1_cafe.juice', 'en', 'juice'), ('a1_cafe.juice', 'pt_br', 'suco'), ('a1_cafe.juice', 'es', 'jugo'),
	('a1_cafe.water', 'en', 'water'), ('a1_cafe.water', 'pt_br', 'água'), ('a1_cafe.water', 'es', 'agua'),
	('a1_cafe.lemonade', 'en', 'lemonade'), ('a1_cafe.lemonade', 'pt_br', 'limonada'), ('a1_cafe.lemonade', 'es', 'limonada'),
	('a1_cafe.cake', 'en', 'cake'), ('a1_cafe.cake', 'pt_br', 'bolo'), ('a1_cafe.cake', 'es', 'pastel'),
	('a1_cafe.cookie', 'en', 'cookie'), ('a1_cafe.cookie', 'pt_br', 'biscoito'), ('a1_cafe.cookie', 'es', 'galleta'),
	('a1_cafe.sandwich', 'en', 'sandwich'), ('a1_cafe.sandwich', 'pt_br', 'sanduíche'), ('a1_cafe.sandwich', 'es', 'sándwich'),
	('a1_cafe.toast', 'en', 'toast'), ('a1_cafe.toast', 'pt_br', 'torrada'), ('a1_cafe.toast', 'es', 'tostada'),
	('a1_cafe.muffin', 'en', 'muffin'), ('a1_cafe.muffin', 'pt_br', 'bolinho'), ('a1_cafe.muffin', 'es', 'magdalena'),
	('a1_cafe.cash', 'en', 'cash'), ('a1_cafe.cash', 'pt_br', 'dinheiro'), ('a1_cafe.cash', 'es', 'efectivo'),
	('a1_cafe.card', 'en', 'card'), ('a1_cafe.card', 'pt_br', 'cartão'), ('a1_cafe.card', 'es', 'tarjeta'),
	('a1_cafe.price', 'en', 'price'), ('a1_cafe.price', 'pt_br', 'preço'), ('a1_cafe.price', 'es', 'precio'),
	('a1_cafe.tip', 'en', 'tip'), ('a1_cafe.tip', 'pt_br', 'gorjeta'), ('a1_cafe.tip', 'es', 'propina'),
	('a1_cafe.change', 'en', 'change'), ('a1_cafe.change', 'pt_br', 'troco'), ('a1_cafe.change', 'es', 'cambio');
