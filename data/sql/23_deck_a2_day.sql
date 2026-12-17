-- Baralho A2 "My Day": só palavras, sem ícone. Qualquer idioma.

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_day', 'A2', 28, NULL, 40);

INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_day', 'en', 'My Day'),
	('a2_day', 'pt_br', 'Meu Dia'),
	('a2_day', 'es', 'Mi Día');

INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_day.time', 'a2_day', 1, 'word'),
	('a2_day.feelings', 'a2_day', 2, 'word'),
	('a2_day.weather', 'a2_day', 3, 'word');

INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_day.time', 'en', 'Time', 'Words for when something happens.'),
	('a2_day.time', 'pt_br', 'Tempo', 'Palavras para quando algo acontece.'),
	('a2_day.time', 'es', 'Tiempo', 'Palabras para cuándo pasa algo.'),
	('a2_day.feelings', 'en', 'Feelings', 'How someone feels.'),
	('a2_day.feelings', 'pt_br', 'Sentimentos', 'Como alguém se sente.'),
	('a2_day.feelings', 'es', 'Sentimientos', 'Cómo se siente alguien.'),
	('a2_day.weather', 'en', 'Weather', 'What the day is like outside.'),
	('a2_day.weather', 'pt_br', 'Clima', 'Como está o dia lá fora.'),
	('a2_day.weather', 'es', 'Clima', 'Cómo está el día afuera.');

INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_day.morning', 'a2_day.time', 1),
	('a2_day.night', 'a2_day.time', 2),
	('a2_day.today', 'a2_day.time', 3),
	('a2_day.yesterday', 'a2_day.time', 4),
	('a2_day.happy', 'a2_day.feelings', 1),
	('a2_day.tired', 'a2_day.feelings', 2),
	('a2_day.hungry', 'a2_day.feelings', 3),
	('a2_day.sad', 'a2_day.feelings', 4),
	('a2_day.rain', 'a2_day.weather', 1),
	('a2_day.sun', 'a2_day.weather', 2),
	('a2_day.wind', 'a2_day.weather', 3),
	('a2_day.cold', 'a2_day.weather', 4);

INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_day.morning', 'en', 'morning'), ('a2_day.morning', 'pt_br', 'manhã'), ('a2_day.morning', 'es', 'mañana'),
	('a2_day.night', 'en', 'night'), ('a2_day.night', 'pt_br', 'noite'), ('a2_day.night', 'es', 'noche'),
	('a2_day.today', 'en', 'today'), ('a2_day.today', 'pt_br', 'hoje'), ('a2_day.today', 'es', 'hoy'),
	('a2_day.yesterday', 'en', 'yesterday'), ('a2_day.yesterday', 'pt_br', 'ontem'), ('a2_day.yesterday', 'es', 'ayer'),
	('a2_day.happy', 'en', 'happy'), ('a2_day.happy', 'pt_br', 'feliz'), ('a2_day.happy', 'es', 'feliz'),
	('a2_day.tired', 'en', 'tired'), ('a2_day.tired', 'pt_br', 'cansado'), ('a2_day.tired', 'es', 'cansado'),
	('a2_day.hungry', 'en', 'hungry'), ('a2_day.hungry', 'pt_br', 'com fome'), ('a2_day.hungry', 'es', 'hambriento'),
	('a2_day.sad', 'en', 'sad'), ('a2_day.sad', 'pt_br', 'triste'), ('a2_day.sad', 'es', 'triste'),
	('a2_day.rain', 'en', 'rain'), ('a2_day.rain', 'pt_br', 'chuva'), ('a2_day.rain', 'es', 'lluvia'),
	('a2_day.sun', 'en', 'sun'), ('a2_day.sun', 'pt_br', 'sol'), ('a2_day.sun', 'es', 'sol'),
	('a2_day.wind', 'en', 'wind'), ('a2_day.wind', 'pt_br', 'vento'), ('a2_day.wind', 'es', 'viento'),
	('a2_day.cold', 'en', 'cold'), ('a2_day.cold', 'pt_br', 'frio'), ('a2_day.cold', 'es', 'frío');
