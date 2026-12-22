# Gera data/sql/30_catalog.sql e a lista de ícones a ilustrar.
import json
from pathlib import Path

ROOT = Path(r"C:\Users\jucia\Documents\projects-local\loom")
SQL = ROOT / "data" / "sql" / "30_catalog.sql"
MANIFEST = ROOT / ".godot" / "icon_cards.json"

PROMPTS = {
    "apple": "a single red apple",
    "banana": "a single yellow banana",
    "orange": "a single orange fruit",
    "grape": "a small bunch of purple grapes",
    "shirt": "a single folded t-shirt",
    "shoe": "a single sneaker shoe",
    "hat": "a single sun hat",
    "dress": "a single simple dress",
    "sun": "a single shining sun",
    "rain": "a single rain cloud with falling rain",
    "cloud": "a single fluffy white cloud",
    "snow": "a single snowflake",
    "hand": "a single open human hand, palm forward",
    "eye": "a single human eye",
    "ear": "a single human ear",
    "foot": "a single human foot",
    "car": "a single small car, side view",
    "bus": "a single city bus, side view",
    "bicycle": "a single bicycle, side view",
    "train": "a single passenger train, side view",
    "bread": "a single loaf of bread",
    "cheese": "a single wedge of yellow cheese",
    "egg": "a single egg",
    "rice": "a single bowl of white rice",
    "tree": "a single leafy tree",
    "flower": "a single flower",
    "leaf": "a single green leaf",
    "stone": "a single smooth river stone",
    "book": "a single closed book",
    "pen": "a single ballpoint pen",
    "pencil": "a single wooden pencil",
    "bag": "a single backpack",
    "ball": "a single soccer ball",
    "racket": "a single tennis racket",
    "medal": "a single gold medal on a ribbon",
    "helmet": "a single sports helmet",
    "bridge": "a single stone bridge",
    "tower": "a single clock tower",
    "street": "a single quiet city street",
    "bench": "a single park bench",
    "laptop": "a single open laptop",
    "phone": "a single smartphone",
    "clock": "a single round alarm clock",
    "key": "a single house key",
    "guitar": "a single acoustic guitar",
    "piano": "a single upright piano",
    "drum": "a single drum",
    "microphone": "a single microphone",
}


def q(text):
    return text.replace("'", "''")


def deck(deck_id, level, titles, categories):
    return (deck_id, level, titles, categories)


def cat(slug, media, titles, hints, words):
    return (slug, media, titles, hints, words)


def w(slug, en, pt, es):
    return (slug, en, pt, es)


T = lambda en, pt, es: (en, pt, es)

DECKS = [
    deck("a1_fruit", "A1", T("Fruits", "Frutas", "Frutas"), [
        cat("things", "icon", T("Fruits", "Frutas", "Frutas"), T("Names of common fruits.", "Nomes de frutas comuns.", "Nombres de frutas comunes."), [
            w("apple", "apple", "maçã", "manzana"), w("banana", "banana", "banana", "plátano"),
            w("orange", "orange", "laranja", "naranja"), w("grape", "grape", "uva", "uva"),
        ]),
        cat("colors", "word", T("Colors", "Cores", "Colores"), T("Colors you see on fruit.", "Cores que você vê na fruta.", "Colores que ves en la fruta."), [
            w("red", "red", "vermelho", "rojo"), w("yellow", "yellow", "amarelo", "amarillo"),
            w("green", "green", "verde", "verde"), w("purple", "purple", "roxo", "morado"),
        ]),
        cat("taste", "word", T("Taste", "Sabor", "Sabor"), T("Words for how fruit tastes.", "Palavras para o sabor da fruta.", "Palabras para el sabor de la fruta."), [
            w("sweet", "sweet", "doce", "dulce"), w("sour", "sour", "azedo", "ácido"),
            w("juicy", "juicy", "suculento", "jugoso"), w("ripe", "ripe", "maduro", "maduro"),
        ]),
    ]),
    deck("a1_clothes", "A1", T("Clothes", "Roupas", "Ropa"), [
        cat("pieces", "icon", T("Clothes", "Roupas", "Ropa"), T("Pieces of clothing you can point at.", "Peças de roupa que dá para apontar.", "Prendas de ropa que puedes señalar."), [
            w("shirt", "shirt", "camisa", "camisa"), w("shoe", "shoe", "sapato", "zapato"),
            w("hat", "hat", "chapéu", "sombrero"), w("dress", "dress", "vestido", "vestido"),
        ]),
        cat("more", "word", T("More clothes", "Mais roupas", "Más ropa"), T("More things you wear.", "Mais coisas que você veste.", "Más cosas que te pones."), [
            w("sock", "sock", "meia", "calcetín"), w("coat", "coat", "casaco", "abrigo"),
            w("pants", "pants", "calça", "pantalón"), w("scarf", "scarf", "cachecol", "bufanda"),
        ]),
        cat("actions", "word", T("Using them", "Usar", "Usarlas"), T("What you do with clothes.", "O que você faz com a roupa.", "Lo que haces con la ropa."), [
            w("wear", "wear", "vestir", "poner"), w("wash", "wash", "lavar", "lavar"),
            w("fold", "fold", "dobrar", "doblar"), w("size", "size", "tamanho", "talla"),
        ]),
    ]),
    deck("a1_weather", "A1", T("Weather", "Clima", "Clima"), [
        cat("sky", "icon", T("Sky", "Céu", "Cielo"), T("What you see in the sky.", "O que você vê no céu.", "Lo que ves en el cielo."), [
            w("sun", "sun", "sol", "sol"), w("rain", "rain", "chuva", "lluvia"),
            w("cloud", "cloud", "nuvem", "nube"), w("snow", "snow", "neve", "nieve"),
        ]),
        cat("feel", "word", T("How it feels", "Sensação", "Sensación"), T("How the weather feels.", "Como o clima é sentido.", "Cómo se siente el clima."), [
            w("hot", "hot", "quente", "caliente"), w("cold", "cold", "frio", "frío"),
            w("wind", "wind", "vento", "viento"), w("storm", "storm", "tempestade", "tormenta"),
        ]),
        cat("words", "word", T("Weather words", "Palavras", "Palabras"), T("Useful words about the weather.", "Palavras úteis sobre o clima.", "Palabras útiles sobre el clima."), [
            w("sky", "sky", "céu", "cielo"), w("season", "season", "estação", "estación"),
            w("rainbow", "rainbow", "arco-íris", "arcoíris"), w("umbrella", "umbrella", "guarda-chuva", "paraguas"),
        ]),
    ]),
    deck("a1_body", "A1", T("The Body", "O Corpo", "El Cuerpo"), [
        cat("parts", "icon", T("Body", "Corpo", "Cuerpo"), T("Parts of the body you can see.", "Partes do corpo que você vê.", "Partes del cuerpo que ves."), [
            w("hand", "hand", "mão", "mano"), w("eye", "eye", "olho", "ojo"),
            w("ear", "ear", "orelha", "oreja"), w("foot", "foot", "pé", "pie"),
        ]),
        cat("face", "word", T("Head", "Cabeça", "Cabeza"), T("The head and what is on it.", "A cabeça e o que está nela.", "La cabeza y lo que hay en ella."), [
            w("head", "head", "cabeça", "cabeza"), w("mouth", "mouth", "boca", "boca"),
            w("nose", "nose", "nariz", "nariz"), w("arm", "arm", "braço", "brazo"),
        ]),
        cat("more", "word", T("More parts", "Mais partes", "Más partes"), T("More body words.", "Mais palavras do corpo.", "Más palabras del cuerpo."), [
            w("hair", "hair", "cabelo", "pelo"), w("tooth", "tooth", "dente", "diente"),
            w("finger", "finger", "dedo", "dedo"), w("knee", "knee", "joelho", "rodilla"),
        ]),
    ]),
    deck("a1_transport", "A1", T("Transport", "Transporte", "Transporte"), [
        cat("rides", "icon", T("Vehicles", "Veículos", "Vehículos"), T("Ways to get around.", "Jeitos de se deslocar.", "Maneras de moverse."), [
            w("car", "car", "carro", "coche"), w("bus", "bus", "ônibus", "autobús"),
            w("bicycle", "bicycle", "bicicleta", "bicicleta"), w("train", "train", "trem", "tren"),
        ]),
        cat("place", "word", T("On the way", "No caminho", "En el camino"), T("Words you meet while traveling in the city.", "Palavras do caminho na cidade.", "Palabras del camino en la ciudad."), [
            w("ticket", "ticket", "bilhete", "billete"), w("station", "station", "estação", "estación"),
            w("driver", "driver", "motorista", "conductor"), w("road", "road", "estrada", "carretera"),
        ]),
        cat("pace", "word", T("Pace", "Ritmo", "Ritmo"), T("How the trip goes.", "Como a viagem anda.", "Cómo va el viaje."), [
            w("fast", "fast", "rápido", "rápido"), w("slow", "slow", "devagar", "lento"),
            w("late", "late", "atrasado", "tarde"), w("stop", "stop", "parada", "parada"),
        ]),
    ]),
    deck("a2_market", "A2", T("At the Market", "No Mercado", "En el Mercado"), [
        cat("food", "icon", T("Food", "Comida", "Comida"), T("Food you can buy.", "Comida que você compra.", "Comida que compras."), [
            w("bread", "bread", "pão", "pan"), w("cheese", "cheese", "queijo", "queso"),
            w("egg", "egg", "ovo", "huevo"), w("rice", "rice", "arroz", "arroz"),
        ]),
        cat("stall", "word", T("The stall", "A banca", "El puesto"), T("Things around the stall.", "Coisas em volta da banca.", "Cosas alrededor del puesto."), [
            w("price", "price", "preço", "precio"), w("bag", "bag", "sacola", "bolsa"),
            w("list", "list", "lista", "lista"), w("scale", "scale", "balança", "báscula"),
        ]),
        cat("words", "word", T("Choosing", "Escolha", "Elegir"), T("Words for choosing what to buy.", "Palavras para escolher a compra.", "Palabras para elegir la compra."), [
            w("fresh", "fresh", "fresco", "fresco"), w("cheap", "cheap", "barato", "barato"),
            w("heavy", "heavy", "pesado", "pesado"), w("full", "full", "cheio", "lleno"),
        ]),
    ]),
    deck("a2_garden", "A2", T("The Garden", "O Jardim", "El Jardín"), [
        cat("nature", "icon", T("In the garden", "No jardim", "En el jardín"), T("Things growing or sitting outside.", "Coisas que crescem ou ficam lá fora.", "Cosas que crecen o están afuera."), [
            w("tree", "tree", "árvore", "árbol"), w("flower", "flower", "flor", "flor"),
            w("leaf", "leaf", "folha", "hoja"), w("stone", "stone", "pedra", "piedra"),
        ]),
        cat("work", "word", T("Gardening", "Cuidar", "Cuidar"), T("What you do in a garden.", "O que você faz no jardim.", "Lo que haces en un jardín."), [
            w("plant", "plant", "planta", "planta"), w("water", "water", "água", "agua"),
            w("seed", "seed", "semente", "semilla"), w("soil", "soil", "terra", "tierra"),
        ]),
        cat("place", "word", T("Around", "Em volta", "Alrededor"), T("The space around the plants.", "O espaço em volta das plantas.", "El espacio alrededor de las plantas."), [
            w("shade", "shade", "sombra", "sombra"), w("path", "path", "caminho", "camino"),
            w("grass", "grass", "grama", "césped"), w("pot", "pot", "vaso", "maceta"),
        ]),
    ]),
    deck("a2_school", "A2", T("At School", "Na Escola", "En la Escuela"), [
        cat("tools", "icon", T("School things", "Material", "Material"), T("Objects you take to school.", "Objetos que você leva para a escola.", "Objetos que llevas a la escuela."), [
            w("book", "book", "livro", "libro"), w("pen", "pen", "caneta", "bolígrafo"),
            w("pencil", "pencil", "lápis", "lápiz"), w("bag", "bag", "mochila", "mochila"),
        ]),
        cat("people", "word", T("People", "Pessoas", "Personas"), T("People and moments at school.", "Pessoas e momentos na escola.", "Personas y momentos en la escuela."), [
            w("class", "class", "aula", "clase"), w("teacher", "teacher", "professor", "profesor"),
            w("student", "student", "aluno", "alumno"), w("homework", "homework", "lição", "tarea"),
        ]),
        cat("verbs", "word", T("In class", "Na aula", "En clase"), T("What you do in class.", "O que você faz na aula.", "Lo que haces en clase."), [
            w("read", "read", "ler", "leer"), w("write", "write", "escrever", "escribir"),
            w("ask", "ask", "perguntar", "preguntar"), w("answer", "answer", "responder", "responder"),
        ]),
    ]),
    deck("a2_sports", "A2", T("Sports", "Esportes", "Deportes"), [
        cat("gear", "icon", T("Gear", "Equipamento", "Equipo"), T("Objects used in sports.", "Objetos usados no esporte.", "Objetos usados en el deporte."), [
            w("ball", "ball", "bola", "balón"), w("racket", "racket", "raquete", "raqueta"),
            w("medal", "medal", "medalha", "medalla"), w("helmet", "helmet", "capacete", "casco"),
        ]),
        cat("match", "word", T("The match", "A partida", "El partido"), T("Words from a game.", "Palavras de uma partida.", "Palabras de un partido."), [
            w("team", "team", "time", "equipo"), w("coach", "coach", "técnico", "entrenador"),
            w("score", "score", "placar", "marcador"), w("game", "game", "jogo", "partido"),
        ]),
        cat("verbs", "word", T("Playing", "Jogar", "Jugar"), T("What players do.", "O que os jogadores fazem.", "Lo que hacen los jugadores."), [
            w("win", "win", "ganhar", "ganar"), w("lose", "lose", "perder", "perder"),
            w("train", "train", "treinar", "entrenar"), w("rest", "rest", "descansar", "descansar"),
        ]),
    ]),
    deck("b1_city", "B1", T("In the City", "Na Cidade", "En la Ciudad"), [
        cat("places", "icon", T("Places", "Lugares", "Lugares"), T("Things you see on a city walk.", "Coisas de um passeio na cidade.", "Cosas de un paseo por la ciudad."), [
            w("bridge", "bridge", "ponte", "puente"), w("tower", "tower", "torre", "torre"),
            w("street", "street", "rua", "calle"), w("bench", "bench", "banco", "banco"),
        ]),
        cat("feel", "word", T("Around you", "Em volta", "Alrededor"), T("What the city feels like.", "Como a cidade se apresenta.", "Cómo se siente la ciudad."), [
            w("traffic", "traffic", "trânsito", "tráfico"), w("noise", "noise", "barulho", "ruido"),
            w("crowd", "crowd", "multidão", "multitud"), w("map", "map", "mapa", "mapa"),
        ]),
        cat("life", "word", T("City life", "Vida na cidade", "Vida urbana"), T("Everyday city words.", "Palavras do dia a dia na cidade.", "Palabras del día a día en la ciudad."), [
            w("commute", "commute", "trajeto", "trayecto"), w("rent", "rent", "aluguel", "alquiler"),
            w("neighbor", "neighbor", "vizinho", "vecino"), w("corner", "corner", "esquina", "esquina"),
        ]),
    ]),
    deck("b1_desk", "B1", T("At the Desk", "Na Mesa", "En el Escritorio"), [
        cat("objects", "icon", T("On the desk", "Na mesa", "En la mesa"), T("Objects that sit on a desk.", "Objetos que ficam na mesa.", "Objetos que están en el escritorio."), [
            w("laptop", "laptop", "notebook", "portátil"), w("phone", "phone", "telefone", "teléfono"),
            w("clock", "clock", "relógio", "reloj"), w("key", "key", "chave", "llave"),
        ]),
        cat("work", "word", T("Work", "Trabalho", "Trabajo"), T("Words from a workday.", "Palavras de um dia de trabalho.", "Palabras de un día de trabajo."), [
            w("email", "email", "e-mail", "correo"), w("meeting", "meeting", "reunião", "reunión"),
            w("deadline", "deadline", "prazo", "plazo"), w("note", "note", "nota", "nota"),
        ]),
        cat("mood", "word", T("How it goes", "Como vai", "Cómo va"), T("Words for the pace of work.", "Palavras para o ritmo do trabalho.", "Palabras para el ritmo del trabajo."), [
            w("busy", "busy", "ocupado", "ocupado"), w("late", "late", "atrasado", "tarde"),
            w("ready", "ready", "pronto", "listo"), w("urgent", "urgent", "urgente", "urgente"),
        ]),
    ]),
    deck("b2_music", "B2", T("Music", "Música", "Música"), [
        cat("instruments", "icon", T("Instruments", "Instrumentos", "Instrumentos"), T("Instruments you can see.", "Instrumentos que você vê.", "Instrumentos que puedes ver."), [
            w("guitar", "guitar", "violão", "guitarra"), w("piano", "piano", "piano", "piano"),
            w("drum", "drum", "tambor", "tambor"), w("microphone", "microphone", "microfone", "micrófono"),
        ]),
        cat("song", "word", T("The song", "A música", "La canción"), T("Parts of a song.", "Partes de uma música.", "Partes de una canción."), [
            w("melody", "melody", "melodia", "melodía"), w("rhythm", "rhythm", "ritmo", "ritmo"),
            w("chorus", "chorus", "refrão", "estribillo"), w("verse", "verse", "verso", "verso"),
        ]),
        cat("stage", "word", T("On stage", "No palco", "En el escenario"), T("What musicians do.", "O que os músicos fazem.", "Lo que hacen los músicos."), [
            w("rehearse", "rehearse", "ensaiar", "ensayar"), w("perform", "perform", "apresentar", "actuar"),
            w("record", "record", "gravar", "grabar"), w("audience", "audience", "público", "público"),
        ]),
    ]),
    deck("a1_family", "A1", T("Family", "Família", "Familia"), [
        cat("close", "word", T("Close family", "Família próxima", "Familia cercana"), T("The people closest to you.", "As pessoas mais próximas.", "Las personas más cercanas."), [
            w("mother", "mother", "mãe", "madre"), w("father", "father", "pai", "padre"),
            w("sister", "sister", "irmã", "hermana"), w("brother", "brother", "irmão", "hermano"),
        ]),
        cat("more", "word", T("More family", "Mais família", "Más familia"), T("Other relatives.", "Outros parentes.", "Otros parientes."), [
            w("baby", "baby", "bebê", "bebé"), w("uncle", "uncle", "tio", "tío"),
            w("aunt", "aunt", "tia", "tía"), w("cousin", "cousin", "primo", "primo"),
        ]),
        cat("home", "word", T("At home", "Em casa", "En casa"), T("Words that go with family.", "Palavras que andam com a família.", "Palabras que van con la familia."), [
            w("house", "house", "casa", "casa"), w("love", "love", "amor", "amor"),
            w("care", "care", "cuidado", "cuidado"), w("visit", "visit", "visita", "visita"),
        ]),
    ]),
    deck("a1_colors", "A1", T("Colors", "Cores", "Colores"), [
        cat("warm", "word", T("Warm colors", "Cores quentes", "Colores cálidos"), T("Warm colors.", "Cores quentes.", "Colores cálidos."), [
            w("red", "red", "vermelho", "rojo"), w("orange", "orange", "laranja", "naranja"),
            w("yellow", "yellow", "amarelo", "amarillo"), w("pink", "pink", "rosa", "rosa"),
        ]),
        cat("cool", "word", T("Cool colors", "Cores frias", "Colores fríos"), T("Cool colors.", "Cores frias.", "Colores fríos."), [
            w("blue", "blue", "azul", "azul"), w("green", "green", "verde", "verde"),
            w("purple", "purple", "roxo", "morado"), w("brown", "brown", "marrom", "marrón"),
        ]),
        cat("basic", "word", T("Basics", "Básicas", "Básicos"), T("Basic colors.", "Cores básicas.", "Colores básicos."), [
            w("black", "black", "preto", "negro"), w("white", "white", "branco", "blanco"),
            w("gray", "gray", "cinza", "gris"), w("gold", "gold", "dourado", "dorado"),
        ]),
    ]),
    deck("a1_numbers", "A1", T("Numbers", "Números", "Números"), [
        cat("small", "word", T("Small numbers", "Números pequenos", "Números pequeños"), T("The first numbers.", "Os primeiros números.", "Los primeros números."), [
            w("one", "one", "um", "uno"), w("two", "two", "dois", "dos"),
            w("three", "three", "três", "tres"), w("four", "four", "quatro", "cuatro"),
        ]),
        cat("more", "word", T("More numbers", "Mais números", "Más números"), T("A few more numbers.", "Mais alguns números.", "Algunos números más."), [
            w("five", "five", "cinco", "cinco"), w("six", "six", "seis", "seis"),
            w("seven", "seven", "sete", "siete"), w("eight", "eight", "oito", "ocho"),
        ]),
        cat("amounts", "word", T("Amounts", "Quantidades", "Cantidades"), T("Words for how many.", "Palavras para quantidade.", "Palabras para cantidad."), [
            w("ten", "ten", "dez", "diez"), w("hundred", "hundred", "cem", "cien"),
            w("many", "many", "muitos", "muchos"), w("few", "few", "poucos", "pocos"),
        ]),
    ]),
    deck("a1_days", "A1", T("Days", "Dias", "Días"), [
        cat("start", "word", T("Weekdays", "Dias úteis", "Entre semana"), T("The first days of the week.", "Os primeiros dias da semana.", "Los primeros días de la semana."), [
            w("monday", "monday", "segunda", "lunes"), w("tuesday", "tuesday", "terça", "martes"),
            w("wednesday", "wednesday", "quarta", "miércoles"), w("thursday", "thursday", "quinta", "jueves"),
        ]),
        cat("end", "word", T("The weekend", "O fim de semana", "El fin de semana"), T("The end of the week.", "O fim da semana.", "El final de la semana."), [
            w("friday", "friday", "sexta", "viernes"), w("saturday", "saturday", "sábado", "sábado"),
            w("sunday", "sunday", "domingo", "domingo"), w("weekend", "weekend", "fim de semana", "fin de semana"),
        ]),
        cat("when", "word", T("When", "Quando", "Cuándo"), T("Words for when something happens.", "Palavras para quando algo acontece.", "Palabras para cuándo pasa algo."), [
            w("today", "today", "hoje", "hoy"), w("tomorrow", "tomorrow", "amanhã", "mañana"),
            w("yesterday", "yesterday", "ontem", "ayer"), w("night", "night", "noite", "noche"),
        ]),
    ]),
    deck("a1_rooms", "A1", T("Rooms", "Cômodos", "Habitaciones"), [
        cat("rooms", "word", T("Rooms", "Cômodos", "Habitaciones"), T("Rooms in a home.", "Cômodos de uma casa.", "Habitaciones de una casa."), [
            w("kitchen", "kitchen", "cozinha", "cocina"), w("bedroom", "bedroom", "quarto", "dormitorio"),
            w("bathroom", "bathroom", "banheiro", "baño"), w("living", "living room", "sala", "salón"),
        ]),
        cat("parts", "word", T("Parts", "Partes", "Partes"), T("Parts of a room.", "Partes de um cômodo.", "Partes de una habitación."), [
            w("door", "door", "porta", "puerta"), w("window", "window", "janela", "ventana"),
            w("floor", "floor", "chão", "suelo"), w("wall", "wall", "parede", "pared"),
        ]),
        cat("things", "word", T("Furniture", "Móveis", "Muebles"), T("Things you find in a room.", "Coisas que ficam no cômodo.", "Cosas que hay en la habitación."), [
            w("bed", "bed", "cama", "cama"), w("chair", "chair", "cadeira", "silla"),
            w("lamp", "lamp", "luminária", "lámpara"), w("mirror", "mirror", "espelho", "espejo"),
        ]),
    ]),
    deck("a1_jobs", "A1", T("Jobs", "Profissões", "Oficios"), [
        cat("people", "word", T("Jobs", "Profissões", "Oficios"), T("People and the work they do.", "Pessoas e o trabalho delas.", "Personas y su trabajo."), [
            w("teacher", "teacher", "professor", "profesor"), w("doctor", "doctor", "médico", "médico"),
            w("cook", "cook", "cozinheiro", "cocinero"), w("driver", "driver", "motorista", "conductor"),
        ]),
        cat("more", "word", T("More jobs", "Mais ofícios", "Más oficios"), T("More kinds of work.", "Mais tipos de trabalho.", "Más tipos de trabajo."), [
            w("nurse", "nurse", "enfermeiro", "enfermero"), w("farmer", "farmer", "fazendeiro", "agricultor"),
            w("artist", "artist", "artista", "artista"), w("seller", "seller", "vendedor", "vendedor"),
        ]),
        cat("places", "word", T("Where", "Onde", "Dónde"), T("Places where people work.", "Lugares onde as pessoas trabalham.", "Lugares donde la gente trabaja."), [
            w("work", "work", "trabalho", "trabajo"), w("office", "office", "escritório", "oficina"),
            w("shop", "shop", "loja", "tienda"), w("school", "school", "escola", "escuela"),
        ]),
    ]),
    deck("a1_feelings", "A1", T("Feelings", "Sentimentos", "Sentimientos"), [
        cat("mood", "word", T("Mood", "Humor", "Ánimo"), T("How someone feels.", "Como alguém se sente.", "Cómo se siente alguien."), [
            w("happy", "happy", "feliz", "feliz"), w("sad", "sad", "triste", "triste"),
            w("angry", "angry", "bravo", "enojado"), w("tired", "tired", "cansado", "cansado"),
        ]),
        cat("needs", "word", T("Needs", "Necessidades", "Necesidades"), T("Feelings that ask for something.", "Sentimentos que pedem algo.", "Sentimientos que piden algo."), [
            w("afraid", "afraid", "assustado", "asustado"), w("calm", "calm", "calmo", "tranquilo"),
            w("hungry", "hungry", "faminto", "hambriento"), w("thirsty", "thirsty", "sedento", "sediento"),
        ]),
        cat("acts", "word", T("Showing it", "Mostrar", "Mostrarlo"), T("Ways a feeling shows.", "Jeitos de um sentimento aparecer.", "Maneras en que se nota un sentimiento."), [
            w("smile", "smile", "sorriso", "sonrisa"), w("cry", "cry", "choro", "llanto"),
            w("laugh", "laugh", "risada", "risa"), w("sleep", "sleep", "sono", "sueño"),
        ]),
    ]),
    deck("a1_actions", "A1", T("Actions", "Ações", "Acciones"), [
        cat("move", "word", T("Moving", "Mover", "Moverse"), T("Ways to move.", "Jeitos de se mover.", "Maneras de moverse."), [
            w("walk", "walk", "andar", "caminar"), w("run", "run", "correr", "correr"),
            w("jump", "jump", "pular", "saltar"), w("sit", "sit", "sentar", "sentar"),
        ]),
        cat("daily", "word", T("Daily", "Todo dia", "Cada día"), T("Actions from a normal day.", "Ações de um dia comum.", "Acciones de un día normal."), [
            w("eat", "eat", "comer", "comer"), w("drink", "drink", "beber", "beber"),
            w("open", "open", "abrir", "abrir"), w("close", "close", "fechar", "cerrar"),
        ]),
        cat("give", "word", T("Giving", "Dar", "Dar"), T("Giving, taking, coming and going.", "Dar, pegar, vir e ir.", "Dar, tomar, venir e ir."), [
            w("give", "give", "dar", "dar"), w("take", "take", "pegar", "tomar"),
            w("come", "come", "vir", "venir"), w("go", "go", "ir", "ir"),
        ]),
    ]),
    deck("a1_greetings", "A1", T("Greetings", "Cumprimentos", "Saludos"), [
        cat("hello", "word", T("Hello", "Olá", "Hola"), T("The first polite words.", "As primeiras palavras educadas.", "Las primeras palabras amables."), [
            w("hello", "hello", "olá", "hola"), w("goodbye", "goodbye", "tchau", "adiós"),
            w("please", "please", "por favor", "por favor"), w("thanks", "thanks", "obrigado", "gracias"),
        ]),
        cat("polite", "word", T("Polite", "Educado", "Cortés"), T("More polite words.", "Mais palavras educadas.", "Más palabras corteses."), [
            w("sorry", "sorry", "desculpe", "perdón"), w("excuse", "excuse", "licença", "permiso"),
            w("welcome", "welcome", "bem-vindo", "bienvenido"), w("name", "name", "nome", "nombre"),
        ]),
        cat("times", "word", T("Moments", "Momentos", "Momentos"), T("Greetings for parts of the day.", "Cumprimentos de cada momento.", "Saludos de cada momento."), [
            w("morning", "good morning", "bom dia", "buenos días"), w("night", "good night", "boa noite", "buenas noches"),
            w("friend", "friend", "amigo", "amigo"), w("wave", "wave", "aceno", "saludo"),
        ]),
    ]),
    deck("a1_time", "A1", T("Time", "Tempo", "Tiempo"), [
        cat("units", "word", T("Units", "Unidades", "Unidades"), T("Pieces of time.", "Pedaços de tempo.", "Trozos de tiempo."), [
            w("hour", "hour", "hora", "hora"), w("minute", "minute", "minuto", "minuto"),
            w("day", "day", "dia", "día"), w("week", "week", "semana", "semana"),
        ]),
        cat("when", "word", T("When", "Quando", "Cuándo"), T("Words for timing.", "Palavras de horário.", "Palabras de horario."), [
            w("early", "early", "cedo", "temprano"), w("late", "late", "tarde", "tarde"),
            w("now", "now", "agora", "ahora"), w("soon", "soon", "logo", "pronto"),
        ]),
        cat("words", "word", T("Clocks", "Relógios", "Relojes"), T("Things that tell the time.", "Coisas que marcam a hora.", "Cosas que marcan la hora."), [
            w("clock", "clock", "relógio", "reloj"), w("alarm", "alarm", "despertador", "despertador"),
            w("calendar", "calendar", "calendário", "calendario"), w("today", "today", "hoje", "hoy"),
        ]),
    ]),
    deck("a1_places", "A1", T("Places", "Lugares", "Lugares"), [
        cat("near", "word", T("Nearby", "Perto", "Cerca"), T("Places close to home.", "Lugares perto de casa.", "Lugares cerca de casa."), [
            w("house", "house", "casa", "casa"), w("school", "school", "escola", "escuela"),
            w("park", "park", "parque", "parque"), w("store", "store", "loja", "tienda"),
        ]),
        cat("far", "word", T("Farther", "Mais longe", "Más lejos"), T("Places a bit farther away.", "Lugares um pouco mais longe.", "Lugares un poco más lejos."), [
            w("street", "street", "rua", "calle"), w("city", "city", "cidade", "ciudad"),
            w("beach", "beach", "praia", "playa"), w("farm", "farm", "fazenda", "granja"),
        ]),
        cat("where", "word", T("Where", "Onde", "Dónde"), T("Words for position.", "Palavras de posição.", "Palabras de posición."), [
            w("here", "here", "aqui", "aquí"), w("there", "there", "ali", "allí"),
            w("near", "near", "perto", "cerca"), w("far", "far", "longe", "lejos"),
        ]),
    ]),
    deck("a1_animals", "A1", T("Animals", "Animais", "Animales"), [
        cat("farm", "word", T("On the farm", "Na fazenda", "En la granja"), T("Farm animals.", "Animais de fazenda.", "Animales de granja."), [
            w("horse", "horse", "cavalo", "caballo"), w("cow", "cow", "vaca", "vaca"),
            w("sheep", "sheep", "ovelha", "oveja"), w("pig", "pig", "porco", "cerdo"),
        ]),
        cat("wild", "word", T("Wild", "Selvagens", "Salvajes"), T("Wild animals.", "Animais selvagens.", "Animales salvajes."), [
            w("lion", "lion", "leão", "león"), w("tiger", "tiger", "tigre", "tigre"),
            w("bear", "bear", "urso", "oso"), w("wolf", "wolf", "lobo", "lobo"),
        ]),
        cat("care", "word", T("Around them", "Em volta", "Alrededor"), T("Words that go with animals.", "Palavras que andam com os animais.", "Palabras que van con los animales."), [
            w("feed", "feed", "alimentar", "alimentar"), w("zoo", "zoo", "zoológico", "zoológico"),
            w("wild", "wild", "selvagem", "salvaje"), w("paw", "paw", "pata", "pata"),
        ]),
    ]),
    deck("a1_opposites", "A1", T("Opposites", "Opostos", "Opuestos"), [
        cat("size", "word", T("Size", "Tamanho", "Tamaño"), T("Opposites of size.", "Opostos de tamanho.", "Opuestos de tamaño."), [
            w("big", "big", "grande", "grande"), w("small", "small", "pequeno", "pequeño"),
            w("long", "long", "longo", "largo"), w("short", "short", "curto", "corto"),
        ]),
        cat("feel", "word", T("Feel", "Sensação", "Sensación"), T("Opposites of feeling and difficulty.", "Opostos de sensação e dificuldade.", "Opuestos de sensación y dificultad."), [
            w("hot", "hot", "quente", "caliente"), w("cold", "cold", "frio", "frío"),
            w("easy", "easy", "fácil", "fácil"), w("hard", "hard", "difícil", "difícil"),
        ]),
        cat("state", "word", T("State", "Estado", "Estado"), T("Opposites of state.", "Opostos de estado.", "Opuestos de estado."), [
            w("new", "new", "novo", "nuevo"), w("old", "old", "velho", "viejo"),
            w("open", "open", "aberto", "abierto"), w("closed", "closed", "fechado", "cerrado"),
        ]),
    ]),
    deck("a1_questions", "A1", T("Questions", "Perguntas", "Preguntas"), [
        cat("words", "word", T("Question words", "Palavras", "Palabras"), T("The main question words.", "As principais palavras de pergunta.", "Las principales palabras de pregunta."), [
            w("who", "who", "quem", "quién"), w("what", "what", "o que", "qué"),
            w("where", "where", "onde", "dónde"), w("when", "when", "quando", "cuándo"),
        ]),
        cat("more", "word", T("More questions", "Mais perguntas", "Más preguntas"), T("More question words.", "Mais palavras de pergunta.", "Más palabras de pregunta."), [
            w("why", "why", "por que", "por qué"), w("how", "how", "como", "cómo"),
            w("which", "which", "qual", "cuál"), w("whose", "whose", "de quem", "de quién"),
        ]),
        cat("answers", "word", T("Answers", "Respostas", "Respuestas"), T("Short answers.", "Respostas curtas.", "Respuestas cortas."), [
            w("yes", "yes", "sim", "sí"), w("no", "no", "não", "no"),
            w("maybe", "maybe", "talvez", "tal vez"), w("please", "please", "por favor", "por favor"),
        ]),
    ]),
    deck("a1_meals", "A1", T("Meals", "Refeições", "Comidas"), [
        cat("meals", "word", T("Meals", "Refeições", "Comidas"), T("The meals of the day.", "As refeições do dia.", "Las comidas del día."), [
            w("breakfast", "breakfast", "desjejum", "desayuno"), w("lunch", "lunch", "almoço", "almuerzo"),
            w("dinner", "dinner", "jantar", "cena"), w("snack", "snack", "lanche", "merienda"),
        ]),
        cat("food", "word", T("Food", "Comida", "Comida"), T("Food on the table.", "Comida na mesa.", "Comida en la mesa."), [
            w("soup", "soup", "sopa", "sopa"), w("salad", "salad", "salada", "ensalada"),
            w("meat", "meat", "carne", "carne"), w("fruit", "fruit", "fruta", "fruta"),
        ]),
        cat("table", "word", T("The table", "A mesa", "La mesa"), T("Things used for eating.", "Coisas usadas para comer.", "Cosas usadas para comer."), [
            w("plate", "plate", "prato", "plato"), w("fork", "fork", "garfo", "tenedor"),
            w("spoon", "spoon", "colher", "cuchara"), w("glass", "glass", "copo", "vaso"),
        ]),
    ]),
    deck("a2_travel", "A2", T("Travel", "Viagem", "Viaje"), [
        cat("papers", "word", T("Papers", "Documentos", "Documentos"), T("Papers for a trip.", "Documentos de uma viagem.", "Documentos de un viaje."), [
            w("passport", "passport", "passaporte", "pasaporte"), w("ticket", "ticket", "passagem", "billete"),
            w("visa", "visa", "visto", "visado"), w("booking", "booking", "reserva", "reserva"),
        ]),
        cat("places", "word", T("Places", "Lugares", "Lugares"), T("Places on a trip.", "Lugares de uma viagem.", "Lugares de un viaje."), [
            w("airport", "airport", "aeroporto", "aeropuerto"), w("hotel", "hotel", "hotel", "hotel"),
            w("suitcase", "suitcase", "mala", "maleta"), w("map", "map", "mapa", "mapa"),
        ]),
        cat("verbs", "word", T("The trip", "A viagem", "El viaje"), T("What happens on the way.", "O que acontece no caminho.", "Lo que pasa en el camino."), [
            w("arrive", "arrive", "chegar", "llegar"), w("leave", "leave", "partir", "salir"),
            w("miss", "miss", "perder", "perder"), w("delay", "delay", "atraso", "retraso"),
        ]),
    ]),
    deck("a2_health", "A2", T("Health", "Saúde", "Salud"), [
        cat("symptoms", "word", T("Symptoms", "Sintomas", "Síntomas"), T("What feels wrong.", "O que não vai bem.", "Lo que no va bien."), [
            w("headache", "headache", "enxaqueca", "jaqueca"), w("fever", "fever", "febre", "fiebre"),
            w("cough", "cough", "tosse", "tos"), w("pain", "pain", "dor", "dolor"),
        ]),
        cat("help", "word", T("Help", "Ajuda", "Ayuda"), T("Where you get help.", "Onde se busca ajuda.", "Dónde se busca ayuda."), [
            w("doctor", "doctor", "médico", "médico"), w("medicine", "medicine", "remédio", "medicina"),
            w("pharmacy", "pharmacy", "farmácia", "farmacia"), w("rest", "rest", "descanso", "descanso"),
        ]),
        cat("state", "word", T("Getting better", "Melhorar", "Mejorar"), T("How health changes.", "Como a saúde muda.", "Cómo cambia la salud."), [
            w("sick", "sick", "doente", "enfermo"), w("better", "better", "melhor", "mejor"),
            w("worse", "worse", "pior", "peor"), w("healthy", "healthy", "saudável", "sano"),
        ]),
    ]),
    deck("a2_shopping", "A2", T("Shopping", "Compras", "Compras"), [
        cat("store", "word", T("In the store", "Na loja", "En la tienda"), T("Words from a shop.", "Palavras de uma loja.", "Palabras de una tienda."), [
            w("size", "size", "tamanho", "talla"), w("sale", "sale", "promoção", "oferta"),
            w("receipt", "receipt", "recibo", "recibo"), w("discount", "discount", "desconto", "descuento"),
        ]),
        cat("verbs", "word", T("Trying", "Provar", "Probar"), T("What you do with an item.", "O que você faz com a peça.", "Lo que haces con la prenda."), [
            w("try", "try", "provar", "probar"), w("fit", "fit", "servir", "quedar"),
            w("return", "return", "devolver", "devolver"), w("exchange", "exchange", "trocar", "cambiar"),
        ]),
        cat("money", "word", T("Money", "Dinheiro", "Dinero"), T("Words about the price.", "Palavras sobre o preço.", "Palabras sobre el precio."), [
            w("cheap", "cheap", "barato", "barato"), w("expensive", "expensive", "caro", "caro"),
            w("enough", "enough", "suficiente", "suficiente"), w("cash", "cash", "dinheiro", "efectivo"),
        ]),
    ]),
    deck("a2_restaurant", "A2", T("At a Restaurant", "No Restaurante", "En el Restaurante"), [
        cat("order", "word", T("Ordering", "Pedir", "Pedir"), T("Words for ordering.", "Palavras para pedir.", "Palabras para pedir."), [
            w("order", "order", "pedido", "pedido"), w("menu", "menu", "cardápio", "menú"),
            w("bill", "bill", "conta", "cuenta"), w("tip", "tip", "gorjeta", "propina"),
        ]),
        cat("courses", "word", T("The meal", "A refeição", "La comida"), T("Parts of a meal.", "Partes de uma refeição.", "Partes de una comida."), [
            w("starter", "starter", "entrada", "entrada"), w("main", "main course", "prato principal", "plato principal"),
            w("dessert", "dessert", "sobremesa", "postre"), w("drink", "drink", "bebida", "bebida"),
        ]),
        cat("taste", "word", T("Taste", "Sabor", "Sabor"), T("How the food tastes.", "Como a comida é.", "Cómo sabe la comida."), [
            w("delicious", "delicious", "gostoso", "delicioso"), w("salty", "salty", "salgado", "salado"),
            w("spicy", "spicy", "picante", "picante"), w("bland", "bland", "sem gosto", "soso"),
        ]),
    ]),
    deck("a2_house", "A2", T("At Home", "Em Casa", "En Casa"), [
        cat("people", "word", T("The building", "O prédio", "El edificio"), T("People and money around a home.", "Pessoas e dinheiro em volta da casa.", "Personas y dinero alrededor de la casa."), [
            w("neighbor", "neighbor", "vizinho", "vecino"), w("landlord", "landlord", "proprietário", "propietario"),
            w("rent", "rent", "aluguel", "alquiler"), w("repair", "repair", "conserto", "reparación"),
        ]),
        cat("problems", "word", T("Problems", "Problemas", "Problemas"), T("Things that go wrong at home.", "Coisas que dão errado em casa.", "Cosas que fallan en casa."), [
            w("leak", "leak", "vazamento", "gotera"), w("noise", "noise", "barulho", "ruido"),
            w("broken", "broken", "quebrado", "roto"), w("dirty", "dirty", "sujo", "sucio"),
        ]),
        cat("words", "word", T("The room", "O quarto", "La habitación"), T("Words for how a room looks.", "Palavras para como o quarto está.", "Palabras para cómo está la habitación."), [
            w("shelf", "shelf", "prateleira", "estante"), w("curtain", "curtain", "cortina", "cortina"),
            w("tidy", "tidy", "arrumado", "ordenado"), w("messy", "messy", "bagunçado", "desordenado"),
        ]),
    ]),
    deck("a2_forecast", "A2", T("The Forecast", "A Previsão", "El Pronóstico"), [
        cat("air", "word", T("The air", "O ar", "El aire"), T("How the air feels.", "Como o ar está.", "Cómo está el aire."), [
            w("humid", "humid", "úmido", "húmedo"), w("dry", "dry", "seco", "seco"),
            w("mild", "mild", "ameno", "templado"), w("freezing", "freezing", "gelado", "helado"),
        ]),
        cat("sky", "word", T("The sky", "O céu", "El cielo"), T("What the sky looks like.", "Como o céu aparece.", "Cómo se ve el cielo."), [
            w("clear", "clear", "limpo", "despejado"), w("cloudy", "cloudy", "nublado", "nublado"),
            w("fog", "fog", "neblina", "niebla"), w("breeze", "breeze", "brisa", "brisa"),
        ]),
        cat("gear", "word", T("Prepared", "Preparado", "Preparado"), T("Words for rough weather.", "Palavras de tempo ruim.", "Palabras de mal tiempo."), [
            w("raincoat", "raincoat", "capa", "impermeable"), w("boots", "boots", "botas", "botas"),
            w("flood", "flood", "enchente", "inundación"), w("degree", "degree", "grau", "grado"),
        ]),
    ]),
    deck("a2_plans", "A2", T("Making Plans", "Combinar", "Hacer Planes"), [
        cat("verbs", "word", T("Planning", "Combinar", "Planear"), T("Verbs for making plans.", "Verbos para combinar.", "Verbos para planear."), [
            w("invite", "invite", "convidar", "invitar"), w("cancel", "cancel", "cancelar", "cancelar"),
            w("postpone", "postpone", "adiar", "aplazar"), w("plan", "plan", "planejar", "planear"),
        ]),
        cat("time", "word", T("When", "Quando", "Cuándo"), T("When the plan happens.", "Quando o plano acontece.", "Cuándo ocurre el plan."), [
            w("tonight", "tonight", "hoje à noite", "esta noche"), w("later", "later", "mais tarde", "más tarde"),
            w("weekend", "weekend", "fim de semana", "fin de semana"), w("soon", "soon", "em breve", "pronto"),
        ]),
        cat("state", "word", T("Available", "Disponível", "Disponible"), T("Whether someone can come.", "Se alguém pode ir.", "Si alguien puede ir."), [
            w("free", "free", "livre", "libre"), w("busy", "busy", "ocupado", "ocupado"),
            w("available", "available", "disponível", "disponible"), w("ready", "ready", "pronto", "listo"),
        ]),
    ]),
    deck("a2_directions", "A2", T("Directions", "Direções", "Direcciones"), [
        cat("turn", "word", T("Turns", "Curvas", "Giros"), T("Which way to go.", "Para que lado ir.", "Hacia qué lado ir."), [
            w("left", "left", "esquerda", "izquierda"), w("right", "right", "direita", "derecha"),
            w("straight", "straight", "reto", "recto"), w("ahead", "ahead", "em frente", "adelante"),
        ]),
        cat("city", "word", T("The block", "A quadra", "La cuadra"), T("Parts of a street.", "Partes de uma rua.", "Partes de una calle."), [
            w("corner", "corner", "esquina", "esquina"), w("block", "block", "quarteirão", "cuadra"),
            w("crossing", "crossing", "cruzamento", "cruce"), w("bridge", "bridge", "ponte", "puente"),
        ]),
        cat("sense", "word", T("Finding it", "Achar", "Encontrar"), T("Words for finding a place.", "Palavras para achar um lugar.", "Palabras para encontrar un lugar."), [
            w("north", "north", "norte", "norte"), w("south", "south", "sul", "sur"),
            w("lost", "lost", "perdido", "perdido"), w("found", "found", "achado", "encontrado"),
        ]),
    ]),
    deck("a2_hobbies", "A2", T("Hobbies", "Passatempos", "Pasatiempos"), [
        cat("make", "word", T("Making", "Fazer", "Hacer"), T("Hobbies you make with your hands.", "Passatempos feitos com as mãos.", "Pasatiempos hechos con las manos."), [
            w("draw", "draw", "desenhar", "dibujar"), w("paint", "paint", "pintar", "pintar"),
            w("sing", "sing", "cantar", "cantar"), w("dance", "dance", "dançar", "bailar"),
        ]),
        cat("do", "word", T("Doing", "Praticar", "Practicar"), T("More ways to spend free time.", "Mais jeitos de passar o tempo livre.", "Más maneras de pasar el tiempo libre."), [
            w("cook", "cook", "cozinhar", "cocinar"), w("read", "read", "ler", "leer"),
            w("collect", "collect", "colecionar", "coleccionar"), w("hike", "hike", "trilhar", "caminar"),
        ]),
        cat("feel", "word", T("The mood", "O clima", "El clima"), T("How a hobby feels.", "Como um passatempo é sentido.", "Cómo se siente un pasatiempo."), [
            w("enjoy", "enjoy", "curtir", "disfrutar"), w("relax", "relax", "relaxar", "relajar"),
            w("practice", "practice", "praticar", "practicar"), w("share", "share", "compartilhar", "compartir"),
        ]),
    ]),
    deck("a2_compare", "A2", T("Comparisons", "Comparações", "Comparaciones"), [
        cat("size", "word", T("More or less", "Mais ou menos", "Más o menos"), T("Comparing size and quality.", "Comparar tamanho e qualidade.", "Comparar tamaño y calidad."), [
            w("bigger", "bigger", "maior", "mayor"), w("smaller", "smaller", "menor", "menor"),
            w("better", "better", "melhor", "mejor"), w("worse", "worse", "pior", "peor"),
        ]),
        cat("amount", "word", T("Amount", "Quantidade", "Cantidad"), T("Comparing amounts.", "Comparar quantidades.", "Comparar cantidades."), [
            w("more", "more", "mais", "más"), w("less", "less", "menos", "menos"),
            w("same", "same", "igual", "igual"), w("different", "different", "diferente", "diferente"),
        ]),
        cat("degree", "word", T("Degree", "Grau", "Grado"), T("Words that change the strength.", "Palavras que mudam a força.", "Palabras que cambian la fuerza."), [
            w("too", "too", "demais", "demasiado"), w("enough", "enough", "suficiente", "suficiente"),
            w("very", "very", "muito", "muy"), w("quite", "quite", "bastante", "bastante"),
        ]),
    ]),
    deck("a2_routine", "A2", T("Daily Routine", "Rotina", "Rutina"), [
        cat("morning", "word", T("Morning", "Manhã", "Mañana"), T("The start of the day.", "O começo do dia.", "El comienzo del día."), [
            w("wake", "wake", "acordar", "despertar"), w("shower", "shower", "banho", "ducha"),
            w("breakfast", "breakfast", "café", "desayuno"), w("commute", "commute", "trajeto", "trayecto"),
        ]),
        cat("day", "word", T("The day", "O dia", "El día"), T("The middle of the day.", "O meio do dia.", "El medio del día."), [
            w("work", "work", "trabalhar", "trabajar"), w("lunch", "lunch", "almoço", "almuerzo"),
            w("break", "break", "pausa", "descanso"), w("dinner", "dinner", "jantar", "cena"),
        ]),
        cat("habit", "word", T("Habits", "Hábitos", "Hábitos"), T("How often something happens.", "Com que frequência algo acontece.", "Con qué frecuencia pasa algo."), [
            w("evening", "evening", "noite", "noche"), w("usually", "usually", "geralmente", "normalmente"),
            w("always", "always", "sempre", "siempre"), w("never", "never", "nunca", "nunca"),
        ]),
    ]),
    deck("b1_work", "B1", T("At Work", "No Trabalho", "En el Trabajo"), [
        cat("career", "word", T("Career", "Carreira", "Carrera"), T("Words about a job over time.", "Palavras de uma carreira.", "Palabras de una carrera."), [
            w("colleague", "colleague", "colega", "colega"), w("promotion", "promotion", "promoção", "ascenso"),
            w("salary", "salary", "salário", "salario"), w("skill", "skill", "habilidade", "habilidad"),
        ]),
        cat("search", "word", T("Looking", "Procurar", "Buscar"), T("Words from a job search.", "Palavras de uma procura de emprego.", "Palabras de una búsqueda de empleo."), [
            w("interview", "interview", "entrevista", "entrevista"), w("resume", "resume", "currículo", "currículum"),
            w("experience", "experience", "experiência", "experiencia"), w("apply", "apply", "candidatar", "solicitar"),
        ]),
        cat("verbs", "word", T("Working together", "Juntos", "Juntos"), T("What people do at work.", "O que as pessoas fazem no trabalho.", "Lo que la gente hace en el trabajo."), [
            w("resign", "resign", "pedir demissão", "renunciar"), w("manage", "manage", "gerenciar", "gestionar"),
            w("cooperate", "cooperate", "cooperar", "cooperar"), w("negotiate", "negotiate", "negociar", "negociar"),
        ]),
    ]),
    deck("b1_opinions", "B1", T("Opinions", "Opiniões", "Opiniones"), [
        cat("stance", "word", T("Taking a side", "Tomar partido", "Tomar partido"), T("Verbs for agreeing and disagreeing.", "Verbos para concordar e discordar.", "Verbos para estar de acuerdo y en desacuerdo."), [
            w("agree", "agree", "concordar", "concordar"), w("disagree", "disagree", "discordar", "discrepar"),
            w("suggest", "suggest", "sugerir", "sugerir"), w("argue", "argue", "argumentar", "argumentar"),
        ]),
        cat("parts", "word", T("The point", "O ponto", "El punto"), T("Pieces of an opinion.", "Partes de uma opinião.", "Partes de una opinión."), [
            w("opinion", "opinion", "opinião", "opinión"), w("reason", "reason", "razão", "razón"),
            w("example", "example", "exemplo", "ejemplo"), w("point", "point", "ponto", "punto"),
        ]),
        cat("tone", "word", T("Softeners", "Suavizar", "Suavizar"), T("Words that frame what you say.", "Palavras que emolduram o que você diz.", "Palabras que enmarcan lo que dices."), [
            w("actually", "actually", "na verdade", "en realidad"), w("basically", "basically", "basicamente", "básicamente"),
            w("honestly", "honestly", "sinceramente", "sinceramente"), w("personally", "personally", "pessoalmente", "personalmente"),
        ]),
    ]),
    deck("b1_news", "B1", T("The News", "Notícias", "Noticias"), [
        cat("pieces", "word", T("A report", "Uma reportagem", "Un reportaje"), T("Parts of a news story.", "Partes de uma notícia.", "Partes de una noticia."), [
            w("headline", "headline", "manchete", "titular"), w("report", "report", "reportagem", "reportaje"),
            w("witness", "witness", "testemunha", "testigo"), w("source", "source", "fonte", "fuente"),
        ]),
        cat("events", "word", T("Events", "Acontecimentos", "Acontecimientos"), T("Things the news covers.", "Assuntos que a notícia cobre.", "Temas que cubre la noticia."), [
            w("election", "election", "eleição", "elección"), w("protest", "protest", "protesto", "protesta"),
            w("accident", "accident", "acidente", "accidente"), w("weather", "weather", "clima", "clima"),
        ]),
        cat("verbs", "word", T("Reporting", "Relatar", "Informar"), T("Verbs of reporting.", "Verbos de relatar.", "Verbos de informar."), [
            w("announce", "announce", "anunciar", "anunciar"), w("claim", "claim", "afirmar", "afirmar"),
            w("deny", "deny", "negar", "negar"), w("confirm", "confirm", "confirmar", "confirmar"),
        ]),
    ]),
    deck("b1_emotions", "B1", T("Emotions", "Emoções", "Emociones"), [
        cat("mix", "word", T("Mixed feelings", "Sentimentos mistos", "Sentimientos mixtos"), T("Feelings that are more specific.", "Sentimentos mais específicos.", "Sentimientos más específicos."), [
            w("anxious", "anxious", "ansioso", "ansioso"), w("relieved", "relieved", "aliviado", "aliviado"),
            w("disappointed", "disappointed", "decepcionado", "decepcionado"), w("proud", "proud", "orgulhoso", "orgulloso"),
        ]),
        cat("bonds", "word", T("Between people", "Entre pessoas", "Entre personas"), T("Feelings about other people.", "Sentimentos sobre outras pessoas.", "Sentimientos sobre otras personas."), [
            w("grateful", "grateful", "grato", "agradecido"), w("jealous", "jealous", "ciumento", "celoso"),
            w("confident", "confident", "confiante", "seguro"), w("lonely", "lonely", "solitário", "solo"),
        ]),
        cat("verbs", "word", T("Saying it", "Dizer", "Decirlo"), T("Verbs for talking about feelings.", "Verbos para falar de sentimentos.", "Verbos para hablar de sentimientos."), [
            w("admit", "admit", "admitir", "admitir"), w("regret", "regret", "arrepender", "arrepentir"),
            w("appreciate", "appreciate", "valorizar", "apreciar"), w("confess", "confess", "confessar", "confesar"),
        ]),
    ]),
    deck("b1_trouble", "B1", T("Travel Trouble", "Imprevistos", "Imprevistos"), [
        cat("trip", "word", T("Changes", "Mudanças", "Cambios"), T("When a trip changes.", "Quando a viagem muda.", "Cuando el viaje cambia."), [
            w("delay", "delay", "atraso", "retraso"), w("cancel", "cancellation", "cancelamento", "cancelación"),
            w("refund", "refund", "reembolso", "reembolso"), w("queue", "queue", "fila", "cola"),
        ]),
        cat("desk", "word", T("At the airport", "No aeroporto", "En el aeropuerto"), T("Places and things at an airport.", "Lugares e coisas no aeroporto.", "Lugares y cosas en el aeropuerto."), [
            w("luggage", "luggage", "bagagem", "equipaje"), w("customs", "customs", "alfândega", "aduana"),
            w("gate", "gate", "portão", "puerta"), w("boarding", "boarding", "embarque", "embarque"),
        ]),
        cat("talk", "word", T("At the counter", "No balcão", "En el mostrador"), T("What you say when something is wrong.", "O que você diz quando algo dá errado.", "Lo que dices cuando algo sale mal."), [
            w("complain", "complain", "reclamar", "reclamar"), w("explain", "explain", "explicar", "explicar"),
            w("request", "request", "pedir", "solicitar"), w("insist", "insist", "insistir", "insistir"),
        ]),
    ]),
    deck("b1_environment", "B1", T("The Environment", "O Ambiente", "El Medio Ambiente"), [
        cat("issues", "word", T("Issues", "Temas", "Temas"), T("Big environmental words.", "Palavras grandes do ambiente.", "Palabras grandes del ambiente."), [
            w("recycle", "recycle", "reciclar", "reciclar"), w("pollution", "pollution", "poluição", "contaminación"),
            w("climate", "climate", "clima", "clima"), w("waste", "waste", "lixo", "residuo"),
        ]),
        cat("things", "word", T("Things", "Coisas", "Cosas"), T("Objects in the conversation.", "Objetos dessa conversa.", "Objetos de esa conversación."), [
            w("plastic", "plastic", "plástico", "plástico"), w("bottle", "bottle", "garrafa", "botella"),
            w("energy", "energy", "energia", "energía"), w("forest", "forest", "floresta", "bosque"),
        ]),
        cat("verbs", "word", T("What to do", "O que fazer", "Qué hacer"), T("Actions about the environment.", "Ações sobre o ambiente.", "Acciones sobre el ambiente."), [
            w("reduce", "reduce", "reduzir", "reducir"), w("reuse", "reuse", "reutilizar", "reutilizar"),
            w("protect", "protect", "proteger", "proteger"), w("threaten", "threaten", "ameaçar", "amenazar"),
        ]),
    ]),
    deck("b1_people", "B1", T("People", "Pessoas", "Personas"), [
        cat("bonds", "word", T("Bonds", "Laços", "Vínculos"), T("Words for how people treat each other.", "Palavras de como as pessoas se tratam.", "Palabras de cómo se trata la gente."), [
            w("trust", "trust", "confiança", "confianza"), w("respect", "respect", "respeito", "respeto"),
            w("apology", "apology", "desculpa", "disculpa"), w("advice", "advice", "conselho", "consejo"),
        ]),
        cat("tense", "word", T("Tension", "Tensão", "Tensión"), T("When a relationship is tense.", "Quando a relação fica tensa.", "Cuando la relación se tensa."), [
            w("argument", "argument", "discussão", "discusión"), w("blame", "blame", "culpa", "culpa"),
            w("forgive", "forgive", "perdoar", "perdonar"), w("depend", "depend", "depender", "depender"),
        ]),
        cat("verbs", "word", T("Getting along", "Conviver", "Convivir"), T("More relationship words.", "Mais palavras de relação.", "Más palabras de relación."), [
            w("introduce", "introduce", "apresentar", "presentar"), w("support", "support", "apoiar", "apoyar"),
            w("loyalty", "loyalty", "lealdade", "lealtad"), w("boundary", "boundary", "limite", "límite"),
        ]),
    ]),
    deck("b1_study", "B1", T("Studying", "Estudos", "Estudios"), [
        cat("work", "word", T("The work", "O trabalho", "El trabajo"), T("Pieces of a study task.", "Partes de uma tarefa de estudo.", "Partes de una tarea de estudio."), [
            w("research", "research", "pesquisa", "investigación"), w("essay", "essay", "redação", "redacción"),
            w("source", "source", "fonte", "fuente"), w("deadline", "deadline", "prazo", "plazo"),
        ]),
        cat("verbs", "word", T("Studying", "Estudar", "Estudiar"), T("What you do with the material.", "O que você faz com o material.", "Lo que haces con el material."), [
            w("review", "review", "revisar", "revisar"), w("revise", "revise", "reescrever", "reescribir"),
            w("memorize", "memorize", "memorizar", "memorizar"), w("understand", "understand", "entender", "entender"),
        ]),
        cat("state", "word", T("Focus", "Foco", "Enfoque"), T("How the studying goes.", "Como o estudo anda.", "Cómo va el estudio."), [
            w("focus", "focus", "foco", "enfoque"), w("distract", "distract", "distrair", "distraer"),
            w("improve", "improve", "melhorar", "mejorar"), w("struggle", "struggle", "dificuldade", "dificultad"),
        ]),
    ]),
    deck("b2_nuance", "B2", T("Nuance", "Nuance", "Matiz"), [
        cat("links", "word", T("Linking", "Ligação", "Enlace"), T("Words that join contrasting ideas.", "Palavras que ligam ideias contrastantes.", "Palabras que unen ideas contrastadas."), [
            w("although", "although", "embora", "aunque"), w("however", "however", "porém", "sin embargo"),
            w("despite", "despite", "apesar", "a pesar"), w("whereas", "whereas", "enquanto", "mientras"),
        ]),
        cat("verbs", "word", T("Implying", "Sugerir", "Sugerir"), T("Verbs for careful claims.", "Verbos para afirmações cuidadosas.", "Verbos para afirmaciones cuidadosas."), [
            w("tend", "tend", "tender", "tender"), w("imply", "imply", "insinuar", "insinuar"),
            w("assume", "assume", "supor", "suponer"), w("claim", "claim", "afirmar", "afirmar"),
        ]),
        cat("degree", "word", T("Degree", "Grau", "Grado"), T("Words that soften a statement.", "Palavras que suavizam uma frase.", "Palabras que suavizan una frase."), [
            w("rather", "rather", "um tanto", "algo"), w("quite", "quite", "bastante", "bastante"),
            w("fairly", "fairly", "razoavelmente", "relativamente"), w("slightly", "slightly", "levemente", "ligeramente"),
        ]),
    ]),
    deck("b2_argument", "B2", T("An Argument", "Um Argumento", "Un Argumento"), [
        cat("parts", "word", T("Parts", "Partes", "Partes"), T("Pieces of a reasoned argument.", "Partes de um argumento.", "Partes de un argumento."), [
            w("claim", "claim", "afirmação", "afirmación"), w("evidence", "evidence", "evidência", "evidencia"),
            w("premise", "premise", "premissa", "premisa"), w("conclusion", "conclusion", "conclusão", "conclusión"),
        ]),
        cat("flaws", "word", T("Flaws", "Falhas", "Fallos"), T("Weak spots in reasoning.", "Pontos fracos do raciocínio.", "Puntos débiles del razonamiento."), [
            w("bias", "bias", "viés", "sesgo"), w("assumption", "assumption", "suposição", "suposición"),
            w("fallacy", "fallacy", "falácia", "falacia"), w("exception", "exception", "exceção", "excepción"),
        ]),
        cat("links", "word", T("Therefore", "Portanto", "Por lo tanto"), T("Words that show a result or a contrast.", "Palavras de resultado ou contraste.", "Palabras de resultado o contraste."), [
            w("therefore", "therefore", "portanto", "por lo tanto"), w("nevertheless", "nevertheless", "contudo", "no obstante"),
            w("consequently", "consequently", "consequentemente", "en consecuencia"), w("meanwhile", "meanwhile", "enquanto isso", "mientras tanto"),
        ]),
    ]),
    deck("b2_tone", "B2", T("Tone", "Tom", "Tono"), [
        cat("styles", "word", T("Styles", "Estilos", "Estilos"), T("The tone of a sentence.", "O tom de uma frase.", "El tono de una frase."), [
            w("formal", "formal", "formal", "formal"), w("casual", "casual", "casual", "casual"),
            w("sarcastic", "sarcastic", "sarcástico", "sarcástico"), w("sincere", "sincere", "sincero", "sincero"),
        ]),
        cat("habits", "word", T("Habits", "Hábitos", "Hábitos"), T("How someone usually speaks.", "Como alguém costuma falar.", "Cómo suele hablar alguien."), [
            w("blunt", "blunt", "direto", "directo"), w("polite", "polite", "educado", "educado"),
            w("vague", "vague", "vago", "vago"), w("precise", "precise", "preciso", "preciso"),
        ]),
        cat("moves", "word", T("Adjusting", "Ajustar", "Ajustar"), T("Ways to change the force of a sentence.", "Jeitos de mudar a força da frase.", "Maneras de cambiar la fuerza de la frase."), [
            w("soften", "soften", "suavizar", "suavizar"), w("emphasize", "emphasize", "enfatizar", "enfatizar"),
            w("understate", "understate", "minimizar", "minimizar"), w("overstate", "overstate", "exagerar", "exagerar"),
        ]),
    ]),
    deck("b2_phrases", "B2", T("Linking Phrases", "Conectivos", "Conectores"), [
        cat("start", "word", T("Shifting", "Mudar", "Cambiar"), T("Phrases that change direction.", "Frases que mudam a direção.", "Frases que cambian la dirección."), [
            w("meanwhile", "meanwhile", "enquanto isso", "mientras tanto"), w("besides", "besides", "além disso", "además"),
            w("instead", "instead", "em vez disso", "en cambio"), w("otherwise", "otherwise", "caso contrário", "de lo contrario"),
        ]),
        cat("result", "word", T("Result", "Resultado", "Resultado"), T("Phrases that show a result.", "Frases que mostram um resultado.", "Frases que muestran un resultado."), [
            w("therefore", "therefore", "portanto", "por lo tanto"), w("thus", "thus", "assim", "así"),
            w("hence", "hence", "por isso", "por eso"), w("overall", "overall", "no geral", "en general"),
        ]),
        cat("stance", "word", T("Stance", "Posição", "Postura"), T("Phrases that show your stance.", "Frases que mostram a sua posição.", "Frases que muestran tu postura."), [
            w("admittedly", "admittedly", "é verdade que", "es cierto que"), w("arguably", "arguably", "pode-se dizer", "se puede decir"),
            w("namely", "namely", "isto é", "a saber"), w("regardless", "regardless", "mesmo assim", "aun así"),
        ]),
    ]),
]


def main():
    if len(DECKS) != 50:
        raise SystemExit(f"esperado 50 baralhos, veio {len(DECKS)}")
    lines = [
        "-- 50 baralhos extras. 12 deles têm uma categoria de ícone;",
        "-- com o baralho ilustrado que já existia, o catálogo fica em 13 de 55 (cerca de 24%).",
        "",
    ]
    icons = []
    seen = set()
    for index, (deck_id, level, titles, categories) in enumerate(DECKS):
        if deck_id in seen:
            raise SystemExit(f"id repetido {deck_id}")
        seen.add(deck_id)
        if len(categories) < 2:
            raise SystemExit(f"{deck_id} precisa de mais de uma categoria")
        medias = {item[1] for item in categories}
        if medias == {"icon"}:
            raise SystemExit(f"{deck_id} não pode ser só ícone")
        sort_order = 100 + index * 10
        lines.append(
            "INSERT INTO decks (id, level, max_moves, learning_language, sort_order) VALUES\n"
            f"\t('{deck_id}', '{level}', 40, NULL, {sort_order});"
        )
        lines.append("INSERT INTO deck_texts (deck_id, language_code, title) VALUES")
        lines.append(
            f"\t('{deck_id}', 'en', '{q(titles[0])}'), "
            f"('{deck_id}', 'pt_br', '{q(titles[1])}'), "
            f"('{deck_id}', 'es', '{q(titles[2])}');"
        )
        lines.append("INSERT INTO categories (id, deck_id, sort_order, media) VALUES")
        cat_rows = []
        for order, (slug, media, _, _, _) in enumerate(categories, start=1):
            cat_rows.append(f"\t('{deck_id}.{slug}', '{deck_id}', {order}, '{media}')")
        lines.append(",\n".join(cat_rows) + ";")
        lines.append("INSERT INTO category_texts (category_id, language_code, title, hint) VALUES")
        text_rows = []
        for slug, _, cat_titles, hints, _ in categories:
            cid = f"{deck_id}.{slug}"
            for code, title, hint in zip(("en", "pt_br", "es"), cat_titles, hints):
                text_rows.append(
                    f"\t('{cid}', '{code}', '{q(title)}', '{q(hint)}')"
                )
        lines.append(",\n".join(text_rows) + ";")
        lines.append("INSERT INTO cards (id, category_id, sort_order) VALUES")
        card_rows = []
        word_rows = []
        for slug, media, _, _, words in categories:
            for order, (word_slug, en, pt, es) in enumerate(words, start=1):
                card_id = f"{deck_id}.{word_slug}"
                card_rows.append(f"\t('{card_id}', '{deck_id}.{slug}', {order})")
                word_rows.append(
                    f"\t('{card_id}', 'en', '{q(en)}'), ('{card_id}', 'pt_br', '{q(pt)}'), ('{card_id}', 'es', '{q(es)}')"
                )
                if media == "icon":
                    icons.append({
                        "id": card_id,
                        "file": card_id.replace(".", "_") + ".png",
                        "prompt": PROMPTS[word_slug],
                    })
        lines.append(",\n".join(card_rows) + ";")
        lines.append("INSERT INTO card_texts (card_id, language_code, word) VALUES")
        lines.append(",\n".join(word_rows) + ";")
        lines.append("")
    SQL.write_text("\n".join(lines) + "\n", encoding="utf-8")
    MANIFEST.write_text(json.dumps(icons, ensure_ascii=False, indent=2), encoding="utf-8")
    illustrated = sum(1 for deck in DECKS if any(item[1] in ("icon", "image") for item in deck[3]))
    print(f"decks {len(DECKS)} illustrated {illustrated} icons {len(icons)}")
    print(SQL)


if __name__ == "__main__":
    main()
