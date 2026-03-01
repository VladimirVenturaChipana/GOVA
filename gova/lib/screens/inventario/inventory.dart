import 'package:flutter/material.dart';
import 'package:gova/templates/bottomSheet/bottom_sheet_producto.dart';
import 'package:gova/templates/cardsItems/cartilla_item.dart';
import 'package:gova/templates/forms/crear_producto.dart';
import 'models/producto.dart';
import 'database/producto_service.dart';
import 'package:gova/theme/spacing.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {

  late final Stream<List<Producto>> _productosStream;

  @override
  void initState() {
    super.initState();
    _productosStream = ProductoService().obtenerProductos();
  }

  // Agrupar productos por categoría
  Map<String, List<Producto>> agruparPorCategoria(List<Producto> productos) {
    final mapa = <String, List<Producto>>{};
    for (var p in productos) {
      mapa.putIfAbsent(p.categoria, () => []);
      mapa[p.categoria]!.add(p);
    }
    return mapa;
  }

  TextEditingController searchCtrl = TextEditingController();
  String query = "";

  PersistentBottomSheetController? _controller;

  void _showProductDetail(BuildContext context, Producto p) {
    if (_controller != null) {
      try {
        _controller!.close();
      } catch (_) {}
      _controller = null;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (_) => BottomSheetProducto(
        idProducto: p.id,
        nombreProducto: p.nombre,
        imagenUrl: p.imagenUrl,
        imagenPath: p.imagenPath,
        nombreMarca: p.marca,
        nombreCategoria: p.categoria,
        unidadMedida: p.unidad,
        precio: p.precio.toString(),
        stock: p.stock.toString(),
        descripcion: p.descripcion,
      ),
    );
  }

  void _showCreateProductScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => const CrearProductoPage(),
      ),
    );
  }

  @override
  Widget build(context) {
    final media = MediaQuery.of(context);
    final isLandscape = media.orientation == .landscape;
    final width = media.size.width;

    // Breakpoints responsivos
    double aspect;
    if (width >= 400) {
      aspect = 0.60; // Pixel, pantallas amplias
    } else if (width >= 360) {
      aspect = 0.55; // Honor X7c, Samsung A14, gama media
    } else {
      aspect = 0.85; // Muy pequeñas
    }

    final scaffold = Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateProductScreen(context),
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: .symmetric(
          horizontal: isLandscape ? Spacing.xs : Spacing.sm,
          vertical: isLandscape ? Spacing.xxs : Spacing.sm,
        ),
        child: Column(
          children: [
            const SizedBox(height: Spacing.xxs),
            SearchBar(
              hintText: "Busque sus artículos",
              leading: Icon(
                Icons.search,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              onChanged: (value) {
                setState(() => query = value.toLowerCase().trim());
              },
            ),
            const SizedBox(height: Spacing.md),
            Expanded(
              child: StreamBuilder<List<Producto>>(
                stream: _productosStream,
                builder: (_, snapshot) {
                  if (snapshot.connectionState == .waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text("No hay productos aún"));
                  }

                  List<Producto> productos = snapshot.data!;

                  if (query.isNotEmpty) {
                    productos = productos.where((p) {
                      final txt = query;
                      return p.nombre.toLowerCase().contains(txt) ||
                          p.marca.toLowerCase().contains(txt) ||
                          p.categoria.toLowerCase().contains(txt);
                    }).toList();
                  }

                  if (productos.isEmpty) {
                    return const Center(
                      child: Text("No se encontraron productos"),
                    );
                  }

                  final categoriasMap = agruparPorCategoria(productos);

                  return CustomScrollView(
                    slivers: [
                      SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            return CartillaItem(
                              nombreProducto: productos[index].nombre,
                              imagenUrl: productos[index].imagenUrl,
                              nombreMarca: productos[index].marca,
                              unidadMedida: productos[index].unidad,
                              precio: productos[index].precio,
                              stock: productos[index].stock
                            );
                          },
                          childCount: productos.length,
                        ),
                      ),
                    ]
                  );
                },
              ),
            ),
          ],
        ),
      ),


    );

    return isLandscape ? SafeArea(child: scaffold) : scaffold;
  }
}