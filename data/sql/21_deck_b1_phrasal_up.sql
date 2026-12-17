-- Baralho B1 "Phrasal Verbs: UP": o conteúdo só existe em inglês, então o
-- baralho só aparece para quem está aprendendo inglês (learning_language = 'en').
-- Por isso os títulos existem só em 'en', e as dicas só nos idiomas de apoio.
-- As palavras têm os três idiomas: 'en' vai na carta, os outros no tooltip.

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b1_phrasal_up', 'B1', 50, 'en', 20);

INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b1_phrasal_up', 'en', 'Phrasal Verbs: UP');

INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b1_phrasal_up.rise', 'b1_phrasal_up', 1, 'word'),
	('b1_phrasal_up.more', 'b1_phrasal_up', 2, 'word'),
	('b1_phrasal_up.completely', 'b1_phrasal_up', 3, 'word'),
	('b1_phrasal_up.the_end', 'b1_phrasal_up', 4, 'word');

INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b1_phrasal_up.rise', 'en', 'UP = Rise', NULL),
	('b1_phrasal_up.rise', 'pt_br', NULL, 'UP no sentido literal: levantar, subir, sair do repouso.'),
	('b1_phrasal_up.rise', 'es', NULL, 'UP en sentido literal: levantar, subir, salir del reposo.'),
	('b1_phrasal_up.more', 'en', 'UP = More', NULL),
	('b1_phrasal_up.more', 'pt_br', NULL, 'UP dando ideia de aumento: mais rápido, mais alto, mais quente, mais feliz.'),
	('b1_phrasal_up.more', 'es', NULL, 'UP con idea de aumento: más rápido, más alto, más caliente, más feliz.'),
	('b1_phrasal_up.completely', 'en', 'UP = Completely', NULL),
	('b1_phrasal_up.completely', 'pt_br', NULL, 'UP dando ideia de fazer algo até o fim, por completo.'),
	('b1_phrasal_up.completely', 'es', NULL, 'UP con la idea de hacer algo hasta el final, por completo.'),
	('b1_phrasal_up.the_end', 'en', 'UP = The End', NULL),
	('b1_phrasal_up.the_end', 'pt_br', NULL, 'UP dando ideia de encerrar, parar ou chegar a um fim.'),
	('b1_phrasal_up.the_end', 'es', NULL, 'UP con la idea de terminar, parar o llegar a un fin.');

INSERT INTO cards (id, category_id, sort_order) VALUES
	('b1_phrasal_up.stand_up', 'b1_phrasal_up.rise', 1),
	('b1_phrasal_up.get_up', 'b1_phrasal_up.rise', 2),
	('b1_phrasal_up.wake_up', 'b1_phrasal_up.rise', 3),
	('b1_phrasal_up.pick_up', 'b1_phrasal_up.rise', 4),
	('b1_phrasal_up.climb_up', 'b1_phrasal_up.rise', 5),
	('b1_phrasal_up.speed_up', 'b1_phrasal_up.more', 1),
	('b1_phrasal_up.turn_up', 'b1_phrasal_up.more', 2),
	('b1_phrasal_up.warm_up', 'b1_phrasal_up.more', 3),
	('b1_phrasal_up.cheer_up', 'b1_phrasal_up.more', 4),
	('b1_phrasal_up.save_up', 'b1_phrasal_up.more', 5),
	('b1_phrasal_up.eat_up', 'b1_phrasal_up.completely', 1),
	('b1_phrasal_up.drink_up', 'b1_phrasal_up.completely', 2),
	('b1_phrasal_up.use_up', 'b1_phrasal_up.completely', 3),
	('b1_phrasal_up.clean_up', 'b1_phrasal_up.completely', 4),
	('b1_phrasal_up.fill_up', 'b1_phrasal_up.completely', 5),
	('b1_phrasal_up.give_up', 'b1_phrasal_up.the_end', 1),
	('b1_phrasal_up.break_up', 'b1_phrasal_up.the_end', 2),
	('b1_phrasal_up.hang_up', 'b1_phrasal_up.the_end', 3),
	('b1_phrasal_up.wrap_up', 'b1_phrasal_up.the_end', 4),
	('b1_phrasal_up.end_up', 'b1_phrasal_up.the_end', 5);

INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b1_phrasal_up.stand_up', 'en', 'stand up'), ('b1_phrasal_up.stand_up', 'pt_br', 'ficar de pé'), ('b1_phrasal_up.stand_up', 'es', 'ponerse de pie'),
	('b1_phrasal_up.get_up', 'en', 'get up'), ('b1_phrasal_up.get_up', 'pt_br', 'levantar-se (da cama)'), ('b1_phrasal_up.get_up', 'es', 'levantarse (de la cama)'),
	('b1_phrasal_up.wake_up', 'en', 'wake up'), ('b1_phrasal_up.wake_up', 'pt_br', 'acordar'), ('b1_phrasal_up.wake_up', 'es', 'despertarse'),
	('b1_phrasal_up.pick_up', 'en', 'pick up'), ('b1_phrasal_up.pick_up', 'pt_br', 'pegar / levantar do chão'), ('b1_phrasal_up.pick_up', 'es', 'recoger / levantar del suelo'),
	('b1_phrasal_up.climb_up', 'en', 'climb up'), ('b1_phrasal_up.climb_up', 'pt_br', 'subir escalando'), ('b1_phrasal_up.climb_up', 'es', 'subir trepando'),
	('b1_phrasal_up.speed_up', 'en', 'speed up'), ('b1_phrasal_up.speed_up', 'pt_br', 'acelerar'), ('b1_phrasal_up.speed_up', 'es', 'acelerar'),
	('b1_phrasal_up.turn_up', 'en', 'turn up'), ('b1_phrasal_up.turn_up', 'pt_br', 'aumentar (volume, temperatura)'), ('b1_phrasal_up.turn_up', 'es', 'subir (volumen, temperatura)'),
	('b1_phrasal_up.warm_up', 'en', 'warm up'), ('b1_phrasal_up.warm_up', 'pt_br', 'aquecer'), ('b1_phrasal_up.warm_up', 'es', 'calentar'),
	('b1_phrasal_up.cheer_up', 'en', 'cheer up'), ('b1_phrasal_up.cheer_up', 'pt_br', 'animar-se'), ('b1_phrasal_up.cheer_up', 'es', 'animarse'),
	('b1_phrasal_up.save_up', 'en', 'save up'), ('b1_phrasal_up.save_up', 'pt_br', 'juntar dinheiro'), ('b1_phrasal_up.save_up', 'es', 'ahorrar'),
	('b1_phrasal_up.eat_up', 'en', 'eat up'), ('b1_phrasal_up.eat_up', 'pt_br', 'comer tudo'), ('b1_phrasal_up.eat_up', 'es', 'comérselo todo'),
	('b1_phrasal_up.drink_up', 'en', 'drink up'), ('b1_phrasal_up.drink_up', 'pt_br', 'beber tudo'), ('b1_phrasal_up.drink_up', 'es', 'bebérselo todo'),
	('b1_phrasal_up.use_up', 'en', 'use up'), ('b1_phrasal_up.use_up', 'pt_br', 'gastar até acabar'), ('b1_phrasal_up.use_up', 'es', 'gastar hasta agotar'),
	('b1_phrasal_up.clean_up', 'en', 'clean up'), ('b1_phrasal_up.clean_up', 'pt_br', 'limpar tudo / arrumar'), ('b1_phrasal_up.clean_up', 'es', 'limpiar todo / ordenar'),
	('b1_phrasal_up.fill_up', 'en', 'fill up'), ('b1_phrasal_up.fill_up', 'pt_br', 'encher por completo'), ('b1_phrasal_up.fill_up', 'es', 'llenar por completo'),
	('b1_phrasal_up.give_up', 'en', 'give up'), ('b1_phrasal_up.give_up', 'pt_br', 'desistir'), ('b1_phrasal_up.give_up', 'es', 'rendirse'),
	('b1_phrasal_up.break_up', 'en', 'break up'), ('b1_phrasal_up.break_up', 'pt_br', 'terminar um namoro'), ('b1_phrasal_up.break_up', 'es', 'terminar una relación'),
	('b1_phrasal_up.hang_up', 'en', 'hang up'), ('b1_phrasal_up.hang_up', 'pt_br', 'desligar o telefone'), ('b1_phrasal_up.hang_up', 'es', 'colgar el teléfono'),
	('b1_phrasal_up.wrap_up', 'en', 'wrap up'), ('b1_phrasal_up.wrap_up', 'pt_br', 'finalizar / concluir'), ('b1_phrasal_up.wrap_up', 'es', 'finalizar / concluir'),
	('b1_phrasal_up.end_up', 'en', 'end up'), ('b1_phrasal_up.end_up', 'pt_br', 'acabar (em algum lugar ou situação)'), ('b1_phrasal_up.end_up', 'es', 'acabar (en algún lugar o situación)');
