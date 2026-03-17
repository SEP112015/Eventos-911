// Sebastian Pérez - MATRICULA
// Archivo 1 de 3 con nombre y matrícula visibles en el código.

class Evento {
  final int? id;
  final String fecha;
  final String titulo;
  final String descripcion;
  final String fotoPath;

  Evento({
    this.id,
    required this.fecha,
    required this.titulo,
    required this.descripcion,
    required this.fotoPath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fecha': fecha,
      'titulo': titulo,
      'descripcion': descripcion,
      'fotoPath': fotoPath,
    };
  }

  factory Evento.fromMap(Map<String, dynamic> map) {
    return Evento(
      id: map['id'],
      fecha: map['fecha'] ?? '',
      titulo: map['titulo'] ?? '',
      descripcion: map['descripcion'] ?? '',
      fotoPath: map['fotoPath'] ?? '',
    );
  }
}