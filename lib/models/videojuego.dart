/// Modelo de datos para representar un videojuego en GameZone Store.
class Videojuego {
  final String id;
  final String nombre;
  final String plataforma;
  final String genero;
  final double precio;
  final int stock;
  final String imagenUrl;
  final String descripcion;

  const Videojuego({
    required this.id,
    required this.nombre,
    required this.plataforma,
    required this.genero,
    required this.precio,
    required this.stock,
    required this.imagenUrl,
    required this.descripcion,
  });

  /// Convierte el videojuego a Map para almacenamiento en memoria.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'plataforma': plataforma,
      'genero': genero,
      'precio': precio,
      'stock': stock,
      'imagenUrl': imagenUrl,
      'descripcion': descripcion,
    };
  }

  /// Crea un Videojuego desde un Map.
  factory Videojuego.fromMap(Map<String, dynamic> map) {
    return Videojuego(
      id: map['id'] as String,
      nombre: map['nombre'] as String,
      plataforma: map['plataforma'] as String,
      genero: map['genero'] as String,
      precio: (map['precio'] as num).toDouble(),
      stock: map['stock'] as int,
      imagenUrl: map['imagenUrl'] as String,
      descripcion: map['descripcion'] as String,
    );
  }

  /// Crea una copia con campos modificados (útil para edición).
  Videojuego copyWith({
    String? id,
    String? nombre,
    String? plataforma,
    String? genero,
    double? precio,
    int? stock,
    String? imagenUrl,
    String? descripcion,
  }) {
    return Videojuego(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      plataforma: plataforma ?? this.plataforma,
      genero: genero ?? this.genero,
      precio: precio ?? this.precio,
      stock: stock ?? this.stock,
      imagenUrl: imagenUrl ?? this.imagenUrl,
      descripcion: descripcion ?? this.descripcion,
    );
  }

  /// Descripción corta para las tarjetas (máximo 80 caracteres).
  String get descripcionCorta {
    if (descripcion.length <= 80) return descripcion;
    return '${descripcion.substring(0, 77)}...';
  }
}
