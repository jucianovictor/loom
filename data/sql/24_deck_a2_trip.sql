-- Baralho A2 "The Trip": só palavras, sem ícone. Qualquer idioma.
-- Junto com os outros baralhos de palavra, deixa o de ícone em 20% do
-- catálogo (e em 25% do que quem não aprende inglês enxerga).

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_trip', 'A2', 28, NULL, 50);

INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_trip', 'en', 'The Trip'),
	('a2_trip', 'pt_br', 'A Viagem'),
	('a2_trip', 'es', 'El Viaje');

INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_trip.travel', 'a2_trip', 1, 'word'),
	('a2_trip.directions', 'a2_trip', 2, 'word'),
	('a2_trip.plans', 'a2_trip', 3, 'word');

INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_trip.travel', 'en', 'Travel', 'What you carry and show on a trip.'),
	('a2_trip.travel', 'pt_br', 'Viagem', 'O que você leva e mostra numa viagem.'),
	('a2_trip.travel', 'es', 'Viaje', 'Lo que llevas y muestras en un viaje.'),
	('a2_trip.directions', 'en', 'Directions', 'Words for where something is.'),
	('a2_trip.directions', 'pt_br', 'Direções', 'Palavras para onde algo fica.'),
	('a2_trip.directions', 'es', 'Direcciones', 'Palabras para dónde queda algo.'),
	('a2_trip.plans', 'en', 'Plans', 'What you arrange to do with someone.'),
	('a2_trip.plans', 'pt_br', 'Planos', 'O que você combina de fazer com alguém.'),
	('a2_trip.plans', 'es', 'Planes', 'Lo que quedas en hacer con alguien.');

INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_trip.ticket', 'a2_trip.travel', 1),
	('a2_trip.map', 'a2_trip.travel', 2),
	('a2_trip.station', 'a2_trip.travel', 3),
	('a2_trip.suitcase', 'a2_trip.travel', 4),
	('a2_trip.left', 'a2_trip.directions', 1),
	('a2_trip.right', 'a2_trip.directions', 2),
	('a2_trip.near', 'a2_trip.directions', 3),
	('a2_trip.far', 'a2_trip.directions', 4),
	('a2_trip.visit', 'a2_trip.plans', 1),
	('a2_trip.meet', 'a2_trip.plans', 2),
	('a2_trip.wait', 'a2_trip.plans', 3),
	('a2_trip.leave', 'a2_trip.plans', 4);

INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_trip.ticket', 'en', 'ticket'), ('a2_trip.ticket', 'pt_br', 'bilhete'), ('a2_trip.ticket', 'es', 'boleto'),
	('a2_trip.map', 'en', 'map'), ('a2_trip.map', 'pt_br', 'mapa'), ('a2_trip.map', 'es', 'mapa'),
	('a2_trip.station', 'en', 'station'), ('a2_trip.station', 'pt_br', 'estação'), ('a2_trip.station', 'es', 'estación'),
	('a2_trip.suitcase', 'en', 'suitcase'), ('a2_trip.suitcase', 'pt_br', 'mala'), ('a2_trip.suitcase', 'es', 'maleta'),
	('a2_trip.left', 'en', 'left'), ('a2_trip.left', 'pt_br', 'esquerda'), ('a2_trip.left', 'es', 'izquierda'),
	('a2_trip.right', 'en', 'right'), ('a2_trip.right', 'pt_br', 'direita'), ('a2_trip.right', 'es', 'derecha'),
	('a2_trip.near', 'en', 'near'), ('a2_trip.near', 'pt_br', 'perto'), ('a2_trip.near', 'es', 'cerca'),
	('a2_trip.far', 'en', 'far'), ('a2_trip.far', 'pt_br', 'longe'), ('a2_trip.far', 'es', 'lejos'),
	('a2_trip.visit', 'en', 'visit'), ('a2_trip.visit', 'pt_br', 'visitar'), ('a2_trip.visit', 'es', 'visitar'),
	('a2_trip.meet', 'en', 'meet'), ('a2_trip.meet', 'pt_br', 'encontrar'), ('a2_trip.meet', 'es', 'quedar'),
	('a2_trip.wait', 'en', 'wait'), ('a2_trip.wait', 'pt_br', 'esperar'), ('a2_trip.wait', 'es', 'esperar'),
	('a2_trip.leave', 'en', 'leave'), ('a2_trip.leave', 'pt_br', 'partir'), ('a2_trip.leave', 'es', 'salir');
