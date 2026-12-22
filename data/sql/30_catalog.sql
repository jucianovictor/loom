-- 50 baralhos extras. 12 deles têm uma categoria de ícone;
-- com o baralho ilustrado que já existia, o catálogo fica em 13 de 55 (cerca de 24%).

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_fruit', 'A1', 40, NULL, 100);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_fruit', 'en', 'Fruits'), ('a1_fruit', 'pt_br', 'Frutas'), ('a1_fruit', 'es', 'Frutas');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_fruit.things', 'a1_fruit', 1, 'icon'),
	('a1_fruit.colors', 'a1_fruit', 2, 'word'),
	('a1_fruit.taste', 'a1_fruit', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_fruit.things', 'en', 'Fruits', 'Names of common fruits.'),
	('a1_fruit.things', 'pt_br', 'Frutas', 'Nomes de frutas comuns.'),
	('a1_fruit.things', 'es', 'Frutas', 'Nombres de frutas comunes.'),
	('a1_fruit.colors', 'en', 'Colors', 'Colors you see on fruit.'),
	('a1_fruit.colors', 'pt_br', 'Cores', 'Cores que você vê na fruta.'),
	('a1_fruit.colors', 'es', 'Colores', 'Colores que ves en la fruta.'),
	('a1_fruit.taste', 'en', 'Taste', 'Words for how fruit tastes.'),
	('a1_fruit.taste', 'pt_br', 'Sabor', 'Palavras para o sabor da fruta.'),
	('a1_fruit.taste', 'es', 'Sabor', 'Palabras para el sabor de la fruta.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_fruit.apple', 'a1_fruit.things', 1),
	('a1_fruit.banana', 'a1_fruit.things', 2),
	('a1_fruit.orange', 'a1_fruit.things', 3),
	('a1_fruit.grape', 'a1_fruit.things', 4),
	('a1_fruit.red', 'a1_fruit.colors', 1),
	('a1_fruit.yellow', 'a1_fruit.colors', 2),
	('a1_fruit.green', 'a1_fruit.colors', 3),
	('a1_fruit.purple', 'a1_fruit.colors', 4),
	('a1_fruit.sweet', 'a1_fruit.taste', 1),
	('a1_fruit.sour', 'a1_fruit.taste', 2),
	('a1_fruit.juicy', 'a1_fruit.taste', 3),
	('a1_fruit.ripe', 'a1_fruit.taste', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_fruit.apple', 'en', 'apple'), ('a1_fruit.apple', 'pt_br', 'maçã'), ('a1_fruit.apple', 'es', 'manzana'),
	('a1_fruit.banana', 'en', 'banana'), ('a1_fruit.banana', 'pt_br', 'banana'), ('a1_fruit.banana', 'es', 'plátano'),
	('a1_fruit.orange', 'en', 'orange'), ('a1_fruit.orange', 'pt_br', 'laranja'), ('a1_fruit.orange', 'es', 'naranja'),
	('a1_fruit.grape', 'en', 'grape'), ('a1_fruit.grape', 'pt_br', 'uva'), ('a1_fruit.grape', 'es', 'uva'),
	('a1_fruit.red', 'en', 'red'), ('a1_fruit.red', 'pt_br', 'vermelho'), ('a1_fruit.red', 'es', 'rojo'),
	('a1_fruit.yellow', 'en', 'yellow'), ('a1_fruit.yellow', 'pt_br', 'amarelo'), ('a1_fruit.yellow', 'es', 'amarillo'),
	('a1_fruit.green', 'en', 'green'), ('a1_fruit.green', 'pt_br', 'verde'), ('a1_fruit.green', 'es', 'verde'),
	('a1_fruit.purple', 'en', 'purple'), ('a1_fruit.purple', 'pt_br', 'roxo'), ('a1_fruit.purple', 'es', 'morado'),
	('a1_fruit.sweet', 'en', 'sweet'), ('a1_fruit.sweet', 'pt_br', 'doce'), ('a1_fruit.sweet', 'es', 'dulce'),
	('a1_fruit.sour', 'en', 'sour'), ('a1_fruit.sour', 'pt_br', 'azedo'), ('a1_fruit.sour', 'es', 'ácido'),
	('a1_fruit.juicy', 'en', 'juicy'), ('a1_fruit.juicy', 'pt_br', 'suculento'), ('a1_fruit.juicy', 'es', 'jugoso'),
	('a1_fruit.ripe', 'en', 'ripe'), ('a1_fruit.ripe', 'pt_br', 'maduro'), ('a1_fruit.ripe', 'es', 'maduro');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_clothes', 'A1', 40, NULL, 110);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_clothes', 'en', 'Clothes'), ('a1_clothes', 'pt_br', 'Roupas'), ('a1_clothes', 'es', 'Ropa');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_clothes.pieces', 'a1_clothes', 1, 'icon'),
	('a1_clothes.more', 'a1_clothes', 2, 'word'),
	('a1_clothes.actions', 'a1_clothes', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_clothes.pieces', 'en', 'Clothes', 'Pieces of clothing you can point at.'),
	('a1_clothes.pieces', 'pt_br', 'Roupas', 'Peças de roupa que dá para apontar.'),
	('a1_clothes.pieces', 'es', 'Ropa', 'Prendas de ropa que puedes señalar.'),
	('a1_clothes.more', 'en', 'More clothes', 'More things you wear.'),
	('a1_clothes.more', 'pt_br', 'Mais roupas', 'Mais coisas que você veste.'),
	('a1_clothes.more', 'es', 'Más ropa', 'Más cosas que te pones.'),
	('a1_clothes.actions', 'en', 'Using them', 'What you do with clothes.'),
	('a1_clothes.actions', 'pt_br', 'Usar', 'O que você faz com a roupa.'),
	('a1_clothes.actions', 'es', 'Usarlas', 'Lo que haces con la ropa.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_clothes.shirt', 'a1_clothes.pieces', 1),
	('a1_clothes.shoe', 'a1_clothes.pieces', 2),
	('a1_clothes.hat', 'a1_clothes.pieces', 3),
	('a1_clothes.dress', 'a1_clothes.pieces', 4),
	('a1_clothes.sock', 'a1_clothes.more', 1),
	('a1_clothes.coat', 'a1_clothes.more', 2),
	('a1_clothes.pants', 'a1_clothes.more', 3),
	('a1_clothes.scarf', 'a1_clothes.more', 4),
	('a1_clothes.wear', 'a1_clothes.actions', 1),
	('a1_clothes.wash', 'a1_clothes.actions', 2),
	('a1_clothes.fold', 'a1_clothes.actions', 3),
	('a1_clothes.size', 'a1_clothes.actions', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_clothes.shirt', 'en', 'shirt'), ('a1_clothes.shirt', 'pt_br', 'camisa'), ('a1_clothes.shirt', 'es', 'camisa'),
	('a1_clothes.shoe', 'en', 'shoe'), ('a1_clothes.shoe', 'pt_br', 'sapato'), ('a1_clothes.shoe', 'es', 'zapato'),
	('a1_clothes.hat', 'en', 'hat'), ('a1_clothes.hat', 'pt_br', 'chapéu'), ('a1_clothes.hat', 'es', 'sombrero'),
	('a1_clothes.dress', 'en', 'dress'), ('a1_clothes.dress', 'pt_br', 'vestido'), ('a1_clothes.dress', 'es', 'vestido'),
	('a1_clothes.sock', 'en', 'sock'), ('a1_clothes.sock', 'pt_br', 'meia'), ('a1_clothes.sock', 'es', 'calcetín'),
	('a1_clothes.coat', 'en', 'coat'), ('a1_clothes.coat', 'pt_br', 'casaco'), ('a1_clothes.coat', 'es', 'abrigo'),
	('a1_clothes.pants', 'en', 'pants'), ('a1_clothes.pants', 'pt_br', 'calça'), ('a1_clothes.pants', 'es', 'pantalón'),
	('a1_clothes.scarf', 'en', 'scarf'), ('a1_clothes.scarf', 'pt_br', 'cachecol'), ('a1_clothes.scarf', 'es', 'bufanda'),
	('a1_clothes.wear', 'en', 'wear'), ('a1_clothes.wear', 'pt_br', 'vestir'), ('a1_clothes.wear', 'es', 'poner'),
	('a1_clothes.wash', 'en', 'wash'), ('a1_clothes.wash', 'pt_br', 'lavar'), ('a1_clothes.wash', 'es', 'lavar'),
	('a1_clothes.fold', 'en', 'fold'), ('a1_clothes.fold', 'pt_br', 'dobrar'), ('a1_clothes.fold', 'es', 'doblar'),
	('a1_clothes.size', 'en', 'size'), ('a1_clothes.size', 'pt_br', 'tamanho'), ('a1_clothes.size', 'es', 'talla');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_weather', 'A1', 40, NULL, 120);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_weather', 'en', 'Weather'), ('a1_weather', 'pt_br', 'Clima'), ('a1_weather', 'es', 'Clima');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_weather.sky', 'a1_weather', 1, 'icon'),
	('a1_weather.feel', 'a1_weather', 2, 'word'),
	('a1_weather.words', 'a1_weather', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_weather.sky', 'en', 'Sky', 'What you see in the sky.'),
	('a1_weather.sky', 'pt_br', 'Céu', 'O que você vê no céu.'),
	('a1_weather.sky', 'es', 'Cielo', 'Lo que ves en el cielo.'),
	('a1_weather.feel', 'en', 'How it feels', 'How the weather feels.'),
	('a1_weather.feel', 'pt_br', 'Sensação', 'Como o clima é sentido.'),
	('a1_weather.feel', 'es', 'Sensación', 'Cómo se siente el clima.'),
	('a1_weather.words', 'en', 'Weather words', 'Useful words about the weather.'),
	('a1_weather.words', 'pt_br', 'Palavras', 'Palavras úteis sobre o clima.'),
	('a1_weather.words', 'es', 'Palabras', 'Palabras útiles sobre el clima.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_weather.sun', 'a1_weather.sky', 1),
	('a1_weather.rain', 'a1_weather.sky', 2),
	('a1_weather.cloud', 'a1_weather.sky', 3),
	('a1_weather.snow', 'a1_weather.sky', 4),
	('a1_weather.hot', 'a1_weather.feel', 1),
	('a1_weather.cold', 'a1_weather.feel', 2),
	('a1_weather.wind', 'a1_weather.feel', 3),
	('a1_weather.storm', 'a1_weather.feel', 4),
	('a1_weather.sky', 'a1_weather.words', 1),
	('a1_weather.season', 'a1_weather.words', 2),
	('a1_weather.rainbow', 'a1_weather.words', 3),
	('a1_weather.umbrella', 'a1_weather.words', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_weather.sun', 'en', 'sun'), ('a1_weather.sun', 'pt_br', 'sol'), ('a1_weather.sun', 'es', 'sol'),
	('a1_weather.rain', 'en', 'rain'), ('a1_weather.rain', 'pt_br', 'chuva'), ('a1_weather.rain', 'es', 'lluvia'),
	('a1_weather.cloud', 'en', 'cloud'), ('a1_weather.cloud', 'pt_br', 'nuvem'), ('a1_weather.cloud', 'es', 'nube'),
	('a1_weather.snow', 'en', 'snow'), ('a1_weather.snow', 'pt_br', 'neve'), ('a1_weather.snow', 'es', 'nieve'),
	('a1_weather.hot', 'en', 'hot'), ('a1_weather.hot', 'pt_br', 'quente'), ('a1_weather.hot', 'es', 'caliente'),
	('a1_weather.cold', 'en', 'cold'), ('a1_weather.cold', 'pt_br', 'frio'), ('a1_weather.cold', 'es', 'frío'),
	('a1_weather.wind', 'en', 'wind'), ('a1_weather.wind', 'pt_br', 'vento'), ('a1_weather.wind', 'es', 'viento'),
	('a1_weather.storm', 'en', 'storm'), ('a1_weather.storm', 'pt_br', 'tempestade'), ('a1_weather.storm', 'es', 'tormenta'),
	('a1_weather.sky', 'en', 'sky'), ('a1_weather.sky', 'pt_br', 'céu'), ('a1_weather.sky', 'es', 'cielo'),
	('a1_weather.season', 'en', 'season'), ('a1_weather.season', 'pt_br', 'estação'), ('a1_weather.season', 'es', 'estación'),
	('a1_weather.rainbow', 'en', 'rainbow'), ('a1_weather.rainbow', 'pt_br', 'arco-íris'), ('a1_weather.rainbow', 'es', 'arcoíris'),
	('a1_weather.umbrella', 'en', 'umbrella'), ('a1_weather.umbrella', 'pt_br', 'guarda-chuva'), ('a1_weather.umbrella', 'es', 'paraguas');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_body', 'A1', 40, NULL, 130);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_body', 'en', 'The Body'), ('a1_body', 'pt_br', 'O Corpo'), ('a1_body', 'es', 'El Cuerpo');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_body.parts', 'a1_body', 1, 'icon'),
	('a1_body.face', 'a1_body', 2, 'word'),
	('a1_body.more', 'a1_body', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_body.parts', 'en', 'Body', 'Parts of the body you can see.'),
	('a1_body.parts', 'pt_br', 'Corpo', 'Partes do corpo que você vê.'),
	('a1_body.parts', 'es', 'Cuerpo', 'Partes del cuerpo que ves.'),
	('a1_body.face', 'en', 'Head', 'The head and what is on it.'),
	('a1_body.face', 'pt_br', 'Cabeça', 'A cabeça e o que está nela.'),
	('a1_body.face', 'es', 'Cabeza', 'La cabeza y lo que hay en ella.'),
	('a1_body.more', 'en', 'More parts', 'More body words.'),
	('a1_body.more', 'pt_br', 'Mais partes', 'Mais palavras do corpo.'),
	('a1_body.more', 'es', 'Más partes', 'Más palabras del cuerpo.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_body.hand', 'a1_body.parts', 1),
	('a1_body.eye', 'a1_body.parts', 2),
	('a1_body.ear', 'a1_body.parts', 3),
	('a1_body.foot', 'a1_body.parts', 4),
	('a1_body.head', 'a1_body.face', 1),
	('a1_body.mouth', 'a1_body.face', 2),
	('a1_body.nose', 'a1_body.face', 3),
	('a1_body.arm', 'a1_body.face', 4),
	('a1_body.hair', 'a1_body.more', 1),
	('a1_body.tooth', 'a1_body.more', 2),
	('a1_body.finger', 'a1_body.more', 3),
	('a1_body.knee', 'a1_body.more', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_body.hand', 'en', 'hand'), ('a1_body.hand', 'pt_br', 'mão'), ('a1_body.hand', 'es', 'mano'),
	('a1_body.eye', 'en', 'eye'), ('a1_body.eye', 'pt_br', 'olho'), ('a1_body.eye', 'es', 'ojo'),
	('a1_body.ear', 'en', 'ear'), ('a1_body.ear', 'pt_br', 'orelha'), ('a1_body.ear', 'es', 'oreja'),
	('a1_body.foot', 'en', 'foot'), ('a1_body.foot', 'pt_br', 'pé'), ('a1_body.foot', 'es', 'pie'),
	('a1_body.head', 'en', 'head'), ('a1_body.head', 'pt_br', 'cabeça'), ('a1_body.head', 'es', 'cabeza'),
	('a1_body.mouth', 'en', 'mouth'), ('a1_body.mouth', 'pt_br', 'boca'), ('a1_body.mouth', 'es', 'boca'),
	('a1_body.nose', 'en', 'nose'), ('a1_body.nose', 'pt_br', 'nariz'), ('a1_body.nose', 'es', 'nariz'),
	('a1_body.arm', 'en', 'arm'), ('a1_body.arm', 'pt_br', 'braço'), ('a1_body.arm', 'es', 'brazo'),
	('a1_body.hair', 'en', 'hair'), ('a1_body.hair', 'pt_br', 'cabelo'), ('a1_body.hair', 'es', 'pelo'),
	('a1_body.tooth', 'en', 'tooth'), ('a1_body.tooth', 'pt_br', 'dente'), ('a1_body.tooth', 'es', 'diente'),
	('a1_body.finger', 'en', 'finger'), ('a1_body.finger', 'pt_br', 'dedo'), ('a1_body.finger', 'es', 'dedo'),
	('a1_body.knee', 'en', 'knee'), ('a1_body.knee', 'pt_br', 'joelho'), ('a1_body.knee', 'es', 'rodilla');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_transport', 'A1', 40, NULL, 140);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_transport', 'en', 'Transport'), ('a1_transport', 'pt_br', 'Transporte'), ('a1_transport', 'es', 'Transporte');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_transport.rides', 'a1_transport', 1, 'icon'),
	('a1_transport.place', 'a1_transport', 2, 'word'),
	('a1_transport.pace', 'a1_transport', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_transport.rides', 'en', 'Vehicles', 'Ways to get around.'),
	('a1_transport.rides', 'pt_br', 'Veículos', 'Jeitos de se deslocar.'),
	('a1_transport.rides', 'es', 'Vehículos', 'Maneras de moverse.'),
	('a1_transport.place', 'en', 'On the way', 'Words you meet while traveling in the city.'),
	('a1_transport.place', 'pt_br', 'No caminho', 'Palavras do caminho na cidade.'),
	('a1_transport.place', 'es', 'En el camino', 'Palabras del camino en la ciudad.'),
	('a1_transport.pace', 'en', 'Pace', 'How the trip goes.'),
	('a1_transport.pace', 'pt_br', 'Ritmo', 'Como a viagem anda.'),
	('a1_transport.pace', 'es', 'Ritmo', 'Cómo va el viaje.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_transport.car', 'a1_transport.rides', 1),
	('a1_transport.bus', 'a1_transport.rides', 2),
	('a1_transport.bicycle', 'a1_transport.rides', 3),
	('a1_transport.train', 'a1_transport.rides', 4),
	('a1_transport.ticket', 'a1_transport.place', 1),
	('a1_transport.station', 'a1_transport.place', 2),
	('a1_transport.driver', 'a1_transport.place', 3),
	('a1_transport.road', 'a1_transport.place', 4),
	('a1_transport.fast', 'a1_transport.pace', 1),
	('a1_transport.slow', 'a1_transport.pace', 2),
	('a1_transport.late', 'a1_transport.pace', 3),
	('a1_transport.stop', 'a1_transport.pace', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_transport.car', 'en', 'car'), ('a1_transport.car', 'pt_br', 'carro'), ('a1_transport.car', 'es', 'coche'),
	('a1_transport.bus', 'en', 'bus'), ('a1_transport.bus', 'pt_br', 'ônibus'), ('a1_transport.bus', 'es', 'autobús'),
	('a1_transport.bicycle', 'en', 'bicycle'), ('a1_transport.bicycle', 'pt_br', 'bicicleta'), ('a1_transport.bicycle', 'es', 'bicicleta'),
	('a1_transport.train', 'en', 'train'), ('a1_transport.train', 'pt_br', 'trem'), ('a1_transport.train', 'es', 'tren'),
	('a1_transport.ticket', 'en', 'ticket'), ('a1_transport.ticket', 'pt_br', 'bilhete'), ('a1_transport.ticket', 'es', 'billete'),
	('a1_transport.station', 'en', 'station'), ('a1_transport.station', 'pt_br', 'estação'), ('a1_transport.station', 'es', 'estación'),
	('a1_transport.driver', 'en', 'driver'), ('a1_transport.driver', 'pt_br', 'motorista'), ('a1_transport.driver', 'es', 'conductor'),
	('a1_transport.road', 'en', 'road'), ('a1_transport.road', 'pt_br', 'estrada'), ('a1_transport.road', 'es', 'carretera'),
	('a1_transport.fast', 'en', 'fast'), ('a1_transport.fast', 'pt_br', 'rápido'), ('a1_transport.fast', 'es', 'rápido'),
	('a1_transport.slow', 'en', 'slow'), ('a1_transport.slow', 'pt_br', 'devagar'), ('a1_transport.slow', 'es', 'lento'),
	('a1_transport.late', 'en', 'late'), ('a1_transport.late', 'pt_br', 'atrasado'), ('a1_transport.late', 'es', 'tarde'),
	('a1_transport.stop', 'en', 'stop'), ('a1_transport.stop', 'pt_br', 'parada'), ('a1_transport.stop', 'es', 'parada');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_market', 'A2', 40, NULL, 150);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_market', 'en', 'At the Market'), ('a2_market', 'pt_br', 'No Mercado'), ('a2_market', 'es', 'En el Mercado');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_market.food', 'a2_market', 1, 'icon'),
	('a2_market.stall', 'a2_market', 2, 'word'),
	('a2_market.words', 'a2_market', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_market.food', 'en', 'Food', 'Food you can buy.'),
	('a2_market.food', 'pt_br', 'Comida', 'Comida que você compra.'),
	('a2_market.food', 'es', 'Comida', 'Comida que compras.'),
	('a2_market.stall', 'en', 'The stall', 'Things around the stall.'),
	('a2_market.stall', 'pt_br', 'A banca', 'Coisas em volta da banca.'),
	('a2_market.stall', 'es', 'El puesto', 'Cosas alrededor del puesto.'),
	('a2_market.words', 'en', 'Choosing', 'Words for choosing what to buy.'),
	('a2_market.words', 'pt_br', 'Escolha', 'Palavras para escolher a compra.'),
	('a2_market.words', 'es', 'Elegir', 'Palabras para elegir la compra.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_market.bread', 'a2_market.food', 1),
	('a2_market.cheese', 'a2_market.food', 2),
	('a2_market.egg', 'a2_market.food', 3),
	('a2_market.rice', 'a2_market.food', 4),
	('a2_market.price', 'a2_market.stall', 1),
	('a2_market.bag', 'a2_market.stall', 2),
	('a2_market.list', 'a2_market.stall', 3),
	('a2_market.scale', 'a2_market.stall', 4),
	('a2_market.fresh', 'a2_market.words', 1),
	('a2_market.cheap', 'a2_market.words', 2),
	('a2_market.heavy', 'a2_market.words', 3),
	('a2_market.full', 'a2_market.words', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_market.bread', 'en', 'bread'), ('a2_market.bread', 'pt_br', 'pão'), ('a2_market.bread', 'es', 'pan'),
	('a2_market.cheese', 'en', 'cheese'), ('a2_market.cheese', 'pt_br', 'queijo'), ('a2_market.cheese', 'es', 'queso'),
	('a2_market.egg', 'en', 'egg'), ('a2_market.egg', 'pt_br', 'ovo'), ('a2_market.egg', 'es', 'huevo'),
	('a2_market.rice', 'en', 'rice'), ('a2_market.rice', 'pt_br', 'arroz'), ('a2_market.rice', 'es', 'arroz'),
	('a2_market.price', 'en', 'price'), ('a2_market.price', 'pt_br', 'preço'), ('a2_market.price', 'es', 'precio'),
	('a2_market.bag', 'en', 'bag'), ('a2_market.bag', 'pt_br', 'sacola'), ('a2_market.bag', 'es', 'bolsa'),
	('a2_market.list', 'en', 'list'), ('a2_market.list', 'pt_br', 'lista'), ('a2_market.list', 'es', 'lista'),
	('a2_market.scale', 'en', 'scale'), ('a2_market.scale', 'pt_br', 'balança'), ('a2_market.scale', 'es', 'báscula'),
	('a2_market.fresh', 'en', 'fresh'), ('a2_market.fresh', 'pt_br', 'fresco'), ('a2_market.fresh', 'es', 'fresco'),
	('a2_market.cheap', 'en', 'cheap'), ('a2_market.cheap', 'pt_br', 'barato'), ('a2_market.cheap', 'es', 'barato'),
	('a2_market.heavy', 'en', 'heavy'), ('a2_market.heavy', 'pt_br', 'pesado'), ('a2_market.heavy', 'es', 'pesado'),
	('a2_market.full', 'en', 'full'), ('a2_market.full', 'pt_br', 'cheio'), ('a2_market.full', 'es', 'lleno');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_garden', 'A2', 40, NULL, 160);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_garden', 'en', 'The Garden'), ('a2_garden', 'pt_br', 'O Jardim'), ('a2_garden', 'es', 'El Jardín');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_garden.nature', 'a2_garden', 1, 'icon'),
	('a2_garden.work', 'a2_garden', 2, 'word'),
	('a2_garden.place', 'a2_garden', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_garden.nature', 'en', 'In the garden', 'Things growing or sitting outside.'),
	('a2_garden.nature', 'pt_br', 'No jardim', 'Coisas que crescem ou ficam lá fora.'),
	('a2_garden.nature', 'es', 'En el jardín', 'Cosas que crecen o están afuera.'),
	('a2_garden.work', 'en', 'Gardening', 'What you do in a garden.'),
	('a2_garden.work', 'pt_br', 'Cuidar', 'O que você faz no jardim.'),
	('a2_garden.work', 'es', 'Cuidar', 'Lo que haces en un jardín.'),
	('a2_garden.place', 'en', 'Around', 'The space around the plants.'),
	('a2_garden.place', 'pt_br', 'Em volta', 'O espaço em volta das plantas.'),
	('a2_garden.place', 'es', 'Alrededor', 'El espacio alrededor de las plantas.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_garden.tree', 'a2_garden.nature', 1),
	('a2_garden.flower', 'a2_garden.nature', 2),
	('a2_garden.leaf', 'a2_garden.nature', 3),
	('a2_garden.stone', 'a2_garden.nature', 4),
	('a2_garden.plant', 'a2_garden.work', 1),
	('a2_garden.water', 'a2_garden.work', 2),
	('a2_garden.seed', 'a2_garden.work', 3),
	('a2_garden.soil', 'a2_garden.work', 4),
	('a2_garden.shade', 'a2_garden.place', 1),
	('a2_garden.path', 'a2_garden.place', 2),
	('a2_garden.grass', 'a2_garden.place', 3),
	('a2_garden.pot', 'a2_garden.place', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_garden.tree', 'en', 'tree'), ('a2_garden.tree', 'pt_br', 'árvore'), ('a2_garden.tree', 'es', 'árbol'),
	('a2_garden.flower', 'en', 'flower'), ('a2_garden.flower', 'pt_br', 'flor'), ('a2_garden.flower', 'es', 'flor'),
	('a2_garden.leaf', 'en', 'leaf'), ('a2_garden.leaf', 'pt_br', 'folha'), ('a2_garden.leaf', 'es', 'hoja'),
	('a2_garden.stone', 'en', 'stone'), ('a2_garden.stone', 'pt_br', 'pedra'), ('a2_garden.stone', 'es', 'piedra'),
	('a2_garden.plant', 'en', 'plant'), ('a2_garden.plant', 'pt_br', 'planta'), ('a2_garden.plant', 'es', 'planta'),
	('a2_garden.water', 'en', 'water'), ('a2_garden.water', 'pt_br', 'água'), ('a2_garden.water', 'es', 'agua'),
	('a2_garden.seed', 'en', 'seed'), ('a2_garden.seed', 'pt_br', 'semente'), ('a2_garden.seed', 'es', 'semilla'),
	('a2_garden.soil', 'en', 'soil'), ('a2_garden.soil', 'pt_br', 'terra'), ('a2_garden.soil', 'es', 'tierra'),
	('a2_garden.shade', 'en', 'shade'), ('a2_garden.shade', 'pt_br', 'sombra'), ('a2_garden.shade', 'es', 'sombra'),
	('a2_garden.path', 'en', 'path'), ('a2_garden.path', 'pt_br', 'caminho'), ('a2_garden.path', 'es', 'camino'),
	('a2_garden.grass', 'en', 'grass'), ('a2_garden.grass', 'pt_br', 'grama'), ('a2_garden.grass', 'es', 'césped'),
	('a2_garden.pot', 'en', 'pot'), ('a2_garden.pot', 'pt_br', 'vaso'), ('a2_garden.pot', 'es', 'maceta');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_school', 'A2', 40, NULL, 170);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_school', 'en', 'At School'), ('a2_school', 'pt_br', 'Na Escola'), ('a2_school', 'es', 'En la Escuela');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_school.tools', 'a2_school', 1, 'icon'),
	('a2_school.people', 'a2_school', 2, 'word'),
	('a2_school.verbs', 'a2_school', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_school.tools', 'en', 'School things', 'Objects you take to school.'),
	('a2_school.tools', 'pt_br', 'Material', 'Objetos que você leva para a escola.'),
	('a2_school.tools', 'es', 'Material', 'Objetos que llevas a la escuela.'),
	('a2_school.people', 'en', 'People', 'People and moments at school.'),
	('a2_school.people', 'pt_br', 'Pessoas', 'Pessoas e momentos na escola.'),
	('a2_school.people', 'es', 'Personas', 'Personas y momentos en la escuela.'),
	('a2_school.verbs', 'en', 'In class', 'What you do in class.'),
	('a2_school.verbs', 'pt_br', 'Na aula', 'O que você faz na aula.'),
	('a2_school.verbs', 'es', 'En clase', 'Lo que haces en clase.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_school.book', 'a2_school.tools', 1),
	('a2_school.pen', 'a2_school.tools', 2),
	('a2_school.pencil', 'a2_school.tools', 3),
	('a2_school.bag', 'a2_school.tools', 4),
	('a2_school.class', 'a2_school.people', 1),
	('a2_school.teacher', 'a2_school.people', 2),
	('a2_school.student', 'a2_school.people', 3),
	('a2_school.homework', 'a2_school.people', 4),
	('a2_school.read', 'a2_school.verbs', 1),
	('a2_school.write', 'a2_school.verbs', 2),
	('a2_school.ask', 'a2_school.verbs', 3),
	('a2_school.answer', 'a2_school.verbs', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_school.book', 'en', 'book'), ('a2_school.book', 'pt_br', 'livro'), ('a2_school.book', 'es', 'libro'),
	('a2_school.pen', 'en', 'pen'), ('a2_school.pen', 'pt_br', 'caneta'), ('a2_school.pen', 'es', 'bolígrafo'),
	('a2_school.pencil', 'en', 'pencil'), ('a2_school.pencil', 'pt_br', 'lápis'), ('a2_school.pencil', 'es', 'lápiz'),
	('a2_school.bag', 'en', 'bag'), ('a2_school.bag', 'pt_br', 'mochila'), ('a2_school.bag', 'es', 'mochila'),
	('a2_school.class', 'en', 'class'), ('a2_school.class', 'pt_br', 'aula'), ('a2_school.class', 'es', 'clase'),
	('a2_school.teacher', 'en', 'teacher'), ('a2_school.teacher', 'pt_br', 'professor'), ('a2_school.teacher', 'es', 'profesor'),
	('a2_school.student', 'en', 'student'), ('a2_school.student', 'pt_br', 'aluno'), ('a2_school.student', 'es', 'alumno'),
	('a2_school.homework', 'en', 'homework'), ('a2_school.homework', 'pt_br', 'lição'), ('a2_school.homework', 'es', 'tarea'),
	('a2_school.read', 'en', 'read'), ('a2_school.read', 'pt_br', 'ler'), ('a2_school.read', 'es', 'leer'),
	('a2_school.write', 'en', 'write'), ('a2_school.write', 'pt_br', 'escrever'), ('a2_school.write', 'es', 'escribir'),
	('a2_school.ask', 'en', 'ask'), ('a2_school.ask', 'pt_br', 'perguntar'), ('a2_school.ask', 'es', 'preguntar'),
	('a2_school.answer', 'en', 'answer'), ('a2_school.answer', 'pt_br', 'responder'), ('a2_school.answer', 'es', 'responder');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_sports', 'A2', 40, NULL, 180);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_sports', 'en', 'Sports'), ('a2_sports', 'pt_br', 'Esportes'), ('a2_sports', 'es', 'Deportes');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_sports.gear', 'a2_sports', 1, 'icon'),
	('a2_sports.match', 'a2_sports', 2, 'word'),
	('a2_sports.verbs', 'a2_sports', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_sports.gear', 'en', 'Gear', 'Objects used in sports.'),
	('a2_sports.gear', 'pt_br', 'Equipamento', 'Objetos usados no esporte.'),
	('a2_sports.gear', 'es', 'Equipo', 'Objetos usados en el deporte.'),
	('a2_sports.match', 'en', 'The match', 'Words from a game.'),
	('a2_sports.match', 'pt_br', 'A partida', 'Palavras de uma partida.'),
	('a2_sports.match', 'es', 'El partido', 'Palabras de un partido.'),
	('a2_sports.verbs', 'en', 'Playing', 'What players do.'),
	('a2_sports.verbs', 'pt_br', 'Jogar', 'O que os jogadores fazem.'),
	('a2_sports.verbs', 'es', 'Jugar', 'Lo que hacen los jugadores.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_sports.ball', 'a2_sports.gear', 1),
	('a2_sports.racket', 'a2_sports.gear', 2),
	('a2_sports.medal', 'a2_sports.gear', 3),
	('a2_sports.helmet', 'a2_sports.gear', 4),
	('a2_sports.team', 'a2_sports.match', 1),
	('a2_sports.coach', 'a2_sports.match', 2),
	('a2_sports.score', 'a2_sports.match', 3),
	('a2_sports.game', 'a2_sports.match', 4),
	('a2_sports.win', 'a2_sports.verbs', 1),
	('a2_sports.lose', 'a2_sports.verbs', 2),
	('a2_sports.train', 'a2_sports.verbs', 3),
	('a2_sports.rest', 'a2_sports.verbs', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_sports.ball', 'en', 'ball'), ('a2_sports.ball', 'pt_br', 'bola'), ('a2_sports.ball', 'es', 'balón'),
	('a2_sports.racket', 'en', 'racket'), ('a2_sports.racket', 'pt_br', 'raquete'), ('a2_sports.racket', 'es', 'raqueta'),
	('a2_sports.medal', 'en', 'medal'), ('a2_sports.medal', 'pt_br', 'medalha'), ('a2_sports.medal', 'es', 'medalla'),
	('a2_sports.helmet', 'en', 'helmet'), ('a2_sports.helmet', 'pt_br', 'capacete'), ('a2_sports.helmet', 'es', 'casco'),
	('a2_sports.team', 'en', 'team'), ('a2_sports.team', 'pt_br', 'time'), ('a2_sports.team', 'es', 'equipo'),
	('a2_sports.coach', 'en', 'coach'), ('a2_sports.coach', 'pt_br', 'técnico'), ('a2_sports.coach', 'es', 'entrenador'),
	('a2_sports.score', 'en', 'score'), ('a2_sports.score', 'pt_br', 'placar'), ('a2_sports.score', 'es', 'marcador'),
	('a2_sports.game', 'en', 'game'), ('a2_sports.game', 'pt_br', 'jogo'), ('a2_sports.game', 'es', 'partido'),
	('a2_sports.win', 'en', 'win'), ('a2_sports.win', 'pt_br', 'ganhar'), ('a2_sports.win', 'es', 'ganar'),
	('a2_sports.lose', 'en', 'lose'), ('a2_sports.lose', 'pt_br', 'perder'), ('a2_sports.lose', 'es', 'perder'),
	('a2_sports.train', 'en', 'train'), ('a2_sports.train', 'pt_br', 'treinar'), ('a2_sports.train', 'es', 'entrenar'),
	('a2_sports.rest', 'en', 'rest'), ('a2_sports.rest', 'pt_br', 'descansar'), ('a2_sports.rest', 'es', 'descansar');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b1_city', 'B1', 40, NULL, 190);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b1_city', 'en', 'In the City'), ('b1_city', 'pt_br', 'Na Cidade'), ('b1_city', 'es', 'En la Ciudad');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b1_city.places', 'b1_city', 1, 'icon'),
	('b1_city.feel', 'b1_city', 2, 'word'),
	('b1_city.life', 'b1_city', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b1_city.places', 'en', 'Places', 'Things you see on a city walk.'),
	('b1_city.places', 'pt_br', 'Lugares', 'Coisas de um passeio na cidade.'),
	('b1_city.places', 'es', 'Lugares', 'Cosas de un paseo por la ciudad.'),
	('b1_city.feel', 'en', 'Around you', 'What the city feels like.'),
	('b1_city.feel', 'pt_br', 'Em volta', 'Como a cidade se apresenta.'),
	('b1_city.feel', 'es', 'Alrededor', 'Cómo se siente la ciudad.'),
	('b1_city.life', 'en', 'City life', 'Everyday city words.'),
	('b1_city.life', 'pt_br', 'Vida na cidade', 'Palavras do dia a dia na cidade.'),
	('b1_city.life', 'es', 'Vida urbana', 'Palabras del día a día en la ciudad.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b1_city.bridge', 'b1_city.places', 1),
	('b1_city.tower', 'b1_city.places', 2),
	('b1_city.street', 'b1_city.places', 3),
	('b1_city.bench', 'b1_city.places', 4),
	('b1_city.traffic', 'b1_city.feel', 1),
	('b1_city.noise', 'b1_city.feel', 2),
	('b1_city.crowd', 'b1_city.feel', 3),
	('b1_city.map', 'b1_city.feel', 4),
	('b1_city.commute', 'b1_city.life', 1),
	('b1_city.rent', 'b1_city.life', 2),
	('b1_city.neighbor', 'b1_city.life', 3),
	('b1_city.corner', 'b1_city.life', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b1_city.bridge', 'en', 'bridge'), ('b1_city.bridge', 'pt_br', 'ponte'), ('b1_city.bridge', 'es', 'puente'),
	('b1_city.tower', 'en', 'tower'), ('b1_city.tower', 'pt_br', 'torre'), ('b1_city.tower', 'es', 'torre'),
	('b1_city.street', 'en', 'street'), ('b1_city.street', 'pt_br', 'rua'), ('b1_city.street', 'es', 'calle'),
	('b1_city.bench', 'en', 'bench'), ('b1_city.bench', 'pt_br', 'banco'), ('b1_city.bench', 'es', 'banco'),
	('b1_city.traffic', 'en', 'traffic'), ('b1_city.traffic', 'pt_br', 'trânsito'), ('b1_city.traffic', 'es', 'tráfico'),
	('b1_city.noise', 'en', 'noise'), ('b1_city.noise', 'pt_br', 'barulho'), ('b1_city.noise', 'es', 'ruido'),
	('b1_city.crowd', 'en', 'crowd'), ('b1_city.crowd', 'pt_br', 'multidão'), ('b1_city.crowd', 'es', 'multitud'),
	('b1_city.map', 'en', 'map'), ('b1_city.map', 'pt_br', 'mapa'), ('b1_city.map', 'es', 'mapa'),
	('b1_city.commute', 'en', 'commute'), ('b1_city.commute', 'pt_br', 'trajeto'), ('b1_city.commute', 'es', 'trayecto'),
	('b1_city.rent', 'en', 'rent'), ('b1_city.rent', 'pt_br', 'aluguel'), ('b1_city.rent', 'es', 'alquiler'),
	('b1_city.neighbor', 'en', 'neighbor'), ('b1_city.neighbor', 'pt_br', 'vizinho'), ('b1_city.neighbor', 'es', 'vecino'),
	('b1_city.corner', 'en', 'corner'), ('b1_city.corner', 'pt_br', 'esquina'), ('b1_city.corner', 'es', 'esquina');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b1_desk', 'B1', 40, NULL, 200);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b1_desk', 'en', 'At the Desk'), ('b1_desk', 'pt_br', 'Na Mesa'), ('b1_desk', 'es', 'En el Escritorio');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b1_desk.objects', 'b1_desk', 1, 'icon'),
	('b1_desk.work', 'b1_desk', 2, 'word'),
	('b1_desk.mood', 'b1_desk', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b1_desk.objects', 'en', 'On the desk', 'Objects that sit on a desk.'),
	('b1_desk.objects', 'pt_br', 'Na mesa', 'Objetos que ficam na mesa.'),
	('b1_desk.objects', 'es', 'En la mesa', 'Objetos que están en el escritorio.'),
	('b1_desk.work', 'en', 'Work', 'Words from a workday.'),
	('b1_desk.work', 'pt_br', 'Trabalho', 'Palavras de um dia de trabalho.'),
	('b1_desk.work', 'es', 'Trabajo', 'Palabras de un día de trabajo.'),
	('b1_desk.mood', 'en', 'How it goes', 'Words for the pace of work.'),
	('b1_desk.mood', 'pt_br', 'Como vai', 'Palavras para o ritmo do trabalho.'),
	('b1_desk.mood', 'es', 'Cómo va', 'Palabras para el ritmo del trabajo.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b1_desk.laptop', 'b1_desk.objects', 1),
	('b1_desk.phone', 'b1_desk.objects', 2),
	('b1_desk.clock', 'b1_desk.objects', 3),
	('b1_desk.key', 'b1_desk.objects', 4),
	('b1_desk.email', 'b1_desk.work', 1),
	('b1_desk.meeting', 'b1_desk.work', 2),
	('b1_desk.deadline', 'b1_desk.work', 3),
	('b1_desk.note', 'b1_desk.work', 4),
	('b1_desk.busy', 'b1_desk.mood', 1),
	('b1_desk.late', 'b1_desk.mood', 2),
	('b1_desk.ready', 'b1_desk.mood', 3),
	('b1_desk.urgent', 'b1_desk.mood', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b1_desk.laptop', 'en', 'laptop'), ('b1_desk.laptop', 'pt_br', 'notebook'), ('b1_desk.laptop', 'es', 'portátil'),
	('b1_desk.phone', 'en', 'phone'), ('b1_desk.phone', 'pt_br', 'telefone'), ('b1_desk.phone', 'es', 'teléfono'),
	('b1_desk.clock', 'en', 'clock'), ('b1_desk.clock', 'pt_br', 'relógio'), ('b1_desk.clock', 'es', 'reloj'),
	('b1_desk.key', 'en', 'key'), ('b1_desk.key', 'pt_br', 'chave'), ('b1_desk.key', 'es', 'llave'),
	('b1_desk.email', 'en', 'email'), ('b1_desk.email', 'pt_br', 'e-mail'), ('b1_desk.email', 'es', 'correo'),
	('b1_desk.meeting', 'en', 'meeting'), ('b1_desk.meeting', 'pt_br', 'reunião'), ('b1_desk.meeting', 'es', 'reunión'),
	('b1_desk.deadline', 'en', 'deadline'), ('b1_desk.deadline', 'pt_br', 'prazo'), ('b1_desk.deadline', 'es', 'plazo'),
	('b1_desk.note', 'en', 'note'), ('b1_desk.note', 'pt_br', 'nota'), ('b1_desk.note', 'es', 'nota'),
	('b1_desk.busy', 'en', 'busy'), ('b1_desk.busy', 'pt_br', 'ocupado'), ('b1_desk.busy', 'es', 'ocupado'),
	('b1_desk.late', 'en', 'late'), ('b1_desk.late', 'pt_br', 'atrasado'), ('b1_desk.late', 'es', 'tarde'),
	('b1_desk.ready', 'en', 'ready'), ('b1_desk.ready', 'pt_br', 'pronto'), ('b1_desk.ready', 'es', 'listo'),
	('b1_desk.urgent', 'en', 'urgent'), ('b1_desk.urgent', 'pt_br', 'urgente'), ('b1_desk.urgent', 'es', 'urgente');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b2_music', 'B2', 40, NULL, 210);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b2_music', 'en', 'Music'), ('b2_music', 'pt_br', 'Música'), ('b2_music', 'es', 'Música');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b2_music.instruments', 'b2_music', 1, 'icon'),
	('b2_music.song', 'b2_music', 2, 'word'),
	('b2_music.stage', 'b2_music', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b2_music.instruments', 'en', 'Instruments', 'Instruments you can see.'),
	('b2_music.instruments', 'pt_br', 'Instrumentos', 'Instrumentos que você vê.'),
	('b2_music.instruments', 'es', 'Instrumentos', 'Instrumentos que puedes ver.'),
	('b2_music.song', 'en', 'The song', 'Parts of a song.'),
	('b2_music.song', 'pt_br', 'A música', 'Partes de uma música.'),
	('b2_music.song', 'es', 'La canción', 'Partes de una canción.'),
	('b2_music.stage', 'en', 'On stage', 'What musicians do.'),
	('b2_music.stage', 'pt_br', 'No palco', 'O que os músicos fazem.'),
	('b2_music.stage', 'es', 'En el escenario', 'Lo que hacen los músicos.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b2_music.guitar', 'b2_music.instruments', 1),
	('b2_music.piano', 'b2_music.instruments', 2),
	('b2_music.drum', 'b2_music.instruments', 3),
	('b2_music.microphone', 'b2_music.instruments', 4),
	('b2_music.melody', 'b2_music.song', 1),
	('b2_music.rhythm', 'b2_music.song', 2),
	('b2_music.chorus', 'b2_music.song', 3),
	('b2_music.verse', 'b2_music.song', 4),
	('b2_music.rehearse', 'b2_music.stage', 1),
	('b2_music.perform', 'b2_music.stage', 2),
	('b2_music.record', 'b2_music.stage', 3),
	('b2_music.audience', 'b2_music.stage', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b2_music.guitar', 'en', 'guitar'), ('b2_music.guitar', 'pt_br', 'violão'), ('b2_music.guitar', 'es', 'guitarra'),
	('b2_music.piano', 'en', 'piano'), ('b2_music.piano', 'pt_br', 'piano'), ('b2_music.piano', 'es', 'piano'),
	('b2_music.drum', 'en', 'drum'), ('b2_music.drum', 'pt_br', 'tambor'), ('b2_music.drum', 'es', 'tambor'),
	('b2_music.microphone', 'en', 'microphone'), ('b2_music.microphone', 'pt_br', 'microfone'), ('b2_music.microphone', 'es', 'micrófono'),
	('b2_music.melody', 'en', 'melody'), ('b2_music.melody', 'pt_br', 'melodia'), ('b2_music.melody', 'es', 'melodía'),
	('b2_music.rhythm', 'en', 'rhythm'), ('b2_music.rhythm', 'pt_br', 'ritmo'), ('b2_music.rhythm', 'es', 'ritmo'),
	('b2_music.chorus', 'en', 'chorus'), ('b2_music.chorus', 'pt_br', 'refrão'), ('b2_music.chorus', 'es', 'estribillo'),
	('b2_music.verse', 'en', 'verse'), ('b2_music.verse', 'pt_br', 'verso'), ('b2_music.verse', 'es', 'verso'),
	('b2_music.rehearse', 'en', 'rehearse'), ('b2_music.rehearse', 'pt_br', 'ensaiar'), ('b2_music.rehearse', 'es', 'ensayar'),
	('b2_music.perform', 'en', 'perform'), ('b2_music.perform', 'pt_br', 'apresentar'), ('b2_music.perform', 'es', 'actuar'),
	('b2_music.record', 'en', 'record'), ('b2_music.record', 'pt_br', 'gravar'), ('b2_music.record', 'es', 'grabar'),
	('b2_music.audience', 'en', 'audience'), ('b2_music.audience', 'pt_br', 'público'), ('b2_music.audience', 'es', 'público');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_family', 'A1', 40, NULL, 220);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_family', 'en', 'Family'), ('a1_family', 'pt_br', 'Família'), ('a1_family', 'es', 'Familia');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_family.close', 'a1_family', 1, 'word'),
	('a1_family.more', 'a1_family', 2, 'word'),
	('a1_family.home', 'a1_family', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_family.close', 'en', 'Close family', 'The people closest to you.'),
	('a1_family.close', 'pt_br', 'Família próxima', 'As pessoas mais próximas.'),
	('a1_family.close', 'es', 'Familia cercana', 'Las personas más cercanas.'),
	('a1_family.more', 'en', 'More family', 'Other relatives.'),
	('a1_family.more', 'pt_br', 'Mais família', 'Outros parentes.'),
	('a1_family.more', 'es', 'Más familia', 'Otros parientes.'),
	('a1_family.home', 'en', 'At home', 'Words that go with family.'),
	('a1_family.home', 'pt_br', 'Em casa', 'Palavras que andam com a família.'),
	('a1_family.home', 'es', 'En casa', 'Palabras que van con la familia.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_family.mother', 'a1_family.close', 1),
	('a1_family.father', 'a1_family.close', 2),
	('a1_family.sister', 'a1_family.close', 3),
	('a1_family.brother', 'a1_family.close', 4),
	('a1_family.baby', 'a1_family.more', 1),
	('a1_family.uncle', 'a1_family.more', 2),
	('a1_family.aunt', 'a1_family.more', 3),
	('a1_family.cousin', 'a1_family.more', 4),
	('a1_family.house', 'a1_family.home', 1),
	('a1_family.love', 'a1_family.home', 2),
	('a1_family.care', 'a1_family.home', 3),
	('a1_family.visit', 'a1_family.home', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_family.mother', 'en', 'mother'), ('a1_family.mother', 'pt_br', 'mãe'), ('a1_family.mother', 'es', 'madre'),
	('a1_family.father', 'en', 'father'), ('a1_family.father', 'pt_br', 'pai'), ('a1_family.father', 'es', 'padre'),
	('a1_family.sister', 'en', 'sister'), ('a1_family.sister', 'pt_br', 'irmã'), ('a1_family.sister', 'es', 'hermana'),
	('a1_family.brother', 'en', 'brother'), ('a1_family.brother', 'pt_br', 'irmão'), ('a1_family.brother', 'es', 'hermano'),
	('a1_family.baby', 'en', 'baby'), ('a1_family.baby', 'pt_br', 'bebê'), ('a1_family.baby', 'es', 'bebé'),
	('a1_family.uncle', 'en', 'uncle'), ('a1_family.uncle', 'pt_br', 'tio'), ('a1_family.uncle', 'es', 'tío'),
	('a1_family.aunt', 'en', 'aunt'), ('a1_family.aunt', 'pt_br', 'tia'), ('a1_family.aunt', 'es', 'tía'),
	('a1_family.cousin', 'en', 'cousin'), ('a1_family.cousin', 'pt_br', 'primo'), ('a1_family.cousin', 'es', 'primo'),
	('a1_family.house', 'en', 'house'), ('a1_family.house', 'pt_br', 'casa'), ('a1_family.house', 'es', 'casa'),
	('a1_family.love', 'en', 'love'), ('a1_family.love', 'pt_br', 'amor'), ('a1_family.love', 'es', 'amor'),
	('a1_family.care', 'en', 'care'), ('a1_family.care', 'pt_br', 'cuidado'), ('a1_family.care', 'es', 'cuidado'),
	('a1_family.visit', 'en', 'visit'), ('a1_family.visit', 'pt_br', 'visita'), ('a1_family.visit', 'es', 'visita');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_colors', 'A1', 40, NULL, 230);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_colors', 'en', 'Colors'), ('a1_colors', 'pt_br', 'Cores'), ('a1_colors', 'es', 'Colores');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_colors.warm', 'a1_colors', 1, 'word'),
	('a1_colors.cool', 'a1_colors', 2, 'word'),
	('a1_colors.basic', 'a1_colors', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_colors.warm', 'en', 'Warm colors', 'Warm colors.'),
	('a1_colors.warm', 'pt_br', 'Cores quentes', 'Cores quentes.'),
	('a1_colors.warm', 'es', 'Colores cálidos', 'Colores cálidos.'),
	('a1_colors.cool', 'en', 'Cool colors', 'Cool colors.'),
	('a1_colors.cool', 'pt_br', 'Cores frias', 'Cores frias.'),
	('a1_colors.cool', 'es', 'Colores fríos', 'Colores fríos.'),
	('a1_colors.basic', 'en', 'Basics', 'Basic colors.'),
	('a1_colors.basic', 'pt_br', 'Básicas', 'Cores básicas.'),
	('a1_colors.basic', 'es', 'Básicos', 'Colores básicos.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_colors.red', 'a1_colors.warm', 1),
	('a1_colors.orange', 'a1_colors.warm', 2),
	('a1_colors.yellow', 'a1_colors.warm', 3),
	('a1_colors.pink', 'a1_colors.warm', 4),
	('a1_colors.blue', 'a1_colors.cool', 1),
	('a1_colors.green', 'a1_colors.cool', 2),
	('a1_colors.purple', 'a1_colors.cool', 3),
	('a1_colors.brown', 'a1_colors.cool', 4),
	('a1_colors.black', 'a1_colors.basic', 1),
	('a1_colors.white', 'a1_colors.basic', 2),
	('a1_colors.gray', 'a1_colors.basic', 3),
	('a1_colors.gold', 'a1_colors.basic', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_colors.red', 'en', 'red'), ('a1_colors.red', 'pt_br', 'vermelho'), ('a1_colors.red', 'es', 'rojo'),
	('a1_colors.orange', 'en', 'orange'), ('a1_colors.orange', 'pt_br', 'laranja'), ('a1_colors.orange', 'es', 'naranja'),
	('a1_colors.yellow', 'en', 'yellow'), ('a1_colors.yellow', 'pt_br', 'amarelo'), ('a1_colors.yellow', 'es', 'amarillo'),
	('a1_colors.pink', 'en', 'pink'), ('a1_colors.pink', 'pt_br', 'rosa'), ('a1_colors.pink', 'es', 'rosa'),
	('a1_colors.blue', 'en', 'blue'), ('a1_colors.blue', 'pt_br', 'azul'), ('a1_colors.blue', 'es', 'azul'),
	('a1_colors.green', 'en', 'green'), ('a1_colors.green', 'pt_br', 'verde'), ('a1_colors.green', 'es', 'verde'),
	('a1_colors.purple', 'en', 'purple'), ('a1_colors.purple', 'pt_br', 'roxo'), ('a1_colors.purple', 'es', 'morado'),
	('a1_colors.brown', 'en', 'brown'), ('a1_colors.brown', 'pt_br', 'marrom'), ('a1_colors.brown', 'es', 'marrón'),
	('a1_colors.black', 'en', 'black'), ('a1_colors.black', 'pt_br', 'preto'), ('a1_colors.black', 'es', 'negro'),
	('a1_colors.white', 'en', 'white'), ('a1_colors.white', 'pt_br', 'branco'), ('a1_colors.white', 'es', 'blanco'),
	('a1_colors.gray', 'en', 'gray'), ('a1_colors.gray', 'pt_br', 'cinza'), ('a1_colors.gray', 'es', 'gris'),
	('a1_colors.gold', 'en', 'gold'), ('a1_colors.gold', 'pt_br', 'dourado'), ('a1_colors.gold', 'es', 'dorado');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_numbers', 'A1', 40, NULL, 240);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_numbers', 'en', 'Numbers'), ('a1_numbers', 'pt_br', 'Números'), ('a1_numbers', 'es', 'Números');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_numbers.small', 'a1_numbers', 1, 'word'),
	('a1_numbers.more', 'a1_numbers', 2, 'word'),
	('a1_numbers.amounts', 'a1_numbers', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_numbers.small', 'en', 'Small numbers', 'The first numbers.'),
	('a1_numbers.small', 'pt_br', 'Números pequenos', 'Os primeiros números.'),
	('a1_numbers.small', 'es', 'Números pequeños', 'Los primeros números.'),
	('a1_numbers.more', 'en', 'More numbers', 'A few more numbers.'),
	('a1_numbers.more', 'pt_br', 'Mais números', 'Mais alguns números.'),
	('a1_numbers.more', 'es', 'Más números', 'Algunos números más.'),
	('a1_numbers.amounts', 'en', 'Amounts', 'Words for how many.'),
	('a1_numbers.amounts', 'pt_br', 'Quantidades', 'Palavras para quantidade.'),
	('a1_numbers.amounts', 'es', 'Cantidades', 'Palabras para cantidad.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_numbers.one', 'a1_numbers.small', 1),
	('a1_numbers.two', 'a1_numbers.small', 2),
	('a1_numbers.three', 'a1_numbers.small', 3),
	('a1_numbers.four', 'a1_numbers.small', 4),
	('a1_numbers.five', 'a1_numbers.more', 1),
	('a1_numbers.six', 'a1_numbers.more', 2),
	('a1_numbers.seven', 'a1_numbers.more', 3),
	('a1_numbers.eight', 'a1_numbers.more', 4),
	('a1_numbers.ten', 'a1_numbers.amounts', 1),
	('a1_numbers.hundred', 'a1_numbers.amounts', 2),
	('a1_numbers.many', 'a1_numbers.amounts', 3),
	('a1_numbers.few', 'a1_numbers.amounts', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_numbers.one', 'en', 'one'), ('a1_numbers.one', 'pt_br', 'um'), ('a1_numbers.one', 'es', 'uno'),
	('a1_numbers.two', 'en', 'two'), ('a1_numbers.two', 'pt_br', 'dois'), ('a1_numbers.two', 'es', 'dos'),
	('a1_numbers.three', 'en', 'three'), ('a1_numbers.three', 'pt_br', 'três'), ('a1_numbers.three', 'es', 'tres'),
	('a1_numbers.four', 'en', 'four'), ('a1_numbers.four', 'pt_br', 'quatro'), ('a1_numbers.four', 'es', 'cuatro'),
	('a1_numbers.five', 'en', 'five'), ('a1_numbers.five', 'pt_br', 'cinco'), ('a1_numbers.five', 'es', 'cinco'),
	('a1_numbers.six', 'en', 'six'), ('a1_numbers.six', 'pt_br', 'seis'), ('a1_numbers.six', 'es', 'seis'),
	('a1_numbers.seven', 'en', 'seven'), ('a1_numbers.seven', 'pt_br', 'sete'), ('a1_numbers.seven', 'es', 'siete'),
	('a1_numbers.eight', 'en', 'eight'), ('a1_numbers.eight', 'pt_br', 'oito'), ('a1_numbers.eight', 'es', 'ocho'),
	('a1_numbers.ten', 'en', 'ten'), ('a1_numbers.ten', 'pt_br', 'dez'), ('a1_numbers.ten', 'es', 'diez'),
	('a1_numbers.hundred', 'en', 'hundred'), ('a1_numbers.hundred', 'pt_br', 'cem'), ('a1_numbers.hundred', 'es', 'cien'),
	('a1_numbers.many', 'en', 'many'), ('a1_numbers.many', 'pt_br', 'muitos'), ('a1_numbers.many', 'es', 'muchos'),
	('a1_numbers.few', 'en', 'few'), ('a1_numbers.few', 'pt_br', 'poucos'), ('a1_numbers.few', 'es', 'pocos');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_days', 'A1', 40, NULL, 250);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_days', 'en', 'Days'), ('a1_days', 'pt_br', 'Dias'), ('a1_days', 'es', 'Días');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_days.start', 'a1_days', 1, 'word'),
	('a1_days.end', 'a1_days', 2, 'word'),
	('a1_days.when', 'a1_days', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_days.start', 'en', 'Weekdays', 'The first days of the week.'),
	('a1_days.start', 'pt_br', 'Dias úteis', 'Os primeiros dias da semana.'),
	('a1_days.start', 'es', 'Entre semana', 'Los primeros días de la semana.'),
	('a1_days.end', 'en', 'The weekend', 'The end of the week.'),
	('a1_days.end', 'pt_br', 'O fim de semana', 'O fim da semana.'),
	('a1_days.end', 'es', 'El fin de semana', 'El final de la semana.'),
	('a1_days.when', 'en', 'When', 'Words for when something happens.'),
	('a1_days.when', 'pt_br', 'Quando', 'Palavras para quando algo acontece.'),
	('a1_days.when', 'es', 'Cuándo', 'Palabras para cuándo pasa algo.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_days.monday', 'a1_days.start', 1),
	('a1_days.tuesday', 'a1_days.start', 2),
	('a1_days.wednesday', 'a1_days.start', 3),
	('a1_days.thursday', 'a1_days.start', 4),
	('a1_days.friday', 'a1_days.end', 1),
	('a1_days.saturday', 'a1_days.end', 2),
	('a1_days.sunday', 'a1_days.end', 3),
	('a1_days.weekend', 'a1_days.end', 4),
	('a1_days.today', 'a1_days.when', 1),
	('a1_days.tomorrow', 'a1_days.when', 2),
	('a1_days.yesterday', 'a1_days.when', 3),
	('a1_days.night', 'a1_days.when', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_days.monday', 'en', 'monday'), ('a1_days.monday', 'pt_br', 'segunda'), ('a1_days.monday', 'es', 'lunes'),
	('a1_days.tuesday', 'en', 'tuesday'), ('a1_days.tuesday', 'pt_br', 'terça'), ('a1_days.tuesday', 'es', 'martes'),
	('a1_days.wednesday', 'en', 'wednesday'), ('a1_days.wednesday', 'pt_br', 'quarta'), ('a1_days.wednesday', 'es', 'miércoles'),
	('a1_days.thursday', 'en', 'thursday'), ('a1_days.thursday', 'pt_br', 'quinta'), ('a1_days.thursday', 'es', 'jueves'),
	('a1_days.friday', 'en', 'friday'), ('a1_days.friday', 'pt_br', 'sexta'), ('a1_days.friday', 'es', 'viernes'),
	('a1_days.saturday', 'en', 'saturday'), ('a1_days.saturday', 'pt_br', 'sábado'), ('a1_days.saturday', 'es', 'sábado'),
	('a1_days.sunday', 'en', 'sunday'), ('a1_days.sunday', 'pt_br', 'domingo'), ('a1_days.sunday', 'es', 'domingo'),
	('a1_days.weekend', 'en', 'weekend'), ('a1_days.weekend', 'pt_br', 'fim de semana'), ('a1_days.weekend', 'es', 'fin de semana'),
	('a1_days.today', 'en', 'today'), ('a1_days.today', 'pt_br', 'hoje'), ('a1_days.today', 'es', 'hoy'),
	('a1_days.tomorrow', 'en', 'tomorrow'), ('a1_days.tomorrow', 'pt_br', 'amanhã'), ('a1_days.tomorrow', 'es', 'mañana'),
	('a1_days.yesterday', 'en', 'yesterday'), ('a1_days.yesterday', 'pt_br', 'ontem'), ('a1_days.yesterday', 'es', 'ayer'),
	('a1_days.night', 'en', 'night'), ('a1_days.night', 'pt_br', 'noite'), ('a1_days.night', 'es', 'noche');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_rooms', 'A1', 40, NULL, 260);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_rooms', 'en', 'Rooms'), ('a1_rooms', 'pt_br', 'Cômodos'), ('a1_rooms', 'es', 'Habitaciones');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_rooms.rooms', 'a1_rooms', 1, 'word'),
	('a1_rooms.parts', 'a1_rooms', 2, 'word'),
	('a1_rooms.things', 'a1_rooms', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_rooms.rooms', 'en', 'Rooms', 'Rooms in a home.'),
	('a1_rooms.rooms', 'pt_br', 'Cômodos', 'Cômodos de uma casa.'),
	('a1_rooms.rooms', 'es', 'Habitaciones', 'Habitaciones de una casa.'),
	('a1_rooms.parts', 'en', 'Parts', 'Parts of a room.'),
	('a1_rooms.parts', 'pt_br', 'Partes', 'Partes de um cômodo.'),
	('a1_rooms.parts', 'es', 'Partes', 'Partes de una habitación.'),
	('a1_rooms.things', 'en', 'Furniture', 'Things you find in a room.'),
	('a1_rooms.things', 'pt_br', 'Móveis', 'Coisas que ficam no cômodo.'),
	('a1_rooms.things', 'es', 'Muebles', 'Cosas que hay en la habitación.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_rooms.kitchen', 'a1_rooms.rooms', 1),
	('a1_rooms.bedroom', 'a1_rooms.rooms', 2),
	('a1_rooms.bathroom', 'a1_rooms.rooms', 3),
	('a1_rooms.living', 'a1_rooms.rooms', 4),
	('a1_rooms.door', 'a1_rooms.parts', 1),
	('a1_rooms.window', 'a1_rooms.parts', 2),
	('a1_rooms.floor', 'a1_rooms.parts', 3),
	('a1_rooms.wall', 'a1_rooms.parts', 4),
	('a1_rooms.bed', 'a1_rooms.things', 1),
	('a1_rooms.chair', 'a1_rooms.things', 2),
	('a1_rooms.lamp', 'a1_rooms.things', 3),
	('a1_rooms.mirror', 'a1_rooms.things', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_rooms.kitchen', 'en', 'kitchen'), ('a1_rooms.kitchen', 'pt_br', 'cozinha'), ('a1_rooms.kitchen', 'es', 'cocina'),
	('a1_rooms.bedroom', 'en', 'bedroom'), ('a1_rooms.bedroom', 'pt_br', 'quarto'), ('a1_rooms.bedroom', 'es', 'dormitorio'),
	('a1_rooms.bathroom', 'en', 'bathroom'), ('a1_rooms.bathroom', 'pt_br', 'banheiro'), ('a1_rooms.bathroom', 'es', 'baño'),
	('a1_rooms.living', 'en', 'living room'), ('a1_rooms.living', 'pt_br', 'sala'), ('a1_rooms.living', 'es', 'salón'),
	('a1_rooms.door', 'en', 'door'), ('a1_rooms.door', 'pt_br', 'porta'), ('a1_rooms.door', 'es', 'puerta'),
	('a1_rooms.window', 'en', 'window'), ('a1_rooms.window', 'pt_br', 'janela'), ('a1_rooms.window', 'es', 'ventana'),
	('a1_rooms.floor', 'en', 'floor'), ('a1_rooms.floor', 'pt_br', 'chão'), ('a1_rooms.floor', 'es', 'suelo'),
	('a1_rooms.wall', 'en', 'wall'), ('a1_rooms.wall', 'pt_br', 'parede'), ('a1_rooms.wall', 'es', 'pared'),
	('a1_rooms.bed', 'en', 'bed'), ('a1_rooms.bed', 'pt_br', 'cama'), ('a1_rooms.bed', 'es', 'cama'),
	('a1_rooms.chair', 'en', 'chair'), ('a1_rooms.chair', 'pt_br', 'cadeira'), ('a1_rooms.chair', 'es', 'silla'),
	('a1_rooms.lamp', 'en', 'lamp'), ('a1_rooms.lamp', 'pt_br', 'luminária'), ('a1_rooms.lamp', 'es', 'lámpara'),
	('a1_rooms.mirror', 'en', 'mirror'), ('a1_rooms.mirror', 'pt_br', 'espelho'), ('a1_rooms.mirror', 'es', 'espejo');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_jobs', 'A1', 40, NULL, 270);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_jobs', 'en', 'Jobs'), ('a1_jobs', 'pt_br', 'Profissões'), ('a1_jobs', 'es', 'Oficios');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_jobs.people', 'a1_jobs', 1, 'word'),
	('a1_jobs.more', 'a1_jobs', 2, 'word'),
	('a1_jobs.places', 'a1_jobs', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_jobs.people', 'en', 'Jobs', 'People and the work they do.'),
	('a1_jobs.people', 'pt_br', 'Profissões', 'Pessoas e o trabalho delas.'),
	('a1_jobs.people', 'es', 'Oficios', 'Personas y su trabajo.'),
	('a1_jobs.more', 'en', 'More jobs', 'More kinds of work.'),
	('a1_jobs.more', 'pt_br', 'Mais ofícios', 'Mais tipos de trabalho.'),
	('a1_jobs.more', 'es', 'Más oficios', 'Más tipos de trabajo.'),
	('a1_jobs.places', 'en', 'Where', 'Places where people work.'),
	('a1_jobs.places', 'pt_br', 'Onde', 'Lugares onde as pessoas trabalham.'),
	('a1_jobs.places', 'es', 'Dónde', 'Lugares donde la gente trabaja.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_jobs.teacher', 'a1_jobs.people', 1),
	('a1_jobs.doctor', 'a1_jobs.people', 2),
	('a1_jobs.cook', 'a1_jobs.people', 3),
	('a1_jobs.driver', 'a1_jobs.people', 4),
	('a1_jobs.nurse', 'a1_jobs.more', 1),
	('a1_jobs.farmer', 'a1_jobs.more', 2),
	('a1_jobs.artist', 'a1_jobs.more', 3),
	('a1_jobs.seller', 'a1_jobs.more', 4),
	('a1_jobs.work', 'a1_jobs.places', 1),
	('a1_jobs.office', 'a1_jobs.places', 2),
	('a1_jobs.shop', 'a1_jobs.places', 3),
	('a1_jobs.school', 'a1_jobs.places', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_jobs.teacher', 'en', 'teacher'), ('a1_jobs.teacher', 'pt_br', 'professor'), ('a1_jobs.teacher', 'es', 'profesor'),
	('a1_jobs.doctor', 'en', 'doctor'), ('a1_jobs.doctor', 'pt_br', 'médico'), ('a1_jobs.doctor', 'es', 'médico'),
	('a1_jobs.cook', 'en', 'cook'), ('a1_jobs.cook', 'pt_br', 'cozinheiro'), ('a1_jobs.cook', 'es', 'cocinero'),
	('a1_jobs.driver', 'en', 'driver'), ('a1_jobs.driver', 'pt_br', 'motorista'), ('a1_jobs.driver', 'es', 'conductor'),
	('a1_jobs.nurse', 'en', 'nurse'), ('a1_jobs.nurse', 'pt_br', 'enfermeiro'), ('a1_jobs.nurse', 'es', 'enfermero'),
	('a1_jobs.farmer', 'en', 'farmer'), ('a1_jobs.farmer', 'pt_br', 'fazendeiro'), ('a1_jobs.farmer', 'es', 'agricultor'),
	('a1_jobs.artist', 'en', 'artist'), ('a1_jobs.artist', 'pt_br', 'artista'), ('a1_jobs.artist', 'es', 'artista'),
	('a1_jobs.seller', 'en', 'seller'), ('a1_jobs.seller', 'pt_br', 'vendedor'), ('a1_jobs.seller', 'es', 'vendedor'),
	('a1_jobs.work', 'en', 'work'), ('a1_jobs.work', 'pt_br', 'trabalho'), ('a1_jobs.work', 'es', 'trabajo'),
	('a1_jobs.office', 'en', 'office'), ('a1_jobs.office', 'pt_br', 'escritório'), ('a1_jobs.office', 'es', 'oficina'),
	('a1_jobs.shop', 'en', 'shop'), ('a1_jobs.shop', 'pt_br', 'loja'), ('a1_jobs.shop', 'es', 'tienda'),
	('a1_jobs.school', 'en', 'school'), ('a1_jobs.school', 'pt_br', 'escola'), ('a1_jobs.school', 'es', 'escuela');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_feelings', 'A1', 40, NULL, 280);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_feelings', 'en', 'Feelings'), ('a1_feelings', 'pt_br', 'Sentimentos'), ('a1_feelings', 'es', 'Sentimientos');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_feelings.mood', 'a1_feelings', 1, 'word'),
	('a1_feelings.needs', 'a1_feelings', 2, 'word'),
	('a1_feelings.acts', 'a1_feelings', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_feelings.mood', 'en', 'Mood', 'How someone feels.'),
	('a1_feelings.mood', 'pt_br', 'Humor', 'Como alguém se sente.'),
	('a1_feelings.mood', 'es', 'Ánimo', 'Cómo se siente alguien.'),
	('a1_feelings.needs', 'en', 'Needs', 'Feelings that ask for something.'),
	('a1_feelings.needs', 'pt_br', 'Necessidades', 'Sentimentos que pedem algo.'),
	('a1_feelings.needs', 'es', 'Necesidades', 'Sentimientos que piden algo.'),
	('a1_feelings.acts', 'en', 'Showing it', 'Ways a feeling shows.'),
	('a1_feelings.acts', 'pt_br', 'Mostrar', 'Jeitos de um sentimento aparecer.'),
	('a1_feelings.acts', 'es', 'Mostrarlo', 'Maneras en que se nota un sentimiento.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_feelings.happy', 'a1_feelings.mood', 1),
	('a1_feelings.sad', 'a1_feelings.mood', 2),
	('a1_feelings.angry', 'a1_feelings.mood', 3),
	('a1_feelings.tired', 'a1_feelings.mood', 4),
	('a1_feelings.afraid', 'a1_feelings.needs', 1),
	('a1_feelings.calm', 'a1_feelings.needs', 2),
	('a1_feelings.hungry', 'a1_feelings.needs', 3),
	('a1_feelings.thirsty', 'a1_feelings.needs', 4),
	('a1_feelings.smile', 'a1_feelings.acts', 1),
	('a1_feelings.cry', 'a1_feelings.acts', 2),
	('a1_feelings.laugh', 'a1_feelings.acts', 3),
	('a1_feelings.sleep', 'a1_feelings.acts', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_feelings.happy', 'en', 'happy'), ('a1_feelings.happy', 'pt_br', 'feliz'), ('a1_feelings.happy', 'es', 'feliz'),
	('a1_feelings.sad', 'en', 'sad'), ('a1_feelings.sad', 'pt_br', 'triste'), ('a1_feelings.sad', 'es', 'triste'),
	('a1_feelings.angry', 'en', 'angry'), ('a1_feelings.angry', 'pt_br', 'bravo'), ('a1_feelings.angry', 'es', 'enojado'),
	('a1_feelings.tired', 'en', 'tired'), ('a1_feelings.tired', 'pt_br', 'cansado'), ('a1_feelings.tired', 'es', 'cansado'),
	('a1_feelings.afraid', 'en', 'afraid'), ('a1_feelings.afraid', 'pt_br', 'assustado'), ('a1_feelings.afraid', 'es', 'asustado'),
	('a1_feelings.calm', 'en', 'calm'), ('a1_feelings.calm', 'pt_br', 'calmo'), ('a1_feelings.calm', 'es', 'tranquilo'),
	('a1_feelings.hungry', 'en', 'hungry'), ('a1_feelings.hungry', 'pt_br', 'faminto'), ('a1_feelings.hungry', 'es', 'hambriento'),
	('a1_feelings.thirsty', 'en', 'thirsty'), ('a1_feelings.thirsty', 'pt_br', 'sedento'), ('a1_feelings.thirsty', 'es', 'sediento'),
	('a1_feelings.smile', 'en', 'smile'), ('a1_feelings.smile', 'pt_br', 'sorriso'), ('a1_feelings.smile', 'es', 'sonrisa'),
	('a1_feelings.cry', 'en', 'cry'), ('a1_feelings.cry', 'pt_br', 'choro'), ('a1_feelings.cry', 'es', 'llanto'),
	('a1_feelings.laugh', 'en', 'laugh'), ('a1_feelings.laugh', 'pt_br', 'risada'), ('a1_feelings.laugh', 'es', 'risa'),
	('a1_feelings.sleep', 'en', 'sleep'), ('a1_feelings.sleep', 'pt_br', 'sono'), ('a1_feelings.sleep', 'es', 'sueño');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_actions', 'A1', 40, NULL, 290);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_actions', 'en', 'Actions'), ('a1_actions', 'pt_br', 'Ações'), ('a1_actions', 'es', 'Acciones');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_actions.move', 'a1_actions', 1, 'word'),
	('a1_actions.daily', 'a1_actions', 2, 'word'),
	('a1_actions.give', 'a1_actions', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_actions.move', 'en', 'Moving', 'Ways to move.'),
	('a1_actions.move', 'pt_br', 'Mover', 'Jeitos de se mover.'),
	('a1_actions.move', 'es', 'Moverse', 'Maneras de moverse.'),
	('a1_actions.daily', 'en', 'Daily', 'Actions from a normal day.'),
	('a1_actions.daily', 'pt_br', 'Todo dia', 'Ações de um dia comum.'),
	('a1_actions.daily', 'es', 'Cada día', 'Acciones de un día normal.'),
	('a1_actions.give', 'en', 'Giving', 'Giving, taking, coming and going.'),
	('a1_actions.give', 'pt_br', 'Dar', 'Dar, pegar, vir e ir.'),
	('a1_actions.give', 'es', 'Dar', 'Dar, tomar, venir e ir.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_actions.walk', 'a1_actions.move', 1),
	('a1_actions.run', 'a1_actions.move', 2),
	('a1_actions.jump', 'a1_actions.move', 3),
	('a1_actions.sit', 'a1_actions.move', 4),
	('a1_actions.eat', 'a1_actions.daily', 1),
	('a1_actions.drink', 'a1_actions.daily', 2),
	('a1_actions.open', 'a1_actions.daily', 3),
	('a1_actions.close', 'a1_actions.daily', 4),
	('a1_actions.give', 'a1_actions.give', 1),
	('a1_actions.take', 'a1_actions.give', 2),
	('a1_actions.come', 'a1_actions.give', 3),
	('a1_actions.go', 'a1_actions.give', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_actions.walk', 'en', 'walk'), ('a1_actions.walk', 'pt_br', 'andar'), ('a1_actions.walk', 'es', 'caminar'),
	('a1_actions.run', 'en', 'run'), ('a1_actions.run', 'pt_br', 'correr'), ('a1_actions.run', 'es', 'correr'),
	('a1_actions.jump', 'en', 'jump'), ('a1_actions.jump', 'pt_br', 'pular'), ('a1_actions.jump', 'es', 'saltar'),
	('a1_actions.sit', 'en', 'sit'), ('a1_actions.sit', 'pt_br', 'sentar'), ('a1_actions.sit', 'es', 'sentar'),
	('a1_actions.eat', 'en', 'eat'), ('a1_actions.eat', 'pt_br', 'comer'), ('a1_actions.eat', 'es', 'comer'),
	('a1_actions.drink', 'en', 'drink'), ('a1_actions.drink', 'pt_br', 'beber'), ('a1_actions.drink', 'es', 'beber'),
	('a1_actions.open', 'en', 'open'), ('a1_actions.open', 'pt_br', 'abrir'), ('a1_actions.open', 'es', 'abrir'),
	('a1_actions.close', 'en', 'close'), ('a1_actions.close', 'pt_br', 'fechar'), ('a1_actions.close', 'es', 'cerrar'),
	('a1_actions.give', 'en', 'give'), ('a1_actions.give', 'pt_br', 'dar'), ('a1_actions.give', 'es', 'dar'),
	('a1_actions.take', 'en', 'take'), ('a1_actions.take', 'pt_br', 'pegar'), ('a1_actions.take', 'es', 'tomar'),
	('a1_actions.come', 'en', 'come'), ('a1_actions.come', 'pt_br', 'vir'), ('a1_actions.come', 'es', 'venir'),
	('a1_actions.go', 'en', 'go'), ('a1_actions.go', 'pt_br', 'ir'), ('a1_actions.go', 'es', 'ir');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_greetings', 'A1', 40, NULL, 300);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_greetings', 'en', 'Greetings'), ('a1_greetings', 'pt_br', 'Cumprimentos'), ('a1_greetings', 'es', 'Saludos');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_greetings.hello', 'a1_greetings', 1, 'word'),
	('a1_greetings.polite', 'a1_greetings', 2, 'word'),
	('a1_greetings.times', 'a1_greetings', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_greetings.hello', 'en', 'Hello', 'The first polite words.'),
	('a1_greetings.hello', 'pt_br', 'Olá', 'As primeiras palavras educadas.'),
	('a1_greetings.hello', 'es', 'Hola', 'Las primeras palabras amables.'),
	('a1_greetings.polite', 'en', 'Polite', 'More polite words.'),
	('a1_greetings.polite', 'pt_br', 'Educado', 'Mais palavras educadas.'),
	('a1_greetings.polite', 'es', 'Cortés', 'Más palabras corteses.'),
	('a1_greetings.times', 'en', 'Moments', 'Greetings for parts of the day.'),
	('a1_greetings.times', 'pt_br', 'Momentos', 'Cumprimentos de cada momento.'),
	('a1_greetings.times', 'es', 'Momentos', 'Saludos de cada momento.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_greetings.hello', 'a1_greetings.hello', 1),
	('a1_greetings.goodbye', 'a1_greetings.hello', 2),
	('a1_greetings.please', 'a1_greetings.hello', 3),
	('a1_greetings.thanks', 'a1_greetings.hello', 4),
	('a1_greetings.sorry', 'a1_greetings.polite', 1),
	('a1_greetings.excuse', 'a1_greetings.polite', 2),
	('a1_greetings.welcome', 'a1_greetings.polite', 3),
	('a1_greetings.name', 'a1_greetings.polite', 4),
	('a1_greetings.morning', 'a1_greetings.times', 1),
	('a1_greetings.night', 'a1_greetings.times', 2),
	('a1_greetings.friend', 'a1_greetings.times', 3),
	('a1_greetings.wave', 'a1_greetings.times', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_greetings.hello', 'en', 'hello'), ('a1_greetings.hello', 'pt_br', 'olá'), ('a1_greetings.hello', 'es', 'hola'),
	('a1_greetings.goodbye', 'en', 'goodbye'), ('a1_greetings.goodbye', 'pt_br', 'tchau'), ('a1_greetings.goodbye', 'es', 'adiós'),
	('a1_greetings.please', 'en', 'please'), ('a1_greetings.please', 'pt_br', 'por favor'), ('a1_greetings.please', 'es', 'por favor'),
	('a1_greetings.thanks', 'en', 'thanks'), ('a1_greetings.thanks', 'pt_br', 'obrigado'), ('a1_greetings.thanks', 'es', 'gracias'),
	('a1_greetings.sorry', 'en', 'sorry'), ('a1_greetings.sorry', 'pt_br', 'desculpe'), ('a1_greetings.sorry', 'es', 'perdón'),
	('a1_greetings.excuse', 'en', 'excuse'), ('a1_greetings.excuse', 'pt_br', 'licença'), ('a1_greetings.excuse', 'es', 'permiso'),
	('a1_greetings.welcome', 'en', 'welcome'), ('a1_greetings.welcome', 'pt_br', 'bem-vindo'), ('a1_greetings.welcome', 'es', 'bienvenido'),
	('a1_greetings.name', 'en', 'name'), ('a1_greetings.name', 'pt_br', 'nome'), ('a1_greetings.name', 'es', 'nombre'),
	('a1_greetings.morning', 'en', 'good morning'), ('a1_greetings.morning', 'pt_br', 'bom dia'), ('a1_greetings.morning', 'es', 'buenos días'),
	('a1_greetings.night', 'en', 'good night'), ('a1_greetings.night', 'pt_br', 'boa noite'), ('a1_greetings.night', 'es', 'buenas noches'),
	('a1_greetings.friend', 'en', 'friend'), ('a1_greetings.friend', 'pt_br', 'amigo'), ('a1_greetings.friend', 'es', 'amigo'),
	('a1_greetings.wave', 'en', 'wave'), ('a1_greetings.wave', 'pt_br', 'aceno'), ('a1_greetings.wave', 'es', 'saludo');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_time', 'A1', 40, NULL, 310);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_time', 'en', 'Time'), ('a1_time', 'pt_br', 'Tempo'), ('a1_time', 'es', 'Tiempo');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_time.units', 'a1_time', 1, 'word'),
	('a1_time.when', 'a1_time', 2, 'word'),
	('a1_time.words', 'a1_time', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_time.units', 'en', 'Units', 'Pieces of time.'),
	('a1_time.units', 'pt_br', 'Unidades', 'Pedaços de tempo.'),
	('a1_time.units', 'es', 'Unidades', 'Trozos de tiempo.'),
	('a1_time.when', 'en', 'When', 'Words for timing.'),
	('a1_time.when', 'pt_br', 'Quando', 'Palavras de horário.'),
	('a1_time.when', 'es', 'Cuándo', 'Palabras de horario.'),
	('a1_time.words', 'en', 'Clocks', 'Things that tell the time.'),
	('a1_time.words', 'pt_br', 'Relógios', 'Coisas que marcam a hora.'),
	('a1_time.words', 'es', 'Relojes', 'Cosas que marcan la hora.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_time.hour', 'a1_time.units', 1),
	('a1_time.minute', 'a1_time.units', 2),
	('a1_time.day', 'a1_time.units', 3),
	('a1_time.week', 'a1_time.units', 4),
	('a1_time.early', 'a1_time.when', 1),
	('a1_time.late', 'a1_time.when', 2),
	('a1_time.now', 'a1_time.when', 3),
	('a1_time.soon', 'a1_time.when', 4),
	('a1_time.clock', 'a1_time.words', 1),
	('a1_time.alarm', 'a1_time.words', 2),
	('a1_time.calendar', 'a1_time.words', 3),
	('a1_time.today', 'a1_time.words', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_time.hour', 'en', 'hour'), ('a1_time.hour', 'pt_br', 'hora'), ('a1_time.hour', 'es', 'hora'),
	('a1_time.minute', 'en', 'minute'), ('a1_time.minute', 'pt_br', 'minuto'), ('a1_time.minute', 'es', 'minuto'),
	('a1_time.day', 'en', 'day'), ('a1_time.day', 'pt_br', 'dia'), ('a1_time.day', 'es', 'día'),
	('a1_time.week', 'en', 'week'), ('a1_time.week', 'pt_br', 'semana'), ('a1_time.week', 'es', 'semana'),
	('a1_time.early', 'en', 'early'), ('a1_time.early', 'pt_br', 'cedo'), ('a1_time.early', 'es', 'temprano'),
	('a1_time.late', 'en', 'late'), ('a1_time.late', 'pt_br', 'tarde'), ('a1_time.late', 'es', 'tarde'),
	('a1_time.now', 'en', 'now'), ('a1_time.now', 'pt_br', 'agora'), ('a1_time.now', 'es', 'ahora'),
	('a1_time.soon', 'en', 'soon'), ('a1_time.soon', 'pt_br', 'logo'), ('a1_time.soon', 'es', 'pronto'),
	('a1_time.clock', 'en', 'clock'), ('a1_time.clock', 'pt_br', 'relógio'), ('a1_time.clock', 'es', 'reloj'),
	('a1_time.alarm', 'en', 'alarm'), ('a1_time.alarm', 'pt_br', 'despertador'), ('a1_time.alarm', 'es', 'despertador'),
	('a1_time.calendar', 'en', 'calendar'), ('a1_time.calendar', 'pt_br', 'calendário'), ('a1_time.calendar', 'es', 'calendario'),
	('a1_time.today', 'en', 'today'), ('a1_time.today', 'pt_br', 'hoje'), ('a1_time.today', 'es', 'hoy');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_places', 'A1', 40, NULL, 320);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_places', 'en', 'Places'), ('a1_places', 'pt_br', 'Lugares'), ('a1_places', 'es', 'Lugares');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_places.near', 'a1_places', 1, 'word'),
	('a1_places.far', 'a1_places', 2, 'word'),
	('a1_places.where', 'a1_places', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_places.near', 'en', 'Nearby', 'Places close to home.'),
	('a1_places.near', 'pt_br', 'Perto', 'Lugares perto de casa.'),
	('a1_places.near', 'es', 'Cerca', 'Lugares cerca de casa.'),
	('a1_places.far', 'en', 'Farther', 'Places a bit farther away.'),
	('a1_places.far', 'pt_br', 'Mais longe', 'Lugares um pouco mais longe.'),
	('a1_places.far', 'es', 'Más lejos', 'Lugares un poco más lejos.'),
	('a1_places.where', 'en', 'Where', 'Words for position.'),
	('a1_places.where', 'pt_br', 'Onde', 'Palavras de posição.'),
	('a1_places.where', 'es', 'Dónde', 'Palabras de posición.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_places.house', 'a1_places.near', 1),
	('a1_places.school', 'a1_places.near', 2),
	('a1_places.park', 'a1_places.near', 3),
	('a1_places.store', 'a1_places.near', 4),
	('a1_places.street', 'a1_places.far', 1),
	('a1_places.city', 'a1_places.far', 2),
	('a1_places.beach', 'a1_places.far', 3),
	('a1_places.farm', 'a1_places.far', 4),
	('a1_places.here', 'a1_places.where', 1),
	('a1_places.there', 'a1_places.where', 2),
	('a1_places.near', 'a1_places.where', 3),
	('a1_places.far', 'a1_places.where', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_places.house', 'en', 'house'), ('a1_places.house', 'pt_br', 'casa'), ('a1_places.house', 'es', 'casa'),
	('a1_places.school', 'en', 'school'), ('a1_places.school', 'pt_br', 'escola'), ('a1_places.school', 'es', 'escuela'),
	('a1_places.park', 'en', 'park'), ('a1_places.park', 'pt_br', 'parque'), ('a1_places.park', 'es', 'parque'),
	('a1_places.store', 'en', 'store'), ('a1_places.store', 'pt_br', 'loja'), ('a1_places.store', 'es', 'tienda'),
	('a1_places.street', 'en', 'street'), ('a1_places.street', 'pt_br', 'rua'), ('a1_places.street', 'es', 'calle'),
	('a1_places.city', 'en', 'city'), ('a1_places.city', 'pt_br', 'cidade'), ('a1_places.city', 'es', 'ciudad'),
	('a1_places.beach', 'en', 'beach'), ('a1_places.beach', 'pt_br', 'praia'), ('a1_places.beach', 'es', 'playa'),
	('a1_places.farm', 'en', 'farm'), ('a1_places.farm', 'pt_br', 'fazenda'), ('a1_places.farm', 'es', 'granja'),
	('a1_places.here', 'en', 'here'), ('a1_places.here', 'pt_br', 'aqui'), ('a1_places.here', 'es', 'aquí'),
	('a1_places.there', 'en', 'there'), ('a1_places.there', 'pt_br', 'ali'), ('a1_places.there', 'es', 'allí'),
	('a1_places.near', 'en', 'near'), ('a1_places.near', 'pt_br', 'perto'), ('a1_places.near', 'es', 'cerca'),
	('a1_places.far', 'en', 'far'), ('a1_places.far', 'pt_br', 'longe'), ('a1_places.far', 'es', 'lejos');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_animals', 'A1', 40, NULL, 330);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_animals', 'en', 'Animals'), ('a1_animals', 'pt_br', 'Animais'), ('a1_animals', 'es', 'Animales');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_animals.farm', 'a1_animals', 1, 'word'),
	('a1_animals.wild', 'a1_animals', 2, 'word'),
	('a1_animals.care', 'a1_animals', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_animals.farm', 'en', 'On the farm', 'Farm animals.'),
	('a1_animals.farm', 'pt_br', 'Na fazenda', 'Animais de fazenda.'),
	('a1_animals.farm', 'es', 'En la granja', 'Animales de granja.'),
	('a1_animals.wild', 'en', 'Wild', 'Wild animals.'),
	('a1_animals.wild', 'pt_br', 'Selvagens', 'Animais selvagens.'),
	('a1_animals.wild', 'es', 'Salvajes', 'Animales salvajes.'),
	('a1_animals.care', 'en', 'Around them', 'Words that go with animals.'),
	('a1_animals.care', 'pt_br', 'Em volta', 'Palavras que andam com os animais.'),
	('a1_animals.care', 'es', 'Alrededor', 'Palabras que van con los animales.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_animals.horse', 'a1_animals.farm', 1),
	('a1_animals.cow', 'a1_animals.farm', 2),
	('a1_animals.sheep', 'a1_animals.farm', 3),
	('a1_animals.pig', 'a1_animals.farm', 4),
	('a1_animals.lion', 'a1_animals.wild', 1),
	('a1_animals.tiger', 'a1_animals.wild', 2),
	('a1_animals.bear', 'a1_animals.wild', 3),
	('a1_animals.wolf', 'a1_animals.wild', 4),
	('a1_animals.feed', 'a1_animals.care', 1),
	('a1_animals.zoo', 'a1_animals.care', 2),
	('a1_animals.wild', 'a1_animals.care', 3),
	('a1_animals.paw', 'a1_animals.care', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_animals.horse', 'en', 'horse'), ('a1_animals.horse', 'pt_br', 'cavalo'), ('a1_animals.horse', 'es', 'caballo'),
	('a1_animals.cow', 'en', 'cow'), ('a1_animals.cow', 'pt_br', 'vaca'), ('a1_animals.cow', 'es', 'vaca'),
	('a1_animals.sheep', 'en', 'sheep'), ('a1_animals.sheep', 'pt_br', 'ovelha'), ('a1_animals.sheep', 'es', 'oveja'),
	('a1_animals.pig', 'en', 'pig'), ('a1_animals.pig', 'pt_br', 'porco'), ('a1_animals.pig', 'es', 'cerdo'),
	('a1_animals.lion', 'en', 'lion'), ('a1_animals.lion', 'pt_br', 'leão'), ('a1_animals.lion', 'es', 'león'),
	('a1_animals.tiger', 'en', 'tiger'), ('a1_animals.tiger', 'pt_br', 'tigre'), ('a1_animals.tiger', 'es', 'tigre'),
	('a1_animals.bear', 'en', 'bear'), ('a1_animals.bear', 'pt_br', 'urso'), ('a1_animals.bear', 'es', 'oso'),
	('a1_animals.wolf', 'en', 'wolf'), ('a1_animals.wolf', 'pt_br', 'lobo'), ('a1_animals.wolf', 'es', 'lobo'),
	('a1_animals.feed', 'en', 'feed'), ('a1_animals.feed', 'pt_br', 'alimentar'), ('a1_animals.feed', 'es', 'alimentar'),
	('a1_animals.zoo', 'en', 'zoo'), ('a1_animals.zoo', 'pt_br', 'zoológico'), ('a1_animals.zoo', 'es', 'zoológico'),
	('a1_animals.wild', 'en', 'wild'), ('a1_animals.wild', 'pt_br', 'selvagem'), ('a1_animals.wild', 'es', 'salvaje'),
	('a1_animals.paw', 'en', 'paw'), ('a1_animals.paw', 'pt_br', 'pata'), ('a1_animals.paw', 'es', 'pata');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_opposites', 'A1', 40, NULL, 340);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_opposites', 'en', 'Opposites'), ('a1_opposites', 'pt_br', 'Opostos'), ('a1_opposites', 'es', 'Opuestos');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_opposites.size', 'a1_opposites', 1, 'word'),
	('a1_opposites.feel', 'a1_opposites', 2, 'word'),
	('a1_opposites.state', 'a1_opposites', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_opposites.size', 'en', 'Size', 'Opposites of size.'),
	('a1_opposites.size', 'pt_br', 'Tamanho', 'Opostos de tamanho.'),
	('a1_opposites.size', 'es', 'Tamaño', 'Opuestos de tamaño.'),
	('a1_opposites.feel', 'en', 'Feel', 'Opposites of feeling and difficulty.'),
	('a1_opposites.feel', 'pt_br', 'Sensação', 'Opostos de sensação e dificuldade.'),
	('a1_opposites.feel', 'es', 'Sensación', 'Opuestos de sensación y dificultad.'),
	('a1_opposites.state', 'en', 'State', 'Opposites of state.'),
	('a1_opposites.state', 'pt_br', 'Estado', 'Opostos de estado.'),
	('a1_opposites.state', 'es', 'Estado', 'Opuestos de estado.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_opposites.big', 'a1_opposites.size', 1),
	('a1_opposites.small', 'a1_opposites.size', 2),
	('a1_opposites.long', 'a1_opposites.size', 3),
	('a1_opposites.short', 'a1_opposites.size', 4),
	('a1_opposites.hot', 'a1_opposites.feel', 1),
	('a1_opposites.cold', 'a1_opposites.feel', 2),
	('a1_opposites.easy', 'a1_opposites.feel', 3),
	('a1_opposites.hard', 'a1_opposites.feel', 4),
	('a1_opposites.new', 'a1_opposites.state', 1),
	('a1_opposites.old', 'a1_opposites.state', 2),
	('a1_opposites.open', 'a1_opposites.state', 3),
	('a1_opposites.closed', 'a1_opposites.state', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_opposites.big', 'en', 'big'), ('a1_opposites.big', 'pt_br', 'grande'), ('a1_opposites.big', 'es', 'grande'),
	('a1_opposites.small', 'en', 'small'), ('a1_opposites.small', 'pt_br', 'pequeno'), ('a1_opposites.small', 'es', 'pequeño'),
	('a1_opposites.long', 'en', 'long'), ('a1_opposites.long', 'pt_br', 'longo'), ('a1_opposites.long', 'es', 'largo'),
	('a1_opposites.short', 'en', 'short'), ('a1_opposites.short', 'pt_br', 'curto'), ('a1_opposites.short', 'es', 'corto'),
	('a1_opposites.hot', 'en', 'hot'), ('a1_opposites.hot', 'pt_br', 'quente'), ('a1_opposites.hot', 'es', 'caliente'),
	('a1_opposites.cold', 'en', 'cold'), ('a1_opposites.cold', 'pt_br', 'frio'), ('a1_opposites.cold', 'es', 'frío'),
	('a1_opposites.easy', 'en', 'easy'), ('a1_opposites.easy', 'pt_br', 'fácil'), ('a1_opposites.easy', 'es', 'fácil'),
	('a1_opposites.hard', 'en', 'hard'), ('a1_opposites.hard', 'pt_br', 'difícil'), ('a1_opposites.hard', 'es', 'difícil'),
	('a1_opposites.new', 'en', 'new'), ('a1_opposites.new', 'pt_br', 'novo'), ('a1_opposites.new', 'es', 'nuevo'),
	('a1_opposites.old', 'en', 'old'), ('a1_opposites.old', 'pt_br', 'velho'), ('a1_opposites.old', 'es', 'viejo'),
	('a1_opposites.open', 'en', 'open'), ('a1_opposites.open', 'pt_br', 'aberto'), ('a1_opposites.open', 'es', 'abierto'),
	('a1_opposites.closed', 'en', 'closed'), ('a1_opposites.closed', 'pt_br', 'fechado'), ('a1_opposites.closed', 'es', 'cerrado');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_questions', 'A1', 40, NULL, 350);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_questions', 'en', 'Questions'), ('a1_questions', 'pt_br', 'Perguntas'), ('a1_questions', 'es', 'Preguntas');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_questions.words', 'a1_questions', 1, 'word'),
	('a1_questions.more', 'a1_questions', 2, 'word'),
	('a1_questions.answers', 'a1_questions', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_questions.words', 'en', 'Question words', 'The main question words.'),
	('a1_questions.words', 'pt_br', 'Palavras', 'As principais palavras de pergunta.'),
	('a1_questions.words', 'es', 'Palabras', 'Las principales palabras de pregunta.'),
	('a1_questions.more', 'en', 'More questions', 'More question words.'),
	('a1_questions.more', 'pt_br', 'Mais perguntas', 'Mais palavras de pergunta.'),
	('a1_questions.more', 'es', 'Más preguntas', 'Más palabras de pregunta.'),
	('a1_questions.answers', 'en', 'Answers', 'Short answers.'),
	('a1_questions.answers', 'pt_br', 'Respostas', 'Respostas curtas.'),
	('a1_questions.answers', 'es', 'Respuestas', 'Respuestas cortas.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_questions.who', 'a1_questions.words', 1),
	('a1_questions.what', 'a1_questions.words', 2),
	('a1_questions.where', 'a1_questions.words', 3),
	('a1_questions.when', 'a1_questions.words', 4),
	('a1_questions.why', 'a1_questions.more', 1),
	('a1_questions.how', 'a1_questions.more', 2),
	('a1_questions.which', 'a1_questions.more', 3),
	('a1_questions.whose', 'a1_questions.more', 4),
	('a1_questions.yes', 'a1_questions.answers', 1),
	('a1_questions.no', 'a1_questions.answers', 2),
	('a1_questions.maybe', 'a1_questions.answers', 3),
	('a1_questions.please', 'a1_questions.answers', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_questions.who', 'en', 'who'), ('a1_questions.who', 'pt_br', 'quem'), ('a1_questions.who', 'es', 'quién'),
	('a1_questions.what', 'en', 'what'), ('a1_questions.what', 'pt_br', 'o que'), ('a1_questions.what', 'es', 'qué'),
	('a1_questions.where', 'en', 'where'), ('a1_questions.where', 'pt_br', 'onde'), ('a1_questions.where', 'es', 'dónde'),
	('a1_questions.when', 'en', 'when'), ('a1_questions.when', 'pt_br', 'quando'), ('a1_questions.when', 'es', 'cuándo'),
	('a1_questions.why', 'en', 'why'), ('a1_questions.why', 'pt_br', 'por que'), ('a1_questions.why', 'es', 'por qué'),
	('a1_questions.how', 'en', 'how'), ('a1_questions.how', 'pt_br', 'como'), ('a1_questions.how', 'es', 'cómo'),
	('a1_questions.which', 'en', 'which'), ('a1_questions.which', 'pt_br', 'qual'), ('a1_questions.which', 'es', 'cuál'),
	('a1_questions.whose', 'en', 'whose'), ('a1_questions.whose', 'pt_br', 'de quem'), ('a1_questions.whose', 'es', 'de quién'),
	('a1_questions.yes', 'en', 'yes'), ('a1_questions.yes', 'pt_br', 'sim'), ('a1_questions.yes', 'es', 'sí'),
	('a1_questions.no', 'en', 'no'), ('a1_questions.no', 'pt_br', 'não'), ('a1_questions.no', 'es', 'no'),
	('a1_questions.maybe', 'en', 'maybe'), ('a1_questions.maybe', 'pt_br', 'talvez'), ('a1_questions.maybe', 'es', 'tal vez'),
	('a1_questions.please', 'en', 'please'), ('a1_questions.please', 'pt_br', 'por favor'), ('a1_questions.please', 'es', 'por favor');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a1_meals', 'A1', 40, NULL, 360);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a1_meals', 'en', 'Meals'), ('a1_meals', 'pt_br', 'Refeições'), ('a1_meals', 'es', 'Comidas');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a1_meals.meals', 'a1_meals', 1, 'word'),
	('a1_meals.food', 'a1_meals', 2, 'word'),
	('a1_meals.table', 'a1_meals', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a1_meals.meals', 'en', 'Meals', 'The meals of the day.'),
	('a1_meals.meals', 'pt_br', 'Refeições', 'As refeições do dia.'),
	('a1_meals.meals', 'es', 'Comidas', 'Las comidas del día.'),
	('a1_meals.food', 'en', 'Food', 'Food on the table.'),
	('a1_meals.food', 'pt_br', 'Comida', 'Comida na mesa.'),
	('a1_meals.food', 'es', 'Comida', 'Comida en la mesa.'),
	('a1_meals.table', 'en', 'The table', 'Things used for eating.'),
	('a1_meals.table', 'pt_br', 'A mesa', 'Coisas usadas para comer.'),
	('a1_meals.table', 'es', 'La mesa', 'Cosas usadas para comer.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a1_meals.breakfast', 'a1_meals.meals', 1),
	('a1_meals.lunch', 'a1_meals.meals', 2),
	('a1_meals.dinner', 'a1_meals.meals', 3),
	('a1_meals.snack', 'a1_meals.meals', 4),
	('a1_meals.soup', 'a1_meals.food', 1),
	('a1_meals.salad', 'a1_meals.food', 2),
	('a1_meals.meat', 'a1_meals.food', 3),
	('a1_meals.fruit', 'a1_meals.food', 4),
	('a1_meals.plate', 'a1_meals.table', 1),
	('a1_meals.fork', 'a1_meals.table', 2),
	('a1_meals.spoon', 'a1_meals.table', 3),
	('a1_meals.glass', 'a1_meals.table', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a1_meals.breakfast', 'en', 'breakfast'), ('a1_meals.breakfast', 'pt_br', 'desjejum'), ('a1_meals.breakfast', 'es', 'desayuno'),
	('a1_meals.lunch', 'en', 'lunch'), ('a1_meals.lunch', 'pt_br', 'almoço'), ('a1_meals.lunch', 'es', 'almuerzo'),
	('a1_meals.dinner', 'en', 'dinner'), ('a1_meals.dinner', 'pt_br', 'jantar'), ('a1_meals.dinner', 'es', 'cena'),
	('a1_meals.snack', 'en', 'snack'), ('a1_meals.snack', 'pt_br', 'lanche'), ('a1_meals.snack', 'es', 'merienda'),
	('a1_meals.soup', 'en', 'soup'), ('a1_meals.soup', 'pt_br', 'sopa'), ('a1_meals.soup', 'es', 'sopa'),
	('a1_meals.salad', 'en', 'salad'), ('a1_meals.salad', 'pt_br', 'salada'), ('a1_meals.salad', 'es', 'ensalada'),
	('a1_meals.meat', 'en', 'meat'), ('a1_meals.meat', 'pt_br', 'carne'), ('a1_meals.meat', 'es', 'carne'),
	('a1_meals.fruit', 'en', 'fruit'), ('a1_meals.fruit', 'pt_br', 'fruta'), ('a1_meals.fruit', 'es', 'fruta'),
	('a1_meals.plate', 'en', 'plate'), ('a1_meals.plate', 'pt_br', 'prato'), ('a1_meals.plate', 'es', 'plato'),
	('a1_meals.fork', 'en', 'fork'), ('a1_meals.fork', 'pt_br', 'garfo'), ('a1_meals.fork', 'es', 'tenedor'),
	('a1_meals.spoon', 'en', 'spoon'), ('a1_meals.spoon', 'pt_br', 'colher'), ('a1_meals.spoon', 'es', 'cuchara'),
	('a1_meals.glass', 'en', 'glass'), ('a1_meals.glass', 'pt_br', 'copo'), ('a1_meals.glass', 'es', 'vaso');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_travel', 'A2', 40, NULL, 370);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_travel', 'en', 'Travel'), ('a2_travel', 'pt_br', 'Viagem'), ('a2_travel', 'es', 'Viaje');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_travel.papers', 'a2_travel', 1, 'word'),
	('a2_travel.places', 'a2_travel', 2, 'word'),
	('a2_travel.verbs', 'a2_travel', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_travel.papers', 'en', 'Papers', 'Papers for a trip.'),
	('a2_travel.papers', 'pt_br', 'Documentos', 'Documentos de uma viagem.'),
	('a2_travel.papers', 'es', 'Documentos', 'Documentos de un viaje.'),
	('a2_travel.places', 'en', 'Places', 'Places on a trip.'),
	('a2_travel.places', 'pt_br', 'Lugares', 'Lugares de uma viagem.'),
	('a2_travel.places', 'es', 'Lugares', 'Lugares de un viaje.'),
	('a2_travel.verbs', 'en', 'The trip', 'What happens on the way.'),
	('a2_travel.verbs', 'pt_br', 'A viagem', 'O que acontece no caminho.'),
	('a2_travel.verbs', 'es', 'El viaje', 'Lo que pasa en el camino.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_travel.passport', 'a2_travel.papers', 1),
	('a2_travel.ticket', 'a2_travel.papers', 2),
	('a2_travel.visa', 'a2_travel.papers', 3),
	('a2_travel.booking', 'a2_travel.papers', 4),
	('a2_travel.airport', 'a2_travel.places', 1),
	('a2_travel.hotel', 'a2_travel.places', 2),
	('a2_travel.suitcase', 'a2_travel.places', 3),
	('a2_travel.map', 'a2_travel.places', 4),
	('a2_travel.arrive', 'a2_travel.verbs', 1),
	('a2_travel.leave', 'a2_travel.verbs', 2),
	('a2_travel.miss', 'a2_travel.verbs', 3),
	('a2_travel.delay', 'a2_travel.verbs', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_travel.passport', 'en', 'passport'), ('a2_travel.passport', 'pt_br', 'passaporte'), ('a2_travel.passport', 'es', 'pasaporte'),
	('a2_travel.ticket', 'en', 'ticket'), ('a2_travel.ticket', 'pt_br', 'passagem'), ('a2_travel.ticket', 'es', 'billete'),
	('a2_travel.visa', 'en', 'visa'), ('a2_travel.visa', 'pt_br', 'visto'), ('a2_travel.visa', 'es', 'visado'),
	('a2_travel.booking', 'en', 'booking'), ('a2_travel.booking', 'pt_br', 'reserva'), ('a2_travel.booking', 'es', 'reserva'),
	('a2_travel.airport', 'en', 'airport'), ('a2_travel.airport', 'pt_br', 'aeroporto'), ('a2_travel.airport', 'es', 'aeropuerto'),
	('a2_travel.hotel', 'en', 'hotel'), ('a2_travel.hotel', 'pt_br', 'hotel'), ('a2_travel.hotel', 'es', 'hotel'),
	('a2_travel.suitcase', 'en', 'suitcase'), ('a2_travel.suitcase', 'pt_br', 'mala'), ('a2_travel.suitcase', 'es', 'maleta'),
	('a2_travel.map', 'en', 'map'), ('a2_travel.map', 'pt_br', 'mapa'), ('a2_travel.map', 'es', 'mapa'),
	('a2_travel.arrive', 'en', 'arrive'), ('a2_travel.arrive', 'pt_br', 'chegar'), ('a2_travel.arrive', 'es', 'llegar'),
	('a2_travel.leave', 'en', 'leave'), ('a2_travel.leave', 'pt_br', 'partir'), ('a2_travel.leave', 'es', 'salir'),
	('a2_travel.miss', 'en', 'miss'), ('a2_travel.miss', 'pt_br', 'perder'), ('a2_travel.miss', 'es', 'perder'),
	('a2_travel.delay', 'en', 'delay'), ('a2_travel.delay', 'pt_br', 'atraso'), ('a2_travel.delay', 'es', 'retraso');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_health', 'A2', 40, NULL, 380);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_health', 'en', 'Health'), ('a2_health', 'pt_br', 'Saúde'), ('a2_health', 'es', 'Salud');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_health.symptoms', 'a2_health', 1, 'word'),
	('a2_health.help', 'a2_health', 2, 'word'),
	('a2_health.state', 'a2_health', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_health.symptoms', 'en', 'Symptoms', 'What feels wrong.'),
	('a2_health.symptoms', 'pt_br', 'Sintomas', 'O que não vai bem.'),
	('a2_health.symptoms', 'es', 'Síntomas', 'Lo que no va bien.'),
	('a2_health.help', 'en', 'Help', 'Where you get help.'),
	('a2_health.help', 'pt_br', 'Ajuda', 'Onde se busca ajuda.'),
	('a2_health.help', 'es', 'Ayuda', 'Dónde se busca ayuda.'),
	('a2_health.state', 'en', 'Getting better', 'How health changes.'),
	('a2_health.state', 'pt_br', 'Melhorar', 'Como a saúde muda.'),
	('a2_health.state', 'es', 'Mejorar', 'Cómo cambia la salud.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_health.headache', 'a2_health.symptoms', 1),
	('a2_health.fever', 'a2_health.symptoms', 2),
	('a2_health.cough', 'a2_health.symptoms', 3),
	('a2_health.pain', 'a2_health.symptoms', 4),
	('a2_health.doctor', 'a2_health.help', 1),
	('a2_health.medicine', 'a2_health.help', 2),
	('a2_health.pharmacy', 'a2_health.help', 3),
	('a2_health.rest', 'a2_health.help', 4),
	('a2_health.sick', 'a2_health.state', 1),
	('a2_health.better', 'a2_health.state', 2),
	('a2_health.worse', 'a2_health.state', 3),
	('a2_health.healthy', 'a2_health.state', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_health.headache', 'en', 'headache'), ('a2_health.headache', 'pt_br', 'enxaqueca'), ('a2_health.headache', 'es', 'jaqueca'),
	('a2_health.fever', 'en', 'fever'), ('a2_health.fever', 'pt_br', 'febre'), ('a2_health.fever', 'es', 'fiebre'),
	('a2_health.cough', 'en', 'cough'), ('a2_health.cough', 'pt_br', 'tosse'), ('a2_health.cough', 'es', 'tos'),
	('a2_health.pain', 'en', 'pain'), ('a2_health.pain', 'pt_br', 'dor'), ('a2_health.pain', 'es', 'dolor'),
	('a2_health.doctor', 'en', 'doctor'), ('a2_health.doctor', 'pt_br', 'médico'), ('a2_health.doctor', 'es', 'médico'),
	('a2_health.medicine', 'en', 'medicine'), ('a2_health.medicine', 'pt_br', 'remédio'), ('a2_health.medicine', 'es', 'medicina'),
	('a2_health.pharmacy', 'en', 'pharmacy'), ('a2_health.pharmacy', 'pt_br', 'farmácia'), ('a2_health.pharmacy', 'es', 'farmacia'),
	('a2_health.rest', 'en', 'rest'), ('a2_health.rest', 'pt_br', 'descanso'), ('a2_health.rest', 'es', 'descanso'),
	('a2_health.sick', 'en', 'sick'), ('a2_health.sick', 'pt_br', 'doente'), ('a2_health.sick', 'es', 'enfermo'),
	('a2_health.better', 'en', 'better'), ('a2_health.better', 'pt_br', 'melhor'), ('a2_health.better', 'es', 'mejor'),
	('a2_health.worse', 'en', 'worse'), ('a2_health.worse', 'pt_br', 'pior'), ('a2_health.worse', 'es', 'peor'),
	('a2_health.healthy', 'en', 'healthy'), ('a2_health.healthy', 'pt_br', 'saudável'), ('a2_health.healthy', 'es', 'sano');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_shopping', 'A2', 40, NULL, 390);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_shopping', 'en', 'Shopping'), ('a2_shopping', 'pt_br', 'Compras'), ('a2_shopping', 'es', 'Compras');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_shopping.store', 'a2_shopping', 1, 'word'),
	('a2_shopping.verbs', 'a2_shopping', 2, 'word'),
	('a2_shopping.money', 'a2_shopping', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_shopping.store', 'en', 'In the store', 'Words from a shop.'),
	('a2_shopping.store', 'pt_br', 'Na loja', 'Palavras de uma loja.'),
	('a2_shopping.store', 'es', 'En la tienda', 'Palabras de una tienda.'),
	('a2_shopping.verbs', 'en', 'Trying', 'What you do with an item.'),
	('a2_shopping.verbs', 'pt_br', 'Provar', 'O que você faz com a peça.'),
	('a2_shopping.verbs', 'es', 'Probar', 'Lo que haces con la prenda.'),
	('a2_shopping.money', 'en', 'Money', 'Words about the price.'),
	('a2_shopping.money', 'pt_br', 'Dinheiro', 'Palavras sobre o preço.'),
	('a2_shopping.money', 'es', 'Dinero', 'Palabras sobre el precio.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_shopping.size', 'a2_shopping.store', 1),
	('a2_shopping.sale', 'a2_shopping.store', 2),
	('a2_shopping.receipt', 'a2_shopping.store', 3),
	('a2_shopping.discount', 'a2_shopping.store', 4),
	('a2_shopping.try', 'a2_shopping.verbs', 1),
	('a2_shopping.fit', 'a2_shopping.verbs', 2),
	('a2_shopping.return', 'a2_shopping.verbs', 3),
	('a2_shopping.exchange', 'a2_shopping.verbs', 4),
	('a2_shopping.cheap', 'a2_shopping.money', 1),
	('a2_shopping.expensive', 'a2_shopping.money', 2),
	('a2_shopping.enough', 'a2_shopping.money', 3),
	('a2_shopping.cash', 'a2_shopping.money', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_shopping.size', 'en', 'size'), ('a2_shopping.size', 'pt_br', 'tamanho'), ('a2_shopping.size', 'es', 'talla'),
	('a2_shopping.sale', 'en', 'sale'), ('a2_shopping.sale', 'pt_br', 'promoção'), ('a2_shopping.sale', 'es', 'oferta'),
	('a2_shopping.receipt', 'en', 'receipt'), ('a2_shopping.receipt', 'pt_br', 'recibo'), ('a2_shopping.receipt', 'es', 'recibo'),
	('a2_shopping.discount', 'en', 'discount'), ('a2_shopping.discount', 'pt_br', 'desconto'), ('a2_shopping.discount', 'es', 'descuento'),
	('a2_shopping.try', 'en', 'try'), ('a2_shopping.try', 'pt_br', 'provar'), ('a2_shopping.try', 'es', 'probar'),
	('a2_shopping.fit', 'en', 'fit'), ('a2_shopping.fit', 'pt_br', 'servir'), ('a2_shopping.fit', 'es', 'quedar'),
	('a2_shopping.return', 'en', 'return'), ('a2_shopping.return', 'pt_br', 'devolver'), ('a2_shopping.return', 'es', 'devolver'),
	('a2_shopping.exchange', 'en', 'exchange'), ('a2_shopping.exchange', 'pt_br', 'trocar'), ('a2_shopping.exchange', 'es', 'cambiar'),
	('a2_shopping.cheap', 'en', 'cheap'), ('a2_shopping.cheap', 'pt_br', 'barato'), ('a2_shopping.cheap', 'es', 'barato'),
	('a2_shopping.expensive', 'en', 'expensive'), ('a2_shopping.expensive', 'pt_br', 'caro'), ('a2_shopping.expensive', 'es', 'caro'),
	('a2_shopping.enough', 'en', 'enough'), ('a2_shopping.enough', 'pt_br', 'suficiente'), ('a2_shopping.enough', 'es', 'suficiente'),
	('a2_shopping.cash', 'en', 'cash'), ('a2_shopping.cash', 'pt_br', 'dinheiro'), ('a2_shopping.cash', 'es', 'efectivo');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_restaurant', 'A2', 40, NULL, 400);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_restaurant', 'en', 'At a Restaurant'), ('a2_restaurant', 'pt_br', 'No Restaurante'), ('a2_restaurant', 'es', 'En el Restaurante');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_restaurant.order', 'a2_restaurant', 1, 'word'),
	('a2_restaurant.courses', 'a2_restaurant', 2, 'word'),
	('a2_restaurant.taste', 'a2_restaurant', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_restaurant.order', 'en', 'Ordering', 'Words for ordering.'),
	('a2_restaurant.order', 'pt_br', 'Pedir', 'Palavras para pedir.'),
	('a2_restaurant.order', 'es', 'Pedir', 'Palabras para pedir.'),
	('a2_restaurant.courses', 'en', 'The meal', 'Parts of a meal.'),
	('a2_restaurant.courses', 'pt_br', 'A refeição', 'Partes de uma refeição.'),
	('a2_restaurant.courses', 'es', 'La comida', 'Partes de una comida.'),
	('a2_restaurant.taste', 'en', 'Taste', 'How the food tastes.'),
	('a2_restaurant.taste', 'pt_br', 'Sabor', 'Como a comida é.'),
	('a2_restaurant.taste', 'es', 'Sabor', 'Cómo sabe la comida.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_restaurant.order', 'a2_restaurant.order', 1),
	('a2_restaurant.menu', 'a2_restaurant.order', 2),
	('a2_restaurant.bill', 'a2_restaurant.order', 3),
	('a2_restaurant.tip', 'a2_restaurant.order', 4),
	('a2_restaurant.starter', 'a2_restaurant.courses', 1),
	('a2_restaurant.main', 'a2_restaurant.courses', 2),
	('a2_restaurant.dessert', 'a2_restaurant.courses', 3),
	('a2_restaurant.drink', 'a2_restaurant.courses', 4),
	('a2_restaurant.delicious', 'a2_restaurant.taste', 1),
	('a2_restaurant.salty', 'a2_restaurant.taste', 2),
	('a2_restaurant.spicy', 'a2_restaurant.taste', 3),
	('a2_restaurant.bland', 'a2_restaurant.taste', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_restaurant.order', 'en', 'order'), ('a2_restaurant.order', 'pt_br', 'pedido'), ('a2_restaurant.order', 'es', 'pedido'),
	('a2_restaurant.menu', 'en', 'menu'), ('a2_restaurant.menu', 'pt_br', 'cardápio'), ('a2_restaurant.menu', 'es', 'menú'),
	('a2_restaurant.bill', 'en', 'bill'), ('a2_restaurant.bill', 'pt_br', 'conta'), ('a2_restaurant.bill', 'es', 'cuenta'),
	('a2_restaurant.tip', 'en', 'tip'), ('a2_restaurant.tip', 'pt_br', 'gorjeta'), ('a2_restaurant.tip', 'es', 'propina'),
	('a2_restaurant.starter', 'en', 'starter'), ('a2_restaurant.starter', 'pt_br', 'entrada'), ('a2_restaurant.starter', 'es', 'entrada'),
	('a2_restaurant.main', 'en', 'main course'), ('a2_restaurant.main', 'pt_br', 'prato principal'), ('a2_restaurant.main', 'es', 'plato principal'),
	('a2_restaurant.dessert', 'en', 'dessert'), ('a2_restaurant.dessert', 'pt_br', 'sobremesa'), ('a2_restaurant.dessert', 'es', 'postre'),
	('a2_restaurant.drink', 'en', 'drink'), ('a2_restaurant.drink', 'pt_br', 'bebida'), ('a2_restaurant.drink', 'es', 'bebida'),
	('a2_restaurant.delicious', 'en', 'delicious'), ('a2_restaurant.delicious', 'pt_br', 'gostoso'), ('a2_restaurant.delicious', 'es', 'delicioso'),
	('a2_restaurant.salty', 'en', 'salty'), ('a2_restaurant.salty', 'pt_br', 'salgado'), ('a2_restaurant.salty', 'es', 'salado'),
	('a2_restaurant.spicy', 'en', 'spicy'), ('a2_restaurant.spicy', 'pt_br', 'picante'), ('a2_restaurant.spicy', 'es', 'picante'),
	('a2_restaurant.bland', 'en', 'bland'), ('a2_restaurant.bland', 'pt_br', 'sem gosto'), ('a2_restaurant.bland', 'es', 'soso');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_house', 'A2', 40, NULL, 410);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_house', 'en', 'At Home'), ('a2_house', 'pt_br', 'Em Casa'), ('a2_house', 'es', 'En Casa');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_house.people', 'a2_house', 1, 'word'),
	('a2_house.problems', 'a2_house', 2, 'word'),
	('a2_house.words', 'a2_house', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_house.people', 'en', 'The building', 'People and money around a home.'),
	('a2_house.people', 'pt_br', 'O prédio', 'Pessoas e dinheiro em volta da casa.'),
	('a2_house.people', 'es', 'El edificio', 'Personas y dinero alrededor de la casa.'),
	('a2_house.problems', 'en', 'Problems', 'Things that go wrong at home.'),
	('a2_house.problems', 'pt_br', 'Problemas', 'Coisas que dão errado em casa.'),
	('a2_house.problems', 'es', 'Problemas', 'Cosas que fallan en casa.'),
	('a2_house.words', 'en', 'The room', 'Words for how a room looks.'),
	('a2_house.words', 'pt_br', 'O quarto', 'Palavras para como o quarto está.'),
	('a2_house.words', 'es', 'La habitación', 'Palabras para cómo está la habitación.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_house.neighbor', 'a2_house.people', 1),
	('a2_house.landlord', 'a2_house.people', 2),
	('a2_house.rent', 'a2_house.people', 3),
	('a2_house.repair', 'a2_house.people', 4),
	('a2_house.leak', 'a2_house.problems', 1),
	('a2_house.noise', 'a2_house.problems', 2),
	('a2_house.broken', 'a2_house.problems', 3),
	('a2_house.dirty', 'a2_house.problems', 4),
	('a2_house.shelf', 'a2_house.words', 1),
	('a2_house.curtain', 'a2_house.words', 2),
	('a2_house.tidy', 'a2_house.words', 3),
	('a2_house.messy', 'a2_house.words', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_house.neighbor', 'en', 'neighbor'), ('a2_house.neighbor', 'pt_br', 'vizinho'), ('a2_house.neighbor', 'es', 'vecino'),
	('a2_house.landlord', 'en', 'landlord'), ('a2_house.landlord', 'pt_br', 'proprietário'), ('a2_house.landlord', 'es', 'propietario'),
	('a2_house.rent', 'en', 'rent'), ('a2_house.rent', 'pt_br', 'aluguel'), ('a2_house.rent', 'es', 'alquiler'),
	('a2_house.repair', 'en', 'repair'), ('a2_house.repair', 'pt_br', 'conserto'), ('a2_house.repair', 'es', 'reparación'),
	('a2_house.leak', 'en', 'leak'), ('a2_house.leak', 'pt_br', 'vazamento'), ('a2_house.leak', 'es', 'gotera'),
	('a2_house.noise', 'en', 'noise'), ('a2_house.noise', 'pt_br', 'barulho'), ('a2_house.noise', 'es', 'ruido'),
	('a2_house.broken', 'en', 'broken'), ('a2_house.broken', 'pt_br', 'quebrado'), ('a2_house.broken', 'es', 'roto'),
	('a2_house.dirty', 'en', 'dirty'), ('a2_house.dirty', 'pt_br', 'sujo'), ('a2_house.dirty', 'es', 'sucio'),
	('a2_house.shelf', 'en', 'shelf'), ('a2_house.shelf', 'pt_br', 'prateleira'), ('a2_house.shelf', 'es', 'estante'),
	('a2_house.curtain', 'en', 'curtain'), ('a2_house.curtain', 'pt_br', 'cortina'), ('a2_house.curtain', 'es', 'cortina'),
	('a2_house.tidy', 'en', 'tidy'), ('a2_house.tidy', 'pt_br', 'arrumado'), ('a2_house.tidy', 'es', 'ordenado'),
	('a2_house.messy', 'en', 'messy'), ('a2_house.messy', 'pt_br', 'bagunçado'), ('a2_house.messy', 'es', 'desordenado');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_forecast', 'A2', 40, NULL, 420);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_forecast', 'en', 'The Forecast'), ('a2_forecast', 'pt_br', 'A Previsão'), ('a2_forecast', 'es', 'El Pronóstico');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_forecast.air', 'a2_forecast', 1, 'word'),
	('a2_forecast.sky', 'a2_forecast', 2, 'word'),
	('a2_forecast.gear', 'a2_forecast', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_forecast.air', 'en', 'The air', 'How the air feels.'),
	('a2_forecast.air', 'pt_br', 'O ar', 'Como o ar está.'),
	('a2_forecast.air', 'es', 'El aire', 'Cómo está el aire.'),
	('a2_forecast.sky', 'en', 'The sky', 'What the sky looks like.'),
	('a2_forecast.sky', 'pt_br', 'O céu', 'Como o céu aparece.'),
	('a2_forecast.sky', 'es', 'El cielo', 'Cómo se ve el cielo.'),
	('a2_forecast.gear', 'en', 'Prepared', 'Words for rough weather.'),
	('a2_forecast.gear', 'pt_br', 'Preparado', 'Palavras de tempo ruim.'),
	('a2_forecast.gear', 'es', 'Preparado', 'Palabras de mal tiempo.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_forecast.humid', 'a2_forecast.air', 1),
	('a2_forecast.dry', 'a2_forecast.air', 2),
	('a2_forecast.mild', 'a2_forecast.air', 3),
	('a2_forecast.freezing', 'a2_forecast.air', 4),
	('a2_forecast.clear', 'a2_forecast.sky', 1),
	('a2_forecast.cloudy', 'a2_forecast.sky', 2),
	('a2_forecast.fog', 'a2_forecast.sky', 3),
	('a2_forecast.breeze', 'a2_forecast.sky', 4),
	('a2_forecast.raincoat', 'a2_forecast.gear', 1),
	('a2_forecast.boots', 'a2_forecast.gear', 2),
	('a2_forecast.flood', 'a2_forecast.gear', 3),
	('a2_forecast.degree', 'a2_forecast.gear', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_forecast.humid', 'en', 'humid'), ('a2_forecast.humid', 'pt_br', 'úmido'), ('a2_forecast.humid', 'es', 'húmedo'),
	('a2_forecast.dry', 'en', 'dry'), ('a2_forecast.dry', 'pt_br', 'seco'), ('a2_forecast.dry', 'es', 'seco'),
	('a2_forecast.mild', 'en', 'mild'), ('a2_forecast.mild', 'pt_br', 'ameno'), ('a2_forecast.mild', 'es', 'templado'),
	('a2_forecast.freezing', 'en', 'freezing'), ('a2_forecast.freezing', 'pt_br', 'gelado'), ('a2_forecast.freezing', 'es', 'helado'),
	('a2_forecast.clear', 'en', 'clear'), ('a2_forecast.clear', 'pt_br', 'limpo'), ('a2_forecast.clear', 'es', 'despejado'),
	('a2_forecast.cloudy', 'en', 'cloudy'), ('a2_forecast.cloudy', 'pt_br', 'nublado'), ('a2_forecast.cloudy', 'es', 'nublado'),
	('a2_forecast.fog', 'en', 'fog'), ('a2_forecast.fog', 'pt_br', 'neblina'), ('a2_forecast.fog', 'es', 'niebla'),
	('a2_forecast.breeze', 'en', 'breeze'), ('a2_forecast.breeze', 'pt_br', 'brisa'), ('a2_forecast.breeze', 'es', 'brisa'),
	('a2_forecast.raincoat', 'en', 'raincoat'), ('a2_forecast.raincoat', 'pt_br', 'capa'), ('a2_forecast.raincoat', 'es', 'impermeable'),
	('a2_forecast.boots', 'en', 'boots'), ('a2_forecast.boots', 'pt_br', 'botas'), ('a2_forecast.boots', 'es', 'botas'),
	('a2_forecast.flood', 'en', 'flood'), ('a2_forecast.flood', 'pt_br', 'enchente'), ('a2_forecast.flood', 'es', 'inundación'),
	('a2_forecast.degree', 'en', 'degree'), ('a2_forecast.degree', 'pt_br', 'grau'), ('a2_forecast.degree', 'es', 'grado');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_plans', 'A2', 40, NULL, 430);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_plans', 'en', 'Making Plans'), ('a2_plans', 'pt_br', 'Combinar'), ('a2_plans', 'es', 'Hacer Planes');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_plans.verbs', 'a2_plans', 1, 'word'),
	('a2_plans.time', 'a2_plans', 2, 'word'),
	('a2_plans.state', 'a2_plans', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_plans.verbs', 'en', 'Planning', 'Verbs for making plans.'),
	('a2_plans.verbs', 'pt_br', 'Combinar', 'Verbos para combinar.'),
	('a2_plans.verbs', 'es', 'Planear', 'Verbos para planear.'),
	('a2_plans.time', 'en', 'When', 'When the plan happens.'),
	('a2_plans.time', 'pt_br', 'Quando', 'Quando o plano acontece.'),
	('a2_plans.time', 'es', 'Cuándo', 'Cuándo ocurre el plan.'),
	('a2_plans.state', 'en', 'Available', 'Whether someone can come.'),
	('a2_plans.state', 'pt_br', 'Disponível', 'Se alguém pode ir.'),
	('a2_plans.state', 'es', 'Disponible', 'Si alguien puede ir.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_plans.invite', 'a2_plans.verbs', 1),
	('a2_plans.cancel', 'a2_plans.verbs', 2),
	('a2_plans.postpone', 'a2_plans.verbs', 3),
	('a2_plans.plan', 'a2_plans.verbs', 4),
	('a2_plans.tonight', 'a2_plans.time', 1),
	('a2_plans.later', 'a2_plans.time', 2),
	('a2_plans.weekend', 'a2_plans.time', 3),
	('a2_plans.soon', 'a2_plans.time', 4),
	('a2_plans.free', 'a2_plans.state', 1),
	('a2_plans.busy', 'a2_plans.state', 2),
	('a2_plans.available', 'a2_plans.state', 3),
	('a2_plans.ready', 'a2_plans.state', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_plans.invite', 'en', 'invite'), ('a2_plans.invite', 'pt_br', 'convidar'), ('a2_plans.invite', 'es', 'invitar'),
	('a2_plans.cancel', 'en', 'cancel'), ('a2_plans.cancel', 'pt_br', 'cancelar'), ('a2_plans.cancel', 'es', 'cancelar'),
	('a2_plans.postpone', 'en', 'postpone'), ('a2_plans.postpone', 'pt_br', 'adiar'), ('a2_plans.postpone', 'es', 'aplazar'),
	('a2_plans.plan', 'en', 'plan'), ('a2_plans.plan', 'pt_br', 'planejar'), ('a2_plans.plan', 'es', 'planear'),
	('a2_plans.tonight', 'en', 'tonight'), ('a2_plans.tonight', 'pt_br', 'hoje à noite'), ('a2_plans.tonight', 'es', 'esta noche'),
	('a2_plans.later', 'en', 'later'), ('a2_plans.later', 'pt_br', 'mais tarde'), ('a2_plans.later', 'es', 'más tarde'),
	('a2_plans.weekend', 'en', 'weekend'), ('a2_plans.weekend', 'pt_br', 'fim de semana'), ('a2_plans.weekend', 'es', 'fin de semana'),
	('a2_plans.soon', 'en', 'soon'), ('a2_plans.soon', 'pt_br', 'em breve'), ('a2_plans.soon', 'es', 'pronto'),
	('a2_plans.free', 'en', 'free'), ('a2_plans.free', 'pt_br', 'livre'), ('a2_plans.free', 'es', 'libre'),
	('a2_plans.busy', 'en', 'busy'), ('a2_plans.busy', 'pt_br', 'ocupado'), ('a2_plans.busy', 'es', 'ocupado'),
	('a2_plans.available', 'en', 'available'), ('a2_plans.available', 'pt_br', 'disponível'), ('a2_plans.available', 'es', 'disponible'),
	('a2_plans.ready', 'en', 'ready'), ('a2_plans.ready', 'pt_br', 'pronto'), ('a2_plans.ready', 'es', 'listo');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_directions', 'A2', 40, NULL, 440);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_directions', 'en', 'Directions'), ('a2_directions', 'pt_br', 'Direções'), ('a2_directions', 'es', 'Direcciones');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_directions.turn', 'a2_directions', 1, 'word'),
	('a2_directions.city', 'a2_directions', 2, 'word'),
	('a2_directions.sense', 'a2_directions', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_directions.turn', 'en', 'Turns', 'Which way to go.'),
	('a2_directions.turn', 'pt_br', 'Curvas', 'Para que lado ir.'),
	('a2_directions.turn', 'es', 'Giros', 'Hacia qué lado ir.'),
	('a2_directions.city', 'en', 'The block', 'Parts of a street.'),
	('a2_directions.city', 'pt_br', 'A quadra', 'Partes de uma rua.'),
	('a2_directions.city', 'es', 'La cuadra', 'Partes de una calle.'),
	('a2_directions.sense', 'en', 'Finding it', 'Words for finding a place.'),
	('a2_directions.sense', 'pt_br', 'Achar', 'Palavras para achar um lugar.'),
	('a2_directions.sense', 'es', 'Encontrar', 'Palabras para encontrar un lugar.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_directions.left', 'a2_directions.turn', 1),
	('a2_directions.right', 'a2_directions.turn', 2),
	('a2_directions.straight', 'a2_directions.turn', 3),
	('a2_directions.ahead', 'a2_directions.turn', 4),
	('a2_directions.corner', 'a2_directions.city', 1),
	('a2_directions.block', 'a2_directions.city', 2),
	('a2_directions.crossing', 'a2_directions.city', 3),
	('a2_directions.bridge', 'a2_directions.city', 4),
	('a2_directions.north', 'a2_directions.sense', 1),
	('a2_directions.south', 'a2_directions.sense', 2),
	('a2_directions.lost', 'a2_directions.sense', 3),
	('a2_directions.found', 'a2_directions.sense', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_directions.left', 'en', 'left'), ('a2_directions.left', 'pt_br', 'esquerda'), ('a2_directions.left', 'es', 'izquierda'),
	('a2_directions.right', 'en', 'right'), ('a2_directions.right', 'pt_br', 'direita'), ('a2_directions.right', 'es', 'derecha'),
	('a2_directions.straight', 'en', 'straight'), ('a2_directions.straight', 'pt_br', 'reto'), ('a2_directions.straight', 'es', 'recto'),
	('a2_directions.ahead', 'en', 'ahead'), ('a2_directions.ahead', 'pt_br', 'em frente'), ('a2_directions.ahead', 'es', 'adelante'),
	('a2_directions.corner', 'en', 'corner'), ('a2_directions.corner', 'pt_br', 'esquina'), ('a2_directions.corner', 'es', 'esquina'),
	('a2_directions.block', 'en', 'block'), ('a2_directions.block', 'pt_br', 'quarteirão'), ('a2_directions.block', 'es', 'cuadra'),
	('a2_directions.crossing', 'en', 'crossing'), ('a2_directions.crossing', 'pt_br', 'cruzamento'), ('a2_directions.crossing', 'es', 'cruce'),
	('a2_directions.bridge', 'en', 'bridge'), ('a2_directions.bridge', 'pt_br', 'ponte'), ('a2_directions.bridge', 'es', 'puente'),
	('a2_directions.north', 'en', 'north'), ('a2_directions.north', 'pt_br', 'norte'), ('a2_directions.north', 'es', 'norte'),
	('a2_directions.south', 'en', 'south'), ('a2_directions.south', 'pt_br', 'sul'), ('a2_directions.south', 'es', 'sur'),
	('a2_directions.lost', 'en', 'lost'), ('a2_directions.lost', 'pt_br', 'perdido'), ('a2_directions.lost', 'es', 'perdido'),
	('a2_directions.found', 'en', 'found'), ('a2_directions.found', 'pt_br', 'achado'), ('a2_directions.found', 'es', 'encontrado');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_hobbies', 'A2', 40, NULL, 450);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_hobbies', 'en', 'Hobbies'), ('a2_hobbies', 'pt_br', 'Passatempos'), ('a2_hobbies', 'es', 'Pasatiempos');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_hobbies.make', 'a2_hobbies', 1, 'word'),
	('a2_hobbies.do', 'a2_hobbies', 2, 'word'),
	('a2_hobbies.feel', 'a2_hobbies', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_hobbies.make', 'en', 'Making', 'Hobbies you make with your hands.'),
	('a2_hobbies.make', 'pt_br', 'Fazer', 'Passatempos feitos com as mãos.'),
	('a2_hobbies.make', 'es', 'Hacer', 'Pasatiempos hechos con las manos.'),
	('a2_hobbies.do', 'en', 'Doing', 'More ways to spend free time.'),
	('a2_hobbies.do', 'pt_br', 'Praticar', 'Mais jeitos de passar o tempo livre.'),
	('a2_hobbies.do', 'es', 'Practicar', 'Más maneras de pasar el tiempo libre.'),
	('a2_hobbies.feel', 'en', 'The mood', 'How a hobby feels.'),
	('a2_hobbies.feel', 'pt_br', 'O clima', 'Como um passatempo é sentido.'),
	('a2_hobbies.feel', 'es', 'El clima', 'Cómo se siente un pasatiempo.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_hobbies.draw', 'a2_hobbies.make', 1),
	('a2_hobbies.paint', 'a2_hobbies.make', 2),
	('a2_hobbies.sing', 'a2_hobbies.make', 3),
	('a2_hobbies.dance', 'a2_hobbies.make', 4),
	('a2_hobbies.cook', 'a2_hobbies.do', 1),
	('a2_hobbies.read', 'a2_hobbies.do', 2),
	('a2_hobbies.collect', 'a2_hobbies.do', 3),
	('a2_hobbies.hike', 'a2_hobbies.do', 4),
	('a2_hobbies.enjoy', 'a2_hobbies.feel', 1),
	('a2_hobbies.relax', 'a2_hobbies.feel', 2),
	('a2_hobbies.practice', 'a2_hobbies.feel', 3),
	('a2_hobbies.share', 'a2_hobbies.feel', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_hobbies.draw', 'en', 'draw'), ('a2_hobbies.draw', 'pt_br', 'desenhar'), ('a2_hobbies.draw', 'es', 'dibujar'),
	('a2_hobbies.paint', 'en', 'paint'), ('a2_hobbies.paint', 'pt_br', 'pintar'), ('a2_hobbies.paint', 'es', 'pintar'),
	('a2_hobbies.sing', 'en', 'sing'), ('a2_hobbies.sing', 'pt_br', 'cantar'), ('a2_hobbies.sing', 'es', 'cantar'),
	('a2_hobbies.dance', 'en', 'dance'), ('a2_hobbies.dance', 'pt_br', 'dançar'), ('a2_hobbies.dance', 'es', 'bailar'),
	('a2_hobbies.cook', 'en', 'cook'), ('a2_hobbies.cook', 'pt_br', 'cozinhar'), ('a2_hobbies.cook', 'es', 'cocinar'),
	('a2_hobbies.read', 'en', 'read'), ('a2_hobbies.read', 'pt_br', 'ler'), ('a2_hobbies.read', 'es', 'leer'),
	('a2_hobbies.collect', 'en', 'collect'), ('a2_hobbies.collect', 'pt_br', 'colecionar'), ('a2_hobbies.collect', 'es', 'coleccionar'),
	('a2_hobbies.hike', 'en', 'hike'), ('a2_hobbies.hike', 'pt_br', 'trilhar'), ('a2_hobbies.hike', 'es', 'caminar'),
	('a2_hobbies.enjoy', 'en', 'enjoy'), ('a2_hobbies.enjoy', 'pt_br', 'curtir'), ('a2_hobbies.enjoy', 'es', 'disfrutar'),
	('a2_hobbies.relax', 'en', 'relax'), ('a2_hobbies.relax', 'pt_br', 'relaxar'), ('a2_hobbies.relax', 'es', 'relajar'),
	('a2_hobbies.practice', 'en', 'practice'), ('a2_hobbies.practice', 'pt_br', 'praticar'), ('a2_hobbies.practice', 'es', 'practicar'),
	('a2_hobbies.share', 'en', 'share'), ('a2_hobbies.share', 'pt_br', 'compartilhar'), ('a2_hobbies.share', 'es', 'compartir');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_compare', 'A2', 40, NULL, 460);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_compare', 'en', 'Comparisons'), ('a2_compare', 'pt_br', 'Comparações'), ('a2_compare', 'es', 'Comparaciones');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_compare.size', 'a2_compare', 1, 'word'),
	('a2_compare.amount', 'a2_compare', 2, 'word'),
	('a2_compare.degree', 'a2_compare', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_compare.size', 'en', 'More or less', 'Comparing size and quality.'),
	('a2_compare.size', 'pt_br', 'Mais ou menos', 'Comparar tamanho e qualidade.'),
	('a2_compare.size', 'es', 'Más o menos', 'Comparar tamaño y calidad.'),
	('a2_compare.amount', 'en', 'Amount', 'Comparing amounts.'),
	('a2_compare.amount', 'pt_br', 'Quantidade', 'Comparar quantidades.'),
	('a2_compare.amount', 'es', 'Cantidad', 'Comparar cantidades.'),
	('a2_compare.degree', 'en', 'Degree', 'Words that change the strength.'),
	('a2_compare.degree', 'pt_br', 'Grau', 'Palavras que mudam a força.'),
	('a2_compare.degree', 'es', 'Grado', 'Palabras que cambian la fuerza.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_compare.bigger', 'a2_compare.size', 1),
	('a2_compare.smaller', 'a2_compare.size', 2),
	('a2_compare.better', 'a2_compare.size', 3),
	('a2_compare.worse', 'a2_compare.size', 4),
	('a2_compare.more', 'a2_compare.amount', 1),
	('a2_compare.less', 'a2_compare.amount', 2),
	('a2_compare.same', 'a2_compare.amount', 3),
	('a2_compare.different', 'a2_compare.amount', 4),
	('a2_compare.too', 'a2_compare.degree', 1),
	('a2_compare.enough', 'a2_compare.degree', 2),
	('a2_compare.very', 'a2_compare.degree', 3),
	('a2_compare.quite', 'a2_compare.degree', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_compare.bigger', 'en', 'bigger'), ('a2_compare.bigger', 'pt_br', 'maior'), ('a2_compare.bigger', 'es', 'mayor'),
	('a2_compare.smaller', 'en', 'smaller'), ('a2_compare.smaller', 'pt_br', 'menor'), ('a2_compare.smaller', 'es', 'menor'),
	('a2_compare.better', 'en', 'better'), ('a2_compare.better', 'pt_br', 'melhor'), ('a2_compare.better', 'es', 'mejor'),
	('a2_compare.worse', 'en', 'worse'), ('a2_compare.worse', 'pt_br', 'pior'), ('a2_compare.worse', 'es', 'peor'),
	('a2_compare.more', 'en', 'more'), ('a2_compare.more', 'pt_br', 'mais'), ('a2_compare.more', 'es', 'más'),
	('a2_compare.less', 'en', 'less'), ('a2_compare.less', 'pt_br', 'menos'), ('a2_compare.less', 'es', 'menos'),
	('a2_compare.same', 'en', 'same'), ('a2_compare.same', 'pt_br', 'igual'), ('a2_compare.same', 'es', 'igual'),
	('a2_compare.different', 'en', 'different'), ('a2_compare.different', 'pt_br', 'diferente'), ('a2_compare.different', 'es', 'diferente'),
	('a2_compare.too', 'en', 'too'), ('a2_compare.too', 'pt_br', 'demais'), ('a2_compare.too', 'es', 'demasiado'),
	('a2_compare.enough', 'en', 'enough'), ('a2_compare.enough', 'pt_br', 'suficiente'), ('a2_compare.enough', 'es', 'suficiente'),
	('a2_compare.very', 'en', 'very'), ('a2_compare.very', 'pt_br', 'muito'), ('a2_compare.very', 'es', 'muy'),
	('a2_compare.quite', 'en', 'quite'), ('a2_compare.quite', 'pt_br', 'bastante'), ('a2_compare.quite', 'es', 'bastante');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('a2_routine', 'A2', 40, NULL, 470);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('a2_routine', 'en', 'Daily Routine'), ('a2_routine', 'pt_br', 'Rotina'), ('a2_routine', 'es', 'Rutina');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('a2_routine.morning', 'a2_routine', 1, 'word'),
	('a2_routine.day', 'a2_routine', 2, 'word'),
	('a2_routine.habit', 'a2_routine', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('a2_routine.morning', 'en', 'Morning', 'The start of the day.'),
	('a2_routine.morning', 'pt_br', 'Manhã', 'O começo do dia.'),
	('a2_routine.morning', 'es', 'Mañana', 'El comienzo del día.'),
	('a2_routine.day', 'en', 'The day', 'The middle of the day.'),
	('a2_routine.day', 'pt_br', 'O dia', 'O meio do dia.'),
	('a2_routine.day', 'es', 'El día', 'El medio del día.'),
	('a2_routine.habit', 'en', 'Habits', 'How often something happens.'),
	('a2_routine.habit', 'pt_br', 'Hábitos', 'Com que frequência algo acontece.'),
	('a2_routine.habit', 'es', 'Hábitos', 'Con qué frecuencia pasa algo.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('a2_routine.wake', 'a2_routine.morning', 1),
	('a2_routine.shower', 'a2_routine.morning', 2),
	('a2_routine.breakfast', 'a2_routine.morning', 3),
	('a2_routine.commute', 'a2_routine.morning', 4),
	('a2_routine.work', 'a2_routine.day', 1),
	('a2_routine.lunch', 'a2_routine.day', 2),
	('a2_routine.break', 'a2_routine.day', 3),
	('a2_routine.dinner', 'a2_routine.day', 4),
	('a2_routine.evening', 'a2_routine.habit', 1),
	('a2_routine.usually', 'a2_routine.habit', 2),
	('a2_routine.always', 'a2_routine.habit', 3),
	('a2_routine.never', 'a2_routine.habit', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('a2_routine.wake', 'en', 'wake'), ('a2_routine.wake', 'pt_br', 'acordar'), ('a2_routine.wake', 'es', 'despertar'),
	('a2_routine.shower', 'en', 'shower'), ('a2_routine.shower', 'pt_br', 'banho'), ('a2_routine.shower', 'es', 'ducha'),
	('a2_routine.breakfast', 'en', 'breakfast'), ('a2_routine.breakfast', 'pt_br', 'café'), ('a2_routine.breakfast', 'es', 'desayuno'),
	('a2_routine.commute', 'en', 'commute'), ('a2_routine.commute', 'pt_br', 'trajeto'), ('a2_routine.commute', 'es', 'trayecto'),
	('a2_routine.work', 'en', 'work'), ('a2_routine.work', 'pt_br', 'trabalhar'), ('a2_routine.work', 'es', 'trabajar'),
	('a2_routine.lunch', 'en', 'lunch'), ('a2_routine.lunch', 'pt_br', 'almoço'), ('a2_routine.lunch', 'es', 'almuerzo'),
	('a2_routine.break', 'en', 'break'), ('a2_routine.break', 'pt_br', 'pausa'), ('a2_routine.break', 'es', 'descanso'),
	('a2_routine.dinner', 'en', 'dinner'), ('a2_routine.dinner', 'pt_br', 'jantar'), ('a2_routine.dinner', 'es', 'cena'),
	('a2_routine.evening', 'en', 'evening'), ('a2_routine.evening', 'pt_br', 'noite'), ('a2_routine.evening', 'es', 'noche'),
	('a2_routine.usually', 'en', 'usually'), ('a2_routine.usually', 'pt_br', 'geralmente'), ('a2_routine.usually', 'es', 'normalmente'),
	('a2_routine.always', 'en', 'always'), ('a2_routine.always', 'pt_br', 'sempre'), ('a2_routine.always', 'es', 'siempre'),
	('a2_routine.never', 'en', 'never'), ('a2_routine.never', 'pt_br', 'nunca'), ('a2_routine.never', 'es', 'nunca');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b1_work', 'B1', 40, NULL, 480);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b1_work', 'en', 'At Work'), ('b1_work', 'pt_br', 'No Trabalho'), ('b1_work', 'es', 'En el Trabajo');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b1_work.career', 'b1_work', 1, 'word'),
	('b1_work.search', 'b1_work', 2, 'word'),
	('b1_work.verbs', 'b1_work', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b1_work.career', 'en', 'Career', 'Words about a job over time.'),
	('b1_work.career', 'pt_br', 'Carreira', 'Palavras de uma carreira.'),
	('b1_work.career', 'es', 'Carrera', 'Palabras de una carrera.'),
	('b1_work.search', 'en', 'Looking', 'Words from a job search.'),
	('b1_work.search', 'pt_br', 'Procurar', 'Palavras de uma procura de emprego.'),
	('b1_work.search', 'es', 'Buscar', 'Palabras de una búsqueda de empleo.'),
	('b1_work.verbs', 'en', 'Working together', 'What people do at work.'),
	('b1_work.verbs', 'pt_br', 'Juntos', 'O que as pessoas fazem no trabalho.'),
	('b1_work.verbs', 'es', 'Juntos', 'Lo que la gente hace en el trabajo.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b1_work.colleague', 'b1_work.career', 1),
	('b1_work.promotion', 'b1_work.career', 2),
	('b1_work.salary', 'b1_work.career', 3),
	('b1_work.skill', 'b1_work.career', 4),
	('b1_work.interview', 'b1_work.search', 1),
	('b1_work.resume', 'b1_work.search', 2),
	('b1_work.experience', 'b1_work.search', 3),
	('b1_work.apply', 'b1_work.search', 4),
	('b1_work.resign', 'b1_work.verbs', 1),
	('b1_work.manage', 'b1_work.verbs', 2),
	('b1_work.cooperate', 'b1_work.verbs', 3),
	('b1_work.negotiate', 'b1_work.verbs', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b1_work.colleague', 'en', 'colleague'), ('b1_work.colleague', 'pt_br', 'colega'), ('b1_work.colleague', 'es', 'colega'),
	('b1_work.promotion', 'en', 'promotion'), ('b1_work.promotion', 'pt_br', 'promoção'), ('b1_work.promotion', 'es', 'ascenso'),
	('b1_work.salary', 'en', 'salary'), ('b1_work.salary', 'pt_br', 'salário'), ('b1_work.salary', 'es', 'salario'),
	('b1_work.skill', 'en', 'skill'), ('b1_work.skill', 'pt_br', 'habilidade'), ('b1_work.skill', 'es', 'habilidad'),
	('b1_work.interview', 'en', 'interview'), ('b1_work.interview', 'pt_br', 'entrevista'), ('b1_work.interview', 'es', 'entrevista'),
	('b1_work.resume', 'en', 'resume'), ('b1_work.resume', 'pt_br', 'currículo'), ('b1_work.resume', 'es', 'currículum'),
	('b1_work.experience', 'en', 'experience'), ('b1_work.experience', 'pt_br', 'experiência'), ('b1_work.experience', 'es', 'experiencia'),
	('b1_work.apply', 'en', 'apply'), ('b1_work.apply', 'pt_br', 'candidatar'), ('b1_work.apply', 'es', 'solicitar'),
	('b1_work.resign', 'en', 'resign'), ('b1_work.resign', 'pt_br', 'pedir demissão'), ('b1_work.resign', 'es', 'renunciar'),
	('b1_work.manage', 'en', 'manage'), ('b1_work.manage', 'pt_br', 'gerenciar'), ('b1_work.manage', 'es', 'gestionar'),
	('b1_work.cooperate', 'en', 'cooperate'), ('b1_work.cooperate', 'pt_br', 'cooperar'), ('b1_work.cooperate', 'es', 'cooperar'),
	('b1_work.negotiate', 'en', 'negotiate'), ('b1_work.negotiate', 'pt_br', 'negociar'), ('b1_work.negotiate', 'es', 'negociar');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b1_opinions', 'B1', 40, NULL, 490);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b1_opinions', 'en', 'Opinions'), ('b1_opinions', 'pt_br', 'Opiniões'), ('b1_opinions', 'es', 'Opiniones');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b1_opinions.stance', 'b1_opinions', 1, 'word'),
	('b1_opinions.parts', 'b1_opinions', 2, 'word'),
	('b1_opinions.tone', 'b1_opinions', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b1_opinions.stance', 'en', 'Taking a side', 'Verbs for agreeing and disagreeing.'),
	('b1_opinions.stance', 'pt_br', 'Tomar partido', 'Verbos para concordar e discordar.'),
	('b1_opinions.stance', 'es', 'Tomar partido', 'Verbos para estar de acuerdo y en desacuerdo.'),
	('b1_opinions.parts', 'en', 'The point', 'Pieces of an opinion.'),
	('b1_opinions.parts', 'pt_br', 'O ponto', 'Partes de uma opinião.'),
	('b1_opinions.parts', 'es', 'El punto', 'Partes de una opinión.'),
	('b1_opinions.tone', 'en', 'Softeners', 'Words that frame what you say.'),
	('b1_opinions.tone', 'pt_br', 'Suavizar', 'Palavras que emolduram o que você diz.'),
	('b1_opinions.tone', 'es', 'Suavizar', 'Palabras que enmarcan lo que dices.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b1_opinions.agree', 'b1_opinions.stance', 1),
	('b1_opinions.disagree', 'b1_opinions.stance', 2),
	('b1_opinions.suggest', 'b1_opinions.stance', 3),
	('b1_opinions.argue', 'b1_opinions.stance', 4),
	('b1_opinions.opinion', 'b1_opinions.parts', 1),
	('b1_opinions.reason', 'b1_opinions.parts', 2),
	('b1_opinions.example', 'b1_opinions.parts', 3),
	('b1_opinions.point', 'b1_opinions.parts', 4),
	('b1_opinions.actually', 'b1_opinions.tone', 1),
	('b1_opinions.basically', 'b1_opinions.tone', 2),
	('b1_opinions.honestly', 'b1_opinions.tone', 3),
	('b1_opinions.personally', 'b1_opinions.tone', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b1_opinions.agree', 'en', 'agree'), ('b1_opinions.agree', 'pt_br', 'concordar'), ('b1_opinions.agree', 'es', 'concordar'),
	('b1_opinions.disagree', 'en', 'disagree'), ('b1_opinions.disagree', 'pt_br', 'discordar'), ('b1_opinions.disagree', 'es', 'discrepar'),
	('b1_opinions.suggest', 'en', 'suggest'), ('b1_opinions.suggest', 'pt_br', 'sugerir'), ('b1_opinions.suggest', 'es', 'sugerir'),
	('b1_opinions.argue', 'en', 'argue'), ('b1_opinions.argue', 'pt_br', 'argumentar'), ('b1_opinions.argue', 'es', 'argumentar'),
	('b1_opinions.opinion', 'en', 'opinion'), ('b1_opinions.opinion', 'pt_br', 'opinião'), ('b1_opinions.opinion', 'es', 'opinión'),
	('b1_opinions.reason', 'en', 'reason'), ('b1_opinions.reason', 'pt_br', 'razão'), ('b1_opinions.reason', 'es', 'razón'),
	('b1_opinions.example', 'en', 'example'), ('b1_opinions.example', 'pt_br', 'exemplo'), ('b1_opinions.example', 'es', 'ejemplo'),
	('b1_opinions.point', 'en', 'point'), ('b1_opinions.point', 'pt_br', 'ponto'), ('b1_opinions.point', 'es', 'punto'),
	('b1_opinions.actually', 'en', 'actually'), ('b1_opinions.actually', 'pt_br', 'na verdade'), ('b1_opinions.actually', 'es', 'en realidad'),
	('b1_opinions.basically', 'en', 'basically'), ('b1_opinions.basically', 'pt_br', 'basicamente'), ('b1_opinions.basically', 'es', 'básicamente'),
	('b1_opinions.honestly', 'en', 'honestly'), ('b1_opinions.honestly', 'pt_br', 'sinceramente'), ('b1_opinions.honestly', 'es', 'sinceramente'),
	('b1_opinions.personally', 'en', 'personally'), ('b1_opinions.personally', 'pt_br', 'pessoalmente'), ('b1_opinions.personally', 'es', 'personalmente');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b1_news', 'B1', 40, NULL, 500);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b1_news', 'en', 'The News'), ('b1_news', 'pt_br', 'Notícias'), ('b1_news', 'es', 'Noticias');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b1_news.pieces', 'b1_news', 1, 'word'),
	('b1_news.events', 'b1_news', 2, 'word'),
	('b1_news.verbs', 'b1_news', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b1_news.pieces', 'en', 'A report', 'Parts of a news story.'),
	('b1_news.pieces', 'pt_br', 'Uma reportagem', 'Partes de uma notícia.'),
	('b1_news.pieces', 'es', 'Un reportaje', 'Partes de una noticia.'),
	('b1_news.events', 'en', 'Events', 'Things the news covers.'),
	('b1_news.events', 'pt_br', 'Acontecimentos', 'Assuntos que a notícia cobre.'),
	('b1_news.events', 'es', 'Acontecimientos', 'Temas que cubre la noticia.'),
	('b1_news.verbs', 'en', 'Reporting', 'Verbs of reporting.'),
	('b1_news.verbs', 'pt_br', 'Relatar', 'Verbos de relatar.'),
	('b1_news.verbs', 'es', 'Informar', 'Verbos de informar.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b1_news.headline', 'b1_news.pieces', 1),
	('b1_news.report', 'b1_news.pieces', 2),
	('b1_news.witness', 'b1_news.pieces', 3),
	('b1_news.source', 'b1_news.pieces', 4),
	('b1_news.election', 'b1_news.events', 1),
	('b1_news.protest', 'b1_news.events', 2),
	('b1_news.accident', 'b1_news.events', 3),
	('b1_news.weather', 'b1_news.events', 4),
	('b1_news.announce', 'b1_news.verbs', 1),
	('b1_news.claim', 'b1_news.verbs', 2),
	('b1_news.deny', 'b1_news.verbs', 3),
	('b1_news.confirm', 'b1_news.verbs', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b1_news.headline', 'en', 'headline'), ('b1_news.headline', 'pt_br', 'manchete'), ('b1_news.headline', 'es', 'titular'),
	('b1_news.report', 'en', 'report'), ('b1_news.report', 'pt_br', 'reportagem'), ('b1_news.report', 'es', 'reportaje'),
	('b1_news.witness', 'en', 'witness'), ('b1_news.witness', 'pt_br', 'testemunha'), ('b1_news.witness', 'es', 'testigo'),
	('b1_news.source', 'en', 'source'), ('b1_news.source', 'pt_br', 'fonte'), ('b1_news.source', 'es', 'fuente'),
	('b1_news.election', 'en', 'election'), ('b1_news.election', 'pt_br', 'eleição'), ('b1_news.election', 'es', 'elección'),
	('b1_news.protest', 'en', 'protest'), ('b1_news.protest', 'pt_br', 'protesto'), ('b1_news.protest', 'es', 'protesta'),
	('b1_news.accident', 'en', 'accident'), ('b1_news.accident', 'pt_br', 'acidente'), ('b1_news.accident', 'es', 'accidente'),
	('b1_news.weather', 'en', 'weather'), ('b1_news.weather', 'pt_br', 'clima'), ('b1_news.weather', 'es', 'clima'),
	('b1_news.announce', 'en', 'announce'), ('b1_news.announce', 'pt_br', 'anunciar'), ('b1_news.announce', 'es', 'anunciar'),
	('b1_news.claim', 'en', 'claim'), ('b1_news.claim', 'pt_br', 'afirmar'), ('b1_news.claim', 'es', 'afirmar'),
	('b1_news.deny', 'en', 'deny'), ('b1_news.deny', 'pt_br', 'negar'), ('b1_news.deny', 'es', 'negar'),
	('b1_news.confirm', 'en', 'confirm'), ('b1_news.confirm', 'pt_br', 'confirmar'), ('b1_news.confirm', 'es', 'confirmar');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b1_emotions', 'B1', 40, NULL, 510);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b1_emotions', 'en', 'Emotions'), ('b1_emotions', 'pt_br', 'Emoções'), ('b1_emotions', 'es', 'Emociones');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b1_emotions.mix', 'b1_emotions', 1, 'word'),
	('b1_emotions.bonds', 'b1_emotions', 2, 'word'),
	('b1_emotions.verbs', 'b1_emotions', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b1_emotions.mix', 'en', 'Mixed feelings', 'Feelings that are more specific.'),
	('b1_emotions.mix', 'pt_br', 'Sentimentos mistos', 'Sentimentos mais específicos.'),
	('b1_emotions.mix', 'es', 'Sentimientos mixtos', 'Sentimientos más específicos.'),
	('b1_emotions.bonds', 'en', 'Between people', 'Feelings about other people.'),
	('b1_emotions.bonds', 'pt_br', 'Entre pessoas', 'Sentimentos sobre outras pessoas.'),
	('b1_emotions.bonds', 'es', 'Entre personas', 'Sentimientos sobre otras personas.'),
	('b1_emotions.verbs', 'en', 'Saying it', 'Verbs for talking about feelings.'),
	('b1_emotions.verbs', 'pt_br', 'Dizer', 'Verbos para falar de sentimentos.'),
	('b1_emotions.verbs', 'es', 'Decirlo', 'Verbos para hablar de sentimientos.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b1_emotions.anxious', 'b1_emotions.mix', 1),
	('b1_emotions.relieved', 'b1_emotions.mix', 2),
	('b1_emotions.disappointed', 'b1_emotions.mix', 3),
	('b1_emotions.proud', 'b1_emotions.mix', 4),
	('b1_emotions.grateful', 'b1_emotions.bonds', 1),
	('b1_emotions.jealous', 'b1_emotions.bonds', 2),
	('b1_emotions.confident', 'b1_emotions.bonds', 3),
	('b1_emotions.lonely', 'b1_emotions.bonds', 4),
	('b1_emotions.admit', 'b1_emotions.verbs', 1),
	('b1_emotions.regret', 'b1_emotions.verbs', 2),
	('b1_emotions.appreciate', 'b1_emotions.verbs', 3),
	('b1_emotions.confess', 'b1_emotions.verbs', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b1_emotions.anxious', 'en', 'anxious'), ('b1_emotions.anxious', 'pt_br', 'ansioso'), ('b1_emotions.anxious', 'es', 'ansioso'),
	('b1_emotions.relieved', 'en', 'relieved'), ('b1_emotions.relieved', 'pt_br', 'aliviado'), ('b1_emotions.relieved', 'es', 'aliviado'),
	('b1_emotions.disappointed', 'en', 'disappointed'), ('b1_emotions.disappointed', 'pt_br', 'decepcionado'), ('b1_emotions.disappointed', 'es', 'decepcionado'),
	('b1_emotions.proud', 'en', 'proud'), ('b1_emotions.proud', 'pt_br', 'orgulhoso'), ('b1_emotions.proud', 'es', 'orgulloso'),
	('b1_emotions.grateful', 'en', 'grateful'), ('b1_emotions.grateful', 'pt_br', 'grato'), ('b1_emotions.grateful', 'es', 'agradecido'),
	('b1_emotions.jealous', 'en', 'jealous'), ('b1_emotions.jealous', 'pt_br', 'ciumento'), ('b1_emotions.jealous', 'es', 'celoso'),
	('b1_emotions.confident', 'en', 'confident'), ('b1_emotions.confident', 'pt_br', 'confiante'), ('b1_emotions.confident', 'es', 'seguro'),
	('b1_emotions.lonely', 'en', 'lonely'), ('b1_emotions.lonely', 'pt_br', 'solitário'), ('b1_emotions.lonely', 'es', 'solo'),
	('b1_emotions.admit', 'en', 'admit'), ('b1_emotions.admit', 'pt_br', 'admitir'), ('b1_emotions.admit', 'es', 'admitir'),
	('b1_emotions.regret', 'en', 'regret'), ('b1_emotions.regret', 'pt_br', 'arrepender'), ('b1_emotions.regret', 'es', 'arrepentir'),
	('b1_emotions.appreciate', 'en', 'appreciate'), ('b1_emotions.appreciate', 'pt_br', 'valorizar'), ('b1_emotions.appreciate', 'es', 'apreciar'),
	('b1_emotions.confess', 'en', 'confess'), ('b1_emotions.confess', 'pt_br', 'confessar'), ('b1_emotions.confess', 'es', 'confesar');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b1_trouble', 'B1', 40, NULL, 520);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b1_trouble', 'en', 'Travel Trouble'), ('b1_trouble', 'pt_br', 'Imprevistos'), ('b1_trouble', 'es', 'Imprevistos');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b1_trouble.trip', 'b1_trouble', 1, 'word'),
	('b1_trouble.desk', 'b1_trouble', 2, 'word'),
	('b1_trouble.talk', 'b1_trouble', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b1_trouble.trip', 'en', 'Changes', 'When a trip changes.'),
	('b1_trouble.trip', 'pt_br', 'Mudanças', 'Quando a viagem muda.'),
	('b1_trouble.trip', 'es', 'Cambios', 'Cuando el viaje cambia.'),
	('b1_trouble.desk', 'en', 'At the airport', 'Places and things at an airport.'),
	('b1_trouble.desk', 'pt_br', 'No aeroporto', 'Lugares e coisas no aeroporto.'),
	('b1_trouble.desk', 'es', 'En el aeropuerto', 'Lugares y cosas en el aeropuerto.'),
	('b1_trouble.talk', 'en', 'At the counter', 'What you say when something is wrong.'),
	('b1_trouble.talk', 'pt_br', 'No balcão', 'O que você diz quando algo dá errado.'),
	('b1_trouble.talk', 'es', 'En el mostrador', 'Lo que dices cuando algo sale mal.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b1_trouble.delay', 'b1_trouble.trip', 1),
	('b1_trouble.cancel', 'b1_trouble.trip', 2),
	('b1_trouble.refund', 'b1_trouble.trip', 3),
	('b1_trouble.queue', 'b1_trouble.trip', 4),
	('b1_trouble.luggage', 'b1_trouble.desk', 1),
	('b1_trouble.customs', 'b1_trouble.desk', 2),
	('b1_trouble.gate', 'b1_trouble.desk', 3),
	('b1_trouble.boarding', 'b1_trouble.desk', 4),
	('b1_trouble.complain', 'b1_trouble.talk', 1),
	('b1_trouble.explain', 'b1_trouble.talk', 2),
	('b1_trouble.request', 'b1_trouble.talk', 3),
	('b1_trouble.insist', 'b1_trouble.talk', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b1_trouble.delay', 'en', 'delay'), ('b1_trouble.delay', 'pt_br', 'atraso'), ('b1_trouble.delay', 'es', 'retraso'),
	('b1_trouble.cancel', 'en', 'cancellation'), ('b1_trouble.cancel', 'pt_br', 'cancelamento'), ('b1_trouble.cancel', 'es', 'cancelación'),
	('b1_trouble.refund', 'en', 'refund'), ('b1_trouble.refund', 'pt_br', 'reembolso'), ('b1_trouble.refund', 'es', 'reembolso'),
	('b1_trouble.queue', 'en', 'queue'), ('b1_trouble.queue', 'pt_br', 'fila'), ('b1_trouble.queue', 'es', 'cola'),
	('b1_trouble.luggage', 'en', 'luggage'), ('b1_trouble.luggage', 'pt_br', 'bagagem'), ('b1_trouble.luggage', 'es', 'equipaje'),
	('b1_trouble.customs', 'en', 'customs'), ('b1_trouble.customs', 'pt_br', 'alfândega'), ('b1_trouble.customs', 'es', 'aduana'),
	('b1_trouble.gate', 'en', 'gate'), ('b1_trouble.gate', 'pt_br', 'portão'), ('b1_trouble.gate', 'es', 'puerta'),
	('b1_trouble.boarding', 'en', 'boarding'), ('b1_trouble.boarding', 'pt_br', 'embarque'), ('b1_trouble.boarding', 'es', 'embarque'),
	('b1_trouble.complain', 'en', 'complain'), ('b1_trouble.complain', 'pt_br', 'reclamar'), ('b1_trouble.complain', 'es', 'reclamar'),
	('b1_trouble.explain', 'en', 'explain'), ('b1_trouble.explain', 'pt_br', 'explicar'), ('b1_trouble.explain', 'es', 'explicar'),
	('b1_trouble.request', 'en', 'request'), ('b1_trouble.request', 'pt_br', 'pedir'), ('b1_trouble.request', 'es', 'solicitar'),
	('b1_trouble.insist', 'en', 'insist'), ('b1_trouble.insist', 'pt_br', 'insistir'), ('b1_trouble.insist', 'es', 'insistir');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b1_environment', 'B1', 40, NULL, 530);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b1_environment', 'en', 'The Environment'), ('b1_environment', 'pt_br', 'O Ambiente'), ('b1_environment', 'es', 'El Medio Ambiente');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b1_environment.issues', 'b1_environment', 1, 'word'),
	('b1_environment.things', 'b1_environment', 2, 'word'),
	('b1_environment.verbs', 'b1_environment', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b1_environment.issues', 'en', 'Issues', 'Big environmental words.'),
	('b1_environment.issues', 'pt_br', 'Temas', 'Palavras grandes do ambiente.'),
	('b1_environment.issues', 'es', 'Temas', 'Palabras grandes del ambiente.'),
	('b1_environment.things', 'en', 'Things', 'Objects in the conversation.'),
	('b1_environment.things', 'pt_br', 'Coisas', 'Objetos dessa conversa.'),
	('b1_environment.things', 'es', 'Cosas', 'Objetos de esa conversación.'),
	('b1_environment.verbs', 'en', 'What to do', 'Actions about the environment.'),
	('b1_environment.verbs', 'pt_br', 'O que fazer', 'Ações sobre o ambiente.'),
	('b1_environment.verbs', 'es', 'Qué hacer', 'Acciones sobre el ambiente.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b1_environment.recycle', 'b1_environment.issues', 1),
	('b1_environment.pollution', 'b1_environment.issues', 2),
	('b1_environment.climate', 'b1_environment.issues', 3),
	('b1_environment.waste', 'b1_environment.issues', 4),
	('b1_environment.plastic', 'b1_environment.things', 1),
	('b1_environment.bottle', 'b1_environment.things', 2),
	('b1_environment.energy', 'b1_environment.things', 3),
	('b1_environment.forest', 'b1_environment.things', 4),
	('b1_environment.reduce', 'b1_environment.verbs', 1),
	('b1_environment.reuse', 'b1_environment.verbs', 2),
	('b1_environment.protect', 'b1_environment.verbs', 3),
	('b1_environment.threaten', 'b1_environment.verbs', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b1_environment.recycle', 'en', 'recycle'), ('b1_environment.recycle', 'pt_br', 'reciclar'), ('b1_environment.recycle', 'es', 'reciclar'),
	('b1_environment.pollution', 'en', 'pollution'), ('b1_environment.pollution', 'pt_br', 'poluição'), ('b1_environment.pollution', 'es', 'contaminación'),
	('b1_environment.climate', 'en', 'climate'), ('b1_environment.climate', 'pt_br', 'clima'), ('b1_environment.climate', 'es', 'clima'),
	('b1_environment.waste', 'en', 'waste'), ('b1_environment.waste', 'pt_br', 'lixo'), ('b1_environment.waste', 'es', 'residuo'),
	('b1_environment.plastic', 'en', 'plastic'), ('b1_environment.plastic', 'pt_br', 'plástico'), ('b1_environment.plastic', 'es', 'plástico'),
	('b1_environment.bottle', 'en', 'bottle'), ('b1_environment.bottle', 'pt_br', 'garrafa'), ('b1_environment.bottle', 'es', 'botella'),
	('b1_environment.energy', 'en', 'energy'), ('b1_environment.energy', 'pt_br', 'energia'), ('b1_environment.energy', 'es', 'energía'),
	('b1_environment.forest', 'en', 'forest'), ('b1_environment.forest', 'pt_br', 'floresta'), ('b1_environment.forest', 'es', 'bosque'),
	('b1_environment.reduce', 'en', 'reduce'), ('b1_environment.reduce', 'pt_br', 'reduzir'), ('b1_environment.reduce', 'es', 'reducir'),
	('b1_environment.reuse', 'en', 'reuse'), ('b1_environment.reuse', 'pt_br', 'reutilizar'), ('b1_environment.reuse', 'es', 'reutilizar'),
	('b1_environment.protect', 'en', 'protect'), ('b1_environment.protect', 'pt_br', 'proteger'), ('b1_environment.protect', 'es', 'proteger'),
	('b1_environment.threaten', 'en', 'threaten'), ('b1_environment.threaten', 'pt_br', 'ameaçar'), ('b1_environment.threaten', 'es', 'amenazar');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b1_people', 'B1', 40, NULL, 540);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b1_people', 'en', 'People'), ('b1_people', 'pt_br', 'Pessoas'), ('b1_people', 'es', 'Personas');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b1_people.bonds', 'b1_people', 1, 'word'),
	('b1_people.tense', 'b1_people', 2, 'word'),
	('b1_people.verbs', 'b1_people', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b1_people.bonds', 'en', 'Bonds', 'Words for how people treat each other.'),
	('b1_people.bonds', 'pt_br', 'Laços', 'Palavras de como as pessoas se tratam.'),
	('b1_people.bonds', 'es', 'Vínculos', 'Palabras de cómo se trata la gente.'),
	('b1_people.tense', 'en', 'Tension', 'When a relationship is tense.'),
	('b1_people.tense', 'pt_br', 'Tensão', 'Quando a relação fica tensa.'),
	('b1_people.tense', 'es', 'Tensión', 'Cuando la relación se tensa.'),
	('b1_people.verbs', 'en', 'Getting along', 'More relationship words.'),
	('b1_people.verbs', 'pt_br', 'Conviver', 'Mais palavras de relação.'),
	('b1_people.verbs', 'es', 'Convivir', 'Más palabras de relación.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b1_people.trust', 'b1_people.bonds', 1),
	('b1_people.respect', 'b1_people.bonds', 2),
	('b1_people.apology', 'b1_people.bonds', 3),
	('b1_people.advice', 'b1_people.bonds', 4),
	('b1_people.argument', 'b1_people.tense', 1),
	('b1_people.blame', 'b1_people.tense', 2),
	('b1_people.forgive', 'b1_people.tense', 3),
	('b1_people.depend', 'b1_people.tense', 4),
	('b1_people.introduce', 'b1_people.verbs', 1),
	('b1_people.support', 'b1_people.verbs', 2),
	('b1_people.loyalty', 'b1_people.verbs', 3),
	('b1_people.boundary', 'b1_people.verbs', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b1_people.trust', 'en', 'trust'), ('b1_people.trust', 'pt_br', 'confiança'), ('b1_people.trust', 'es', 'confianza'),
	('b1_people.respect', 'en', 'respect'), ('b1_people.respect', 'pt_br', 'respeito'), ('b1_people.respect', 'es', 'respeto'),
	('b1_people.apology', 'en', 'apology'), ('b1_people.apology', 'pt_br', 'desculpa'), ('b1_people.apology', 'es', 'disculpa'),
	('b1_people.advice', 'en', 'advice'), ('b1_people.advice', 'pt_br', 'conselho'), ('b1_people.advice', 'es', 'consejo'),
	('b1_people.argument', 'en', 'argument'), ('b1_people.argument', 'pt_br', 'discussão'), ('b1_people.argument', 'es', 'discusión'),
	('b1_people.blame', 'en', 'blame'), ('b1_people.blame', 'pt_br', 'culpa'), ('b1_people.blame', 'es', 'culpa'),
	('b1_people.forgive', 'en', 'forgive'), ('b1_people.forgive', 'pt_br', 'perdoar'), ('b1_people.forgive', 'es', 'perdonar'),
	('b1_people.depend', 'en', 'depend'), ('b1_people.depend', 'pt_br', 'depender'), ('b1_people.depend', 'es', 'depender'),
	('b1_people.introduce', 'en', 'introduce'), ('b1_people.introduce', 'pt_br', 'apresentar'), ('b1_people.introduce', 'es', 'presentar'),
	('b1_people.support', 'en', 'support'), ('b1_people.support', 'pt_br', 'apoiar'), ('b1_people.support', 'es', 'apoyar'),
	('b1_people.loyalty', 'en', 'loyalty'), ('b1_people.loyalty', 'pt_br', 'lealdade'), ('b1_people.loyalty', 'es', 'lealtad'),
	('b1_people.boundary', 'en', 'boundary'), ('b1_people.boundary', 'pt_br', 'limite'), ('b1_people.boundary', 'es', 'límite');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b1_study', 'B1', 40, NULL, 550);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b1_study', 'en', 'Studying'), ('b1_study', 'pt_br', 'Estudos'), ('b1_study', 'es', 'Estudios');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b1_study.work', 'b1_study', 1, 'word'),
	('b1_study.verbs', 'b1_study', 2, 'word'),
	('b1_study.state', 'b1_study', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b1_study.work', 'en', 'The work', 'Pieces of a study task.'),
	('b1_study.work', 'pt_br', 'O trabalho', 'Partes de uma tarefa de estudo.'),
	('b1_study.work', 'es', 'El trabajo', 'Partes de una tarea de estudio.'),
	('b1_study.verbs', 'en', 'Studying', 'What you do with the material.'),
	('b1_study.verbs', 'pt_br', 'Estudar', 'O que você faz com o material.'),
	('b1_study.verbs', 'es', 'Estudiar', 'Lo que haces con el material.'),
	('b1_study.state', 'en', 'Focus', 'How the studying goes.'),
	('b1_study.state', 'pt_br', 'Foco', 'Como o estudo anda.'),
	('b1_study.state', 'es', 'Enfoque', 'Cómo va el estudio.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b1_study.research', 'b1_study.work', 1),
	('b1_study.essay', 'b1_study.work', 2),
	('b1_study.source', 'b1_study.work', 3),
	('b1_study.deadline', 'b1_study.work', 4),
	('b1_study.review', 'b1_study.verbs', 1),
	('b1_study.revise', 'b1_study.verbs', 2),
	('b1_study.memorize', 'b1_study.verbs', 3),
	('b1_study.understand', 'b1_study.verbs', 4),
	('b1_study.focus', 'b1_study.state', 1),
	('b1_study.distract', 'b1_study.state', 2),
	('b1_study.improve', 'b1_study.state', 3),
	('b1_study.struggle', 'b1_study.state', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b1_study.research', 'en', 'research'), ('b1_study.research', 'pt_br', 'pesquisa'), ('b1_study.research', 'es', 'investigación'),
	('b1_study.essay', 'en', 'essay'), ('b1_study.essay', 'pt_br', 'redação'), ('b1_study.essay', 'es', 'redacción'),
	('b1_study.source', 'en', 'source'), ('b1_study.source', 'pt_br', 'fonte'), ('b1_study.source', 'es', 'fuente'),
	('b1_study.deadline', 'en', 'deadline'), ('b1_study.deadline', 'pt_br', 'prazo'), ('b1_study.deadline', 'es', 'plazo'),
	('b1_study.review', 'en', 'review'), ('b1_study.review', 'pt_br', 'revisar'), ('b1_study.review', 'es', 'revisar'),
	('b1_study.revise', 'en', 'revise'), ('b1_study.revise', 'pt_br', 'reescrever'), ('b1_study.revise', 'es', 'reescribir'),
	('b1_study.memorize', 'en', 'memorize'), ('b1_study.memorize', 'pt_br', 'memorizar'), ('b1_study.memorize', 'es', 'memorizar'),
	('b1_study.understand', 'en', 'understand'), ('b1_study.understand', 'pt_br', 'entender'), ('b1_study.understand', 'es', 'entender'),
	('b1_study.focus', 'en', 'focus'), ('b1_study.focus', 'pt_br', 'foco'), ('b1_study.focus', 'es', 'enfoque'),
	('b1_study.distract', 'en', 'distract'), ('b1_study.distract', 'pt_br', 'distrair'), ('b1_study.distract', 'es', 'distraer'),
	('b1_study.improve', 'en', 'improve'), ('b1_study.improve', 'pt_br', 'melhorar'), ('b1_study.improve', 'es', 'mejorar'),
	('b1_study.struggle', 'en', 'struggle'), ('b1_study.struggle', 'pt_br', 'dificuldade'), ('b1_study.struggle', 'es', 'dificultad');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b2_nuance', 'B2', 40, NULL, 560);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b2_nuance', 'en', 'Nuance'), ('b2_nuance', 'pt_br', 'Nuance'), ('b2_nuance', 'es', 'Matiz');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b2_nuance.links', 'b2_nuance', 1, 'word'),
	('b2_nuance.verbs', 'b2_nuance', 2, 'word'),
	('b2_nuance.degree', 'b2_nuance', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b2_nuance.links', 'en', 'Linking', 'Words that join contrasting ideas.'),
	('b2_nuance.links', 'pt_br', 'Ligação', 'Palavras que ligam ideias contrastantes.'),
	('b2_nuance.links', 'es', 'Enlace', 'Palabras que unen ideas contrastadas.'),
	('b2_nuance.verbs', 'en', 'Implying', 'Verbs for careful claims.'),
	('b2_nuance.verbs', 'pt_br', 'Sugerir', 'Verbos para afirmações cuidadosas.'),
	('b2_nuance.verbs', 'es', 'Sugerir', 'Verbos para afirmaciones cuidadosas.'),
	('b2_nuance.degree', 'en', 'Degree', 'Words that soften a statement.'),
	('b2_nuance.degree', 'pt_br', 'Grau', 'Palavras que suavizam uma frase.'),
	('b2_nuance.degree', 'es', 'Grado', 'Palabras que suavizan una frase.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b2_nuance.although', 'b2_nuance.links', 1),
	('b2_nuance.however', 'b2_nuance.links', 2),
	('b2_nuance.despite', 'b2_nuance.links', 3),
	('b2_nuance.whereas', 'b2_nuance.links', 4),
	('b2_nuance.tend', 'b2_nuance.verbs', 1),
	('b2_nuance.imply', 'b2_nuance.verbs', 2),
	('b2_nuance.assume', 'b2_nuance.verbs', 3),
	('b2_nuance.claim', 'b2_nuance.verbs', 4),
	('b2_nuance.rather', 'b2_nuance.degree', 1),
	('b2_nuance.quite', 'b2_nuance.degree', 2),
	('b2_nuance.fairly', 'b2_nuance.degree', 3),
	('b2_nuance.slightly', 'b2_nuance.degree', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b2_nuance.although', 'en', 'although'), ('b2_nuance.although', 'pt_br', 'embora'), ('b2_nuance.although', 'es', 'aunque'),
	('b2_nuance.however', 'en', 'however'), ('b2_nuance.however', 'pt_br', 'porém'), ('b2_nuance.however', 'es', 'sin embargo'),
	('b2_nuance.despite', 'en', 'despite'), ('b2_nuance.despite', 'pt_br', 'apesar'), ('b2_nuance.despite', 'es', 'a pesar'),
	('b2_nuance.whereas', 'en', 'whereas'), ('b2_nuance.whereas', 'pt_br', 'enquanto'), ('b2_nuance.whereas', 'es', 'mientras'),
	('b2_nuance.tend', 'en', 'tend'), ('b2_nuance.tend', 'pt_br', 'tender'), ('b2_nuance.tend', 'es', 'tender'),
	('b2_nuance.imply', 'en', 'imply'), ('b2_nuance.imply', 'pt_br', 'insinuar'), ('b2_nuance.imply', 'es', 'insinuar'),
	('b2_nuance.assume', 'en', 'assume'), ('b2_nuance.assume', 'pt_br', 'supor'), ('b2_nuance.assume', 'es', 'suponer'),
	('b2_nuance.claim', 'en', 'claim'), ('b2_nuance.claim', 'pt_br', 'afirmar'), ('b2_nuance.claim', 'es', 'afirmar'),
	('b2_nuance.rather', 'en', 'rather'), ('b2_nuance.rather', 'pt_br', 'um tanto'), ('b2_nuance.rather', 'es', 'algo'),
	('b2_nuance.quite', 'en', 'quite'), ('b2_nuance.quite', 'pt_br', 'bastante'), ('b2_nuance.quite', 'es', 'bastante'),
	('b2_nuance.fairly', 'en', 'fairly'), ('b2_nuance.fairly', 'pt_br', 'razoavelmente'), ('b2_nuance.fairly', 'es', 'relativamente'),
	('b2_nuance.slightly', 'en', 'slightly'), ('b2_nuance.slightly', 'pt_br', 'levemente'), ('b2_nuance.slightly', 'es', 'ligeramente');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b2_argument', 'B2', 40, NULL, 570);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b2_argument', 'en', 'An Argument'), ('b2_argument', 'pt_br', 'Um Argumento'), ('b2_argument', 'es', 'Un Argumento');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b2_argument.parts', 'b2_argument', 1, 'word'),
	('b2_argument.flaws', 'b2_argument', 2, 'word'),
	('b2_argument.links', 'b2_argument', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b2_argument.parts', 'en', 'Parts', 'Pieces of a reasoned argument.'),
	('b2_argument.parts', 'pt_br', 'Partes', 'Partes de um argumento.'),
	('b2_argument.parts', 'es', 'Partes', 'Partes de un argumento.'),
	('b2_argument.flaws', 'en', 'Flaws', 'Weak spots in reasoning.'),
	('b2_argument.flaws', 'pt_br', 'Falhas', 'Pontos fracos do raciocínio.'),
	('b2_argument.flaws', 'es', 'Fallos', 'Puntos débiles del razonamiento.'),
	('b2_argument.links', 'en', 'Therefore', 'Words that show a result or a contrast.'),
	('b2_argument.links', 'pt_br', 'Portanto', 'Palavras de resultado ou contraste.'),
	('b2_argument.links', 'es', 'Por lo tanto', 'Palabras de resultado o contraste.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b2_argument.claim', 'b2_argument.parts', 1),
	('b2_argument.evidence', 'b2_argument.parts', 2),
	('b2_argument.premise', 'b2_argument.parts', 3),
	('b2_argument.conclusion', 'b2_argument.parts', 4),
	('b2_argument.bias', 'b2_argument.flaws', 1),
	('b2_argument.assumption', 'b2_argument.flaws', 2),
	('b2_argument.fallacy', 'b2_argument.flaws', 3),
	('b2_argument.exception', 'b2_argument.flaws', 4),
	('b2_argument.therefore', 'b2_argument.links', 1),
	('b2_argument.nevertheless', 'b2_argument.links', 2),
	('b2_argument.consequently', 'b2_argument.links', 3),
	('b2_argument.meanwhile', 'b2_argument.links', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b2_argument.claim', 'en', 'claim'), ('b2_argument.claim', 'pt_br', 'afirmação'), ('b2_argument.claim', 'es', 'afirmación'),
	('b2_argument.evidence', 'en', 'evidence'), ('b2_argument.evidence', 'pt_br', 'evidência'), ('b2_argument.evidence', 'es', 'evidencia'),
	('b2_argument.premise', 'en', 'premise'), ('b2_argument.premise', 'pt_br', 'premissa'), ('b2_argument.premise', 'es', 'premisa'),
	('b2_argument.conclusion', 'en', 'conclusion'), ('b2_argument.conclusion', 'pt_br', 'conclusão'), ('b2_argument.conclusion', 'es', 'conclusión'),
	('b2_argument.bias', 'en', 'bias'), ('b2_argument.bias', 'pt_br', 'viés'), ('b2_argument.bias', 'es', 'sesgo'),
	('b2_argument.assumption', 'en', 'assumption'), ('b2_argument.assumption', 'pt_br', 'suposição'), ('b2_argument.assumption', 'es', 'suposición'),
	('b2_argument.fallacy', 'en', 'fallacy'), ('b2_argument.fallacy', 'pt_br', 'falácia'), ('b2_argument.fallacy', 'es', 'falacia'),
	('b2_argument.exception', 'en', 'exception'), ('b2_argument.exception', 'pt_br', 'exceção'), ('b2_argument.exception', 'es', 'excepción'),
	('b2_argument.therefore', 'en', 'therefore'), ('b2_argument.therefore', 'pt_br', 'portanto'), ('b2_argument.therefore', 'es', 'por lo tanto'),
	('b2_argument.nevertheless', 'en', 'nevertheless'), ('b2_argument.nevertheless', 'pt_br', 'contudo'), ('b2_argument.nevertheless', 'es', 'no obstante'),
	('b2_argument.consequently', 'en', 'consequently'), ('b2_argument.consequently', 'pt_br', 'consequentemente'), ('b2_argument.consequently', 'es', 'en consecuencia'),
	('b2_argument.meanwhile', 'en', 'meanwhile'), ('b2_argument.meanwhile', 'pt_br', 'enquanto isso'), ('b2_argument.meanwhile', 'es', 'mientras tanto');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b2_tone', 'B2', 40, NULL, 580);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b2_tone', 'en', 'Tone'), ('b2_tone', 'pt_br', 'Tom'), ('b2_tone', 'es', 'Tono');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b2_tone.styles', 'b2_tone', 1, 'word'),
	('b2_tone.habits', 'b2_tone', 2, 'word'),
	('b2_tone.moves', 'b2_tone', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b2_tone.styles', 'en', 'Styles', 'The tone of a sentence.'),
	('b2_tone.styles', 'pt_br', 'Estilos', 'O tom de uma frase.'),
	('b2_tone.styles', 'es', 'Estilos', 'El tono de una frase.'),
	('b2_tone.habits', 'en', 'Habits', 'How someone usually speaks.'),
	('b2_tone.habits', 'pt_br', 'Hábitos', 'Como alguém costuma falar.'),
	('b2_tone.habits', 'es', 'Hábitos', 'Cómo suele hablar alguien.'),
	('b2_tone.moves', 'en', 'Adjusting', 'Ways to change the force of a sentence.'),
	('b2_tone.moves', 'pt_br', 'Ajustar', 'Jeitos de mudar a força da frase.'),
	('b2_tone.moves', 'es', 'Ajustar', 'Maneras de cambiar la fuerza de la frase.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b2_tone.formal', 'b2_tone.styles', 1),
	('b2_tone.casual', 'b2_tone.styles', 2),
	('b2_tone.sarcastic', 'b2_tone.styles', 3),
	('b2_tone.sincere', 'b2_tone.styles', 4),
	('b2_tone.blunt', 'b2_tone.habits', 1),
	('b2_tone.polite', 'b2_tone.habits', 2),
	('b2_tone.vague', 'b2_tone.habits', 3),
	('b2_tone.precise', 'b2_tone.habits', 4),
	('b2_tone.soften', 'b2_tone.moves', 1),
	('b2_tone.emphasize', 'b2_tone.moves', 2),
	('b2_tone.understate', 'b2_tone.moves', 3),
	('b2_tone.overstate', 'b2_tone.moves', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b2_tone.formal', 'en', 'formal'), ('b2_tone.formal', 'pt_br', 'formal'), ('b2_tone.formal', 'es', 'formal'),
	('b2_tone.casual', 'en', 'casual'), ('b2_tone.casual', 'pt_br', 'casual'), ('b2_tone.casual', 'es', 'casual'),
	('b2_tone.sarcastic', 'en', 'sarcastic'), ('b2_tone.sarcastic', 'pt_br', 'sarcástico'), ('b2_tone.sarcastic', 'es', 'sarcástico'),
	('b2_tone.sincere', 'en', 'sincere'), ('b2_tone.sincere', 'pt_br', 'sincero'), ('b2_tone.sincere', 'es', 'sincero'),
	('b2_tone.blunt', 'en', 'blunt'), ('b2_tone.blunt', 'pt_br', 'direto'), ('b2_tone.blunt', 'es', 'directo'),
	('b2_tone.polite', 'en', 'polite'), ('b2_tone.polite', 'pt_br', 'educado'), ('b2_tone.polite', 'es', 'educado'),
	('b2_tone.vague', 'en', 'vague'), ('b2_tone.vague', 'pt_br', 'vago'), ('b2_tone.vague', 'es', 'vago'),
	('b2_tone.precise', 'en', 'precise'), ('b2_tone.precise', 'pt_br', 'preciso'), ('b2_tone.precise', 'es', 'preciso'),
	('b2_tone.soften', 'en', 'soften'), ('b2_tone.soften', 'pt_br', 'suavizar'), ('b2_tone.soften', 'es', 'suavizar'),
	('b2_tone.emphasize', 'en', 'emphasize'), ('b2_tone.emphasize', 'pt_br', 'enfatizar'), ('b2_tone.emphasize', 'es', 'enfatizar'),
	('b2_tone.understate', 'en', 'understate'), ('b2_tone.understate', 'pt_br', 'minimizar'), ('b2_tone.understate', 'es', 'minimizar'),
	('b2_tone.overstate', 'en', 'overstate'), ('b2_tone.overstate', 'pt_br', 'exagerar'), ('b2_tone.overstate', 'es', 'exagerar');

INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES
	('b2_phrases', 'B2', 40, NULL, 590);
INSERT INTO deck_texts (deck_id, language_code, title) VALUES
	('b2_phrases', 'en', 'Linking Phrases'), ('b2_phrases', 'pt_br', 'Conectivos'), ('b2_phrases', 'es', 'Conectores');
INSERT INTO categories (id, deck_id, sort_order, media) VALUES
	('b2_phrases.start', 'b2_phrases', 1, 'word'),
	('b2_phrases.result', 'b2_phrases', 2, 'word'),
	('b2_phrases.stance', 'b2_phrases', 3, 'word');
INSERT INTO category_texts (category_id, language_code, title, hint) VALUES
	('b2_phrases.start', 'en', 'Shifting', 'Phrases that change direction.'),
	('b2_phrases.start', 'pt_br', 'Mudar', 'Frases que mudam a direção.'),
	('b2_phrases.start', 'es', 'Cambiar', 'Frases que cambian la dirección.'),
	('b2_phrases.result', 'en', 'Result', 'Phrases that show a result.'),
	('b2_phrases.result', 'pt_br', 'Resultado', 'Frases que mostram um resultado.'),
	('b2_phrases.result', 'es', 'Resultado', 'Frases que muestran un resultado.'),
	('b2_phrases.stance', 'en', 'Stance', 'Phrases that show your stance.'),
	('b2_phrases.stance', 'pt_br', 'Posição', 'Frases que mostram a sua posição.'),
	('b2_phrases.stance', 'es', 'Postura', 'Frases que muestran tu postura.');
INSERT INTO cards (id, category_id, sort_order) VALUES
	('b2_phrases.meanwhile', 'b2_phrases.start', 1),
	('b2_phrases.besides', 'b2_phrases.start', 2),
	('b2_phrases.instead', 'b2_phrases.start', 3),
	('b2_phrases.otherwise', 'b2_phrases.start', 4),
	('b2_phrases.therefore', 'b2_phrases.result', 1),
	('b2_phrases.thus', 'b2_phrases.result', 2),
	('b2_phrases.hence', 'b2_phrases.result', 3),
	('b2_phrases.overall', 'b2_phrases.result', 4),
	('b2_phrases.admittedly', 'b2_phrases.stance', 1),
	('b2_phrases.arguably', 'b2_phrases.stance', 2),
	('b2_phrases.namely', 'b2_phrases.stance', 3),
	('b2_phrases.regardless', 'b2_phrases.stance', 4);
INSERT INTO card_texts (card_id, language_code, word) VALUES
	('b2_phrases.meanwhile', 'en', 'meanwhile'), ('b2_phrases.meanwhile', 'pt_br', 'enquanto isso'), ('b2_phrases.meanwhile', 'es', 'mientras tanto'),
	('b2_phrases.besides', 'en', 'besides'), ('b2_phrases.besides', 'pt_br', 'além disso'), ('b2_phrases.besides', 'es', 'además'),
	('b2_phrases.instead', 'en', 'instead'), ('b2_phrases.instead', 'pt_br', 'em vez disso'), ('b2_phrases.instead', 'es', 'en cambio'),
	('b2_phrases.otherwise', 'en', 'otherwise'), ('b2_phrases.otherwise', 'pt_br', 'caso contrário'), ('b2_phrases.otherwise', 'es', 'de lo contrario'),
	('b2_phrases.therefore', 'en', 'therefore'), ('b2_phrases.therefore', 'pt_br', 'portanto'), ('b2_phrases.therefore', 'es', 'por lo tanto'),
	('b2_phrases.thus', 'en', 'thus'), ('b2_phrases.thus', 'pt_br', 'assim'), ('b2_phrases.thus', 'es', 'así'),
	('b2_phrases.hence', 'en', 'hence'), ('b2_phrases.hence', 'pt_br', 'por isso'), ('b2_phrases.hence', 'es', 'por eso'),
	('b2_phrases.overall', 'en', 'overall'), ('b2_phrases.overall', 'pt_br', 'no geral'), ('b2_phrases.overall', 'es', 'en general'),
	('b2_phrases.admittedly', 'en', 'admittedly'), ('b2_phrases.admittedly', 'pt_br', 'é verdade que'), ('b2_phrases.admittedly', 'es', 'es cierto que'),
	('b2_phrases.arguably', 'en', 'arguably'), ('b2_phrases.arguably', 'pt_br', 'pode-se dizer'), ('b2_phrases.arguably', 'es', 'se puede decir'),
	('b2_phrases.namely', 'en', 'namely'), ('b2_phrases.namely', 'pt_br', 'isto é'), ('b2_phrases.namely', 'es', 'a saber'),
	('b2_phrases.regardless', 'en', 'regardless'), ('b2_phrases.regardless', 'pt_br', 'mesmo assim'), ('b2_phrases.regardless', 'es', 'aun así');

