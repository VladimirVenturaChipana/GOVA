import 'package:cloud_firestore/cloud_firestore.dart';

class Producto {
  final String id;
  final String nombre;
  final String marca;
  final String categoria;
  final String unidad;
  final double precio;
  final int stock;
  final String? descripcion;
  final String imagenUrl; // URL almacenada en Firebase Database
  final String imagenPath; // Enlace directo del Storage
  final DateTime creadoEn;

  Producto({
    required this.id,
    required this.nombre,
    required this.marca,
    required this.categoria,
    required this.unidad,
    required this.precio,
    required this.stock,
    this.descripcion,
    required this.imagenUrl,
    required this.imagenPath,
    required this.creadoEn,
  });

  // Convertir a JSON (para guardar en Firebase)
  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'marca': marca,
      'categoria': categoria,
      'unidad': unidad,
      'precio': precio,
      'stock': stock,
      if (descripcion != null) 'descripcion': descripcion,
      'imagenUrl': imagenUrl,
      'imagenPath': imagenPath,
      'creadoEn': Timestamp.fromDate(creadoEn),
    };
  }

  // Crear objeto desde Firebase
  factory Producto.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return Producto(
      id: doc.id,
      nombre: data['nombre'] ?? '',
      marca: data['marca'] ?? '',
      categoria: data['categoria'] ?? '',
      unidad: data['unidad'] ?? '',
      precio: (data['precio'] ?? 0).toDouble(),
      stock: data['stock'] ?? 0,
      descripcion: data['descripcion'],
      imagenUrl: data['imagenUrl'] ?? '',
      imagenPath: data['imagenPath'] ?? '',
      creadoEn: (data['creadoEn'] as Timestamp).toDate(),
    );
  }
}
