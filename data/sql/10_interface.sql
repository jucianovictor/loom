-- Idiomas disponíveis e textos da interface.
-- Os textos com %s / %d são formatados pelo jogo; mantenha os marcadores.

INSERT INTO languages (code, native_name, sort_order) VALUES
	('en', 'English', 1),
	('pt_br', 'Português', 2),
	('es', 'Español', 3);

-- Tela de idiomas
INSERT INTO ui_texts (text_key, language_code, value) VALUES
	('LANG_UNDERSTAND', 'en', 'I understand'), ('LANG_UNDERSTAND', 'pt_br', 'Eu entendo'), ('LANG_UNDERSTAND', 'es', 'Entiendo'),
	('LANG_LEARN', 'en', 'I want to learn'), ('LANG_LEARN', 'pt_br', 'Quero aprender'), ('LANG_LEARN', 'es', 'Quiero aprender'),
	('LANG_DIFFERENT', 'en', 'Choose two different languages.'), ('LANG_DIFFERENT', 'pt_br', 'Escolha dois idiomas diferentes.'), ('LANG_DIFFERENT', 'es', 'Elige dos idiomas distintos.'),
	('LANG_START', 'en', 'play'), ('LANG_START', 'pt_br', 'jogar'), ('LANG_START', 'es', 'jugar');

-- HUD e tabuleiro
INSERT INTO ui_texts (text_key, language_code, value) VALUES
	('HUD_LEVEL', 'en', 'level %s'), ('HUD_LEVEL', 'pt_br', 'nível %s'), ('HUD_LEVEL', 'es', 'nivel %s'),
	('HUD_GROUPS', 'en', '%d/%d groups'), ('HUD_GROUPS', 'pt_br', '%d/%d grupos'), ('HUD_GROUPS', 'es', '%d/%d grupos'),
	('HUD_MOVES', 'en', 'moves'), ('HUD_MOVES', 'pt_br', 'jogadas'), ('HUD_MOVES', 'es', 'jugadas'),
	('HUD_HELP', 'en', 'Finish a category on a base and that pile disappears. Then you can start a new category there.'), ('HUD_HELP', 'pt_br', 'Ao concluir uma categoria em uma base, essa pilha desaparece. Em seguida, você pode começar uma nova categoria nessa base.'), ('HUD_HELP', 'es', 'Al completar una categoría en una base, esa pila desaparece. Después puedes empezar una categoría nueva ahí.'),
	('HUD_COMBO', 'en', 'combo x%d'), ('HUD_COMBO', 'pt_br', 'combo x%d'), ('HUD_COMBO', 'es', 'combo x%d'),
	('HUD_RESTART', 'en', 'restart'), ('HUD_RESTART', 'pt_br', 'reiniciar'), ('HUD_RESTART', 'es', 'reiniciar'),
	('HUD_LEVELS', 'en', 'levels'), ('HUD_LEVELS', 'pt_br', 'níveis'), ('HUD_LEVELS', 'es', 'niveles'),
	('MENU_LEVELS', 'en', 'levels'), ('MENU_LEVELS', 'pt_br', 'níveis'), ('MENU_LEVELS', 'es', 'niveles'),
	('MENU_BACK', 'en', 'back'), ('MENU_BACK', 'pt_br', 'voltar'), ('MENU_BACK', 'es', 'volver'),
	('BANNER_GROUP_COMPLETE', 'en', 'group complete'), ('BANNER_GROUP_COMPLETE', 'pt_br', 'grupo completo'), ('BANNER_GROUP_COMPLETE', 'es', 'grupo completo'),
	('LABEL_CATEGORY', 'en', 'category'), ('LABEL_CATEGORY', 'pt_br', 'categoria'), ('LABEL_CATEGORY', 'es', 'categoría'),
	('LABEL_AGAIN', 'en', 'again'), ('LABEL_AGAIN', 'pt_br', 'de novo'), ('LABEL_AGAIN', 'es', 'otra vez');

-- Painel de cores. As chaves COLOR_ROLE_* seguem os nomes de Palette.ROLES.
INSERT INTO ui_texts (text_key, language_code, value) VALUES
	('COLOR_TITLE', 'en', 'colors'), ('COLOR_TITLE', 'pt_br', 'cores'), ('COLOR_TITLE', 'es', 'colores'),
	('COLOR_COPY', 'en', 'copy'), ('COLOR_COPY', 'pt_br', 'copiar'), ('COLOR_COPY', 'es', 'copiar'),
	('COLOR_COPIED', 'en', 'copied'), ('COLOR_COPIED', 'pt_br', 'copiado'), ('COLOR_COPIED', 'es', 'copiado'),
	('COLOR_RESET', 'en', 'reset'), ('COLOR_RESET', 'pt_br', 'restaurar'), ('COLOR_RESET', 'es', 'restaurar'),
	('COLOR_HUE', 'en', 'hue'), ('COLOR_HUE', 'pt_br', 'matiz'), ('COLOR_HUE', 'es', 'tono'),
	('COLOR_SATURATION', 'en', 'saturation'), ('COLOR_SATURATION', 'pt_br', 'saturação'), ('COLOR_SATURATION', 'es', 'saturación'),
	('COLOR_VALUE', 'en', 'brightness'), ('COLOR_VALUE', 'pt_br', 'brilho'), ('COLOR_VALUE', 'es', 'brillo'),
	('COLOR_ROLE_BACKGROUND', 'en', 'Background'), ('COLOR_ROLE_BACKGROUND', 'pt_br', 'Fundo'), ('COLOR_ROLE_BACKGROUND', 'es', 'Fondo'),
	('COLOR_ROLE_CARD', 'en', 'Cards'), ('COLOR_ROLE_CARD', 'pt_br', 'Cartas'), ('COLOR_ROLE_CARD', 'es', 'Cartas'),
	('COLOR_ROLE_CATEGORY', 'en', 'Categories'), ('COLOR_ROLE_CATEGORY', 'pt_br', 'Categorias'), ('COLOR_ROLE_CATEGORY', 'es', 'Categorías'),
	('COLOR_ROLE_ACCENT', 'en', 'Accent'), ('COLOR_ROLE_ACCENT', 'pt_br', 'Destaque'), ('COLOR_ROLE_ACCENT', 'es', 'Acento'),
	('COLOR_ROLE_SURFACE', 'en', 'Panels'), ('COLOR_ROLE_SURFACE', 'pt_br', 'Painéis'), ('COLOR_ROLE_SURFACE', 'es', 'Paneles'),
	('COLOR_ROLE_INK', 'en', 'Text'), ('COLOR_ROLE_INK', 'pt_br', 'Texto'), ('COLOR_ROLE_INK', 'es', 'Texto'),
	('COLOR_ROLE_HIGHLIGHT', 'en', 'Highlight'), ('COLOR_ROLE_HIGHLIGHT', 'pt_br', 'Realce'), ('COLOR_ROLE_HIGHLIGHT', 'es', 'Realce');

-- Mensagens
INSERT INTO ui_texts (text_key, language_code, value) VALUES
	('MSG_WRONG_CATEGORY', 'en', 'Not a match.'), ('MSG_WRONG_CATEGORY', 'pt_br', 'Não combina.'), ('MSG_WRONG_CATEGORY', 'es', 'No combina.'),
	('MSG_WRONG_CATEGORY_PENALTY', 'en', 'Not a match (-%d).'), ('MSG_WRONG_CATEGORY_PENALTY', 'pt_br', 'Não combina (-%d).'), ('MSG_WRONG_CATEGORY_PENALTY', 'es', 'No combina (-%d).'),
	('MSG_NEEDS_CATEGORY', 'en', 'Start the pile with a category card.'), ('MSG_NEEDS_CATEGORY', 'pt_br', 'Comece a pilha com uma carta de categoria.'), ('MSG_NEEDS_CATEGORY', 'es', 'Empieza la pila con una carta de categoría.'),
	('MSG_RULE', 'en', 'That card can''t go there.'), ('MSG_RULE', 'pt_br', 'Essa carta não pode ir aí.'), ('MSG_RULE', 'es', 'Esa carta no puede ir ahí.'),
	('MSG_INSPECT_HINT', 'en', 'Drag the ? onto a card to see its meaning.'), ('MSG_INSPECT_HINT', 'pt_br', 'Arraste o ? até uma carta para ver o significado.'), ('MSG_INSPECT_HINT', 'es', 'Arrastra el ? hasta una carta para ver su significado.'),
	('MSG_INSPECT_NONE', 'en', 'You have used both hints.'), ('MSG_INSPECT_NONE', 'pt_br', 'Você já usou as 2 dicas.'), ('MSG_INSPECT_NONE', 'es', 'Ya usaste las 2 pistas.'),
	('MSG_DECK_ERROR', 'en', 'Couldn''t load the deck.'), ('MSG_DECK_ERROR', 'pt_br', 'Não foi possível carregar o baralho.'), ('MSG_DECK_ERROR', 'es', 'No se pudo cargar la baraja.'),
	('MSG_NO_DECKS', 'en', 'No decks for this language yet.'), ('MSG_NO_DECKS', 'pt_br', 'Ainda não há baralhos para este idioma.'), ('MSG_NO_DECKS', 'es', 'Aún no hay barajas para este idioma.');

-- Modais de fim de partida
INSERT INTO ui_texts (text_key, language_code, value) VALUES
	('END_VICTORY_TITLE', 'en', 'you did it!'), ('END_VICTORY_TITLE', 'pt_br', 'você conseguiu!'), ('END_VICTORY_TITLE', 'es', '¡lo lograste!'),
	('END_VICTORY_SUBTITLE', 'en', 'You completed every group in “%s”.'), ('END_VICTORY_SUBTITLE', 'pt_br', 'Você completou todos os grupos de “%s”.'), ('END_VICTORY_SUBTITLE', 'es', 'Completaste todos los grupos de “%s”.'),
	('END_STATS', 'en', '%d moves used · %d left'), ('END_STATS', 'pt_br', '%d movimentos usados · %d restantes'), ('END_STATS', 'es', '%d movimientos usados · %d restantes'),
	('END_NEXT_DECK', 'en', 'next deck'), ('END_NEXT_DECK', 'pt_br', 'próximo baralho'), ('END_NEXT_DECK', 'es', 'siguiente baraja'),
	('END_PLAY_AGAIN', 'en', 'play again'), ('END_PLAY_AGAIN', 'pt_br', 'jogar de novo'), ('END_PLAY_AGAIN', 'es', 'jugar de nuevo'),
	('END_OUT_TITLE', 'en', 'out of moves'), ('END_OUT_TITLE', 'pt_br', 'sem movimentos'), ('END_OUT_TITLE', 'es', 'sin movimientos'),
	('END_OUT_SUBTITLE', 'en', 'Take a breath. Keep going from here or restart the deck.'), ('END_OUT_SUBTITLE', 'pt_br', 'Respira. Continue de onde parou ou recomece o baralho.'), ('END_OUT_SUBTITLE', 'es', 'Respira. Sigue desde aquí o reinicia la baraja.'),
	('END_EXTRA_MOVES', 'en', '+%d moves'), ('END_EXTRA_MOVES', 'pt_br', '+%d movimentos'), ('END_EXTRA_MOVES', 'es', '+%d movimientos'),
	('END_RESTART_DECK', 'en', 'restart deck'), ('END_RESTART_DECK', 'pt_br', 'reiniciar baralho'), ('END_RESTART_DECK', 'es', 'reiniciar baraja');
