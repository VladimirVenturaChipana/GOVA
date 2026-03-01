import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:gova/theme/spacing.dart';
import '../../screens/inventario/database/producto_service.dart';

class BottomSheetProducto extends StatefulWidget {
  final String idProducto;
  final String imagenUrl;
  final String imagenPath;
  final String nombreProducto;
  final String nombreCategoria;
  final String nombreMarca;
  final String unidadMedida;
  final String precio;
  final String stock;
  final String? descripcion;

  const BottomSheetProducto({
    super.key,
    required this.idProducto,
    required this.nombreProducto,
    required this.imagenUrl,
    required this.imagenPath,
    required this.nombreMarca,
    required this.nombreCategoria,
    required this.unidadMedida,
    required this.precio,
    required this.stock,
    this.descripcion,
  });

  @override
  State<BottomSheetProducto> createState() => _BottomSheetProductoState();
}

class _BottomSheetProductoState extends State<BottomSheetProducto> {
  late List<Map<String, String>> tablaDatos;

  @override
  void initState() {
    super.initState();

    tablaDatos = [
      {"texto": "Categoría", "valor": widget.nombreCategoria},
      {"texto": "Marca", "valor": widget.nombreMarca},
      {"texto": "Unidad de medida", "valor": widget.unidadMedida},
      {"texto": "Precio", "valor": widget.precio},
      {"texto": "Stock disponible", "valor": widget.stock},
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const .symmetric(horizontal: Spacing.md),
        child: Column(
          children: [
            // Nombre del producto
            Text(
              widget.nombreProducto,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: .justify,
              maxLines: 2,
              overflow: .clip,
            ),
            SizedBox(height: 16),
            // Imagen
            ClipRRect(
              borderRadius: .circular(12),
              child: Container(
                height: 160, // antes: 180.h
                width: .infinity,
                color: Colors.grey[100],
                child: Image.network(widget.imagenUrl, fit: .contain),
              ),
            ),
            SizedBox(height: 12),
            // TABLA DE DATOS
            Column(
              children: tablaDatos.map((fila) {
                return Padding(
                  padding: .symmetric(vertical: 5), // 5.h aprox
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        fila["texto"]!,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[700],
                          fontWeight: .w500,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          fila["valor"]!,
                          textAlign: .right,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(fontWeight: .w600),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 12),
            // DESCRIPCIÓN
            if (widget.descripcion != null && widget.descripcion!.isNotEmpty) ...[
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Descripción:",
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.descripcion!,
                textAlign: TextAlign.start,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
            Divider(),
            SizedBox(height: 8),
            // BOTONES
            Padding(
              padding: const .only(bottom: Spacing.md),
              child: Row(
                spacing: Spacing.sm,
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        await FirebaseStorage.instance
                            .ref(widget.imagenPath)
                            .delete();
                        await ProductoService().eliminarProducto(
                          widget.idProducto,
                        );
                        if (context.mounted) Navigator.pop(context);
                      },
                      icon: const Icon(Icons.delete_outline),
                      label: const Text("Eliminar"),
                      style: OutlinedButton.styleFrom(
                        iconColor: Colors.red,
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red, width: 2),
                      ),
                    ),
                  ),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text("Editar"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

