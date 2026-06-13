import 'package:gamezone_store/models/videojuego.dart';

/// Servicio singleton para gestionar videojuegos en memoria.
/// Utiliza List<Map> en memoria según requisitos del laboratorio.
class GameService {
  GameService._();
  static final GameService instance = GameService._();

  /// Almacenamiento en memoria de videojuegos.
  final List<Map<String, dynamic>> _videojuegos = [];

  /// Lista de plataformas disponibles.
  static const List<String> plataformas = [
    'PS5',
    'Xbox Series X',
    'Nintendo Switch',
    'PC',
  ];

  /// Inicializa el servicio con videojuegos precargados.
  void inicializar() {
    if (_videojuegos.isNotEmpty) return;

    final iniciales = [
      Videojuego(
        id: '1',
        nombre: 'GTA VI',
        plataforma: 'PS5',
        genero: 'Acción / Aventura',
        precio: 69.99,
        stock: 45,
        imagenUrl:
            'https://upload.wikimedia.org/wikipedia/en/a/a5/Grand_Theft_Auto_V.png',
        descripcion:
            'La esperada nueva entrega de la saga Grand Theft Auto. Explora Vice City en una experiencia open world revolucionaria con gráficos de nueva generación.',
      ),
      Videojuego(
        id: '2',
        nombre: 'EA Sports FC 26',
        plataforma: 'Xbox Series X',
        genero: 'Deportes',
        precio: 59.99,
        stock: 80,
        imagenUrl:
            'https://cdn.cloudflare.steamstatic.com/steam/apps/2669320/header.jpg',
        descripcion:
            'El simulador de fútbol más realista del mercado. Modos Ultimate Team, Carrera y multijugador online con licencias oficiales de la temporada 2025-2026.',
      ),
      Videojuego(
        id: '3',
        nombre: 'Call of Duty: Black Ops 7',
        plataforma: 'PC',
        genero: 'Shooter / FPS',
        precio: 69.99,
        stock: 60,
        imagenUrl:
            'https://cdn.cloudflare.steamstatic.com/steam/apps/1938090/header.jpg',
        descripcion:
            'La séptima entrega de la saga Black Ops. Campaña cinematográfica, multijugador competitivo y modo Zombies con mecánicas renovadas.',
      ),
      Videojuego(
        id: '4',
        nombre: 'Minecraft',
        plataforma: 'Nintendo Switch',
        genero: 'Sandbox / Aventura',
        precio: 26.99,
        stock: 120,
        imagenUrl:
            'https://cdn.cloudflare.steamstatic.com/steam/apps/1672970/header.jpg',
        descripcion:
            'Construye, explora y sobrevive en un mundo infinito de bloques. Modo creativo y supervivencia con actualizaciones constantes y multijugador.',
      ),
      Videojuego(
        id: '5',
        nombre: 'Elden Ring',
        plataforma: 'PS5',
        genero: 'RPG / Acción',
        precio: 49.99,
        stock: 35,
        imagenUrl:
            'https://cdn.cloudflare.steamstatic.com/steam/apps/1245620/header.jpg',
        descripcion:
            'RPG de acción épico creado por FromSoftware y George R.R. Martin. Explora las Tierras Intermedias en un vasto mundo abierto lleno de misterios.',
      ),
      Videojuego(
        id: '6',
        nombre: 'The Legend of Zelda: Tears of the Kingdom',
        plataforma: 'Nintendo Switch',
        genero: 'Aventura / Acción',
        precio: 59.99,
        stock: 55,
        imagenUrl:
            'https://upload.wikimedia.org/wikipedia/en/f/fb/The_Legend_of_Zelda_Tears_of_the_Kingdom.jpg',
        descripcion:
            'Link emprende una aventura por Hyrule y los cielos. Nuevas habilidades, dungeons innovadores y una historia que continúa Breath of the Wild.',
      ),
    ];

    for (final juego in iniciales) {
      _videojuegos.add(juego.toMap());
    }
  }

  /// Obtiene todos los videojuegos como objetos Videojuego.
  List<Videojuego> obtenerTodos() {
    return _videojuegos.map((map) => Videojuego.fromMap(map)).toList();
  }

  /// Obtiene la lista cruda Map para requisitos académicos.
  List<Map<String, dynamic>> obtenerListaMap() {
    return List.unmodifiable(_videojuegos);
  }

  /// Cantidad total de videojuegos registrados.
  int get cantidad => _videojuegos.length;

  /// Agrega un nuevo videojuego.
  void agregar(Videojuego videojuego) {
    _videojuegos.add(videojuego.toMap());
  }

  /// Actualiza un videojuego existente por ID.
  void actualizar(Videojuego videojuego) {
    final index = _videojuegos.indexWhere((v) => v['id'] == videojuego.id);
    if (index != -1) {
      _videojuegos[index] = videojuego.toMap();
    }
  }

  /// Elimina un videojuego por ID.
  void eliminar(String id) {
    _videojuegos.removeWhere((v) => v['id'] == id);
  }

  /// Busca videojuegos por nombre, plataforma o género.
  List<Videojuego> buscar(String query) {
    if (query.trim().isEmpty) return obtenerTodos();
    final q = query.toLowerCase();
    return _videojuegos
        .map((map) => Videojuego.fromMap(map))
        .where(
          (v) =>
              v.nombre.toLowerCase().contains(q) ||
              v.plataforma.toLowerCase().contains(q) ||
              v.genero.toLowerCase().contains(q),
        )
        .toList();
  }

  /// Genera un ID único para nuevos videojuegos.
  String generarId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}
