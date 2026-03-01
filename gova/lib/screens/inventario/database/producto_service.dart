import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/producto.dart';

class ProductoService {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final FirebaseStorage storage = FirebaseStorage.instance;

  // SUBIR IMAGEN A STORAGE → devuelve URL pública
  Future<(String url, String path)> subirImagen(File file) async {
    try {
      final storageRef = FirebaseStorage.instance
          .ref()
          .child("productos")
          .child("prod_${DateTime.now().millisecondsSinceEpoch}.jpg");

      await storageRef.putFile(file);

      final url = await storageRef.getDownloadURL();
      final path = storageRef.fullPath; // ← Aquí se obtiene el path exacto

      return (url, path); // tuple de Dart
    } catch (e) {
      throw Exception("Error subiendo imagen: $e");
    }
  }

  // CREAR PRODUCTO
  Future<void> crearProducto(Producto p) async {
    await db.collection("productos").add(p.toJson());
  }

  // LEER PRODUCTOS
  Stream<List<Producto>> obtenerProductos() {
    return db
        .collection("productos")
        .orderBy("creadoEn", descending: true)
        .snapshots()
        .map(
          (snap) => snap.docs.map((doc) => Producto.fromDocument(doc)).toList(),
        );
  }

  // ACTUALIZAR PRODUCTO
  Future<void> actualizarProducto(String id, Map<String, dynamic> datos) async {
    await db.collection("productos").doc(id).update(datos);
  }

  // ELIMINAR PRODUCTO
  Future<void> eliminarImagen(String url) async {
    final ref = FirebaseStorage.instance.refFromURL(url);
    await ref.delete();
  }

  Future<void> eliminarProducto(String id) async {
    await db.collection("productos").doc(id).delete();
  }

  // Obtener listas
  Stream<Map<String, List<String>>> obtenerListasDinamicas() {
    return FirebaseFirestore.instance.collection("productos").snapshots().map((
      snapshot,
    ) {
      final categorias = <String>{};
      final marcas = <String>{};
      final unidades = <String>{};

      for (var doc in snapshot.docs) {
        final data = doc.data();

        categorias.add(data["categoria"]);
        marcas.add(data["marca"]);
        unidades.add(data["unidad"]);
      }

      return {
        "categorias": categorias.toList(),
        "marcas": marcas.toList(),
        "unidades": unidades.toList(),
      };
    });
  }
}
