import 'dart:io';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gova/theme/spacing.dart';
import 'package:image_picker/image_picker.dart';
import '../../screens/inventario/database/producto_service.dart';
import '../../screens/inventario/models/producto.dart';
import 'package:gova/templates/camposTexto/factories/campo_texto_subtipos.dart';

class CrearProductoPage extends StatefulWidget {
  const CrearProductoPage({super.key});

  @override
  State<CrearProductoPage> createState() => _CrearProductoPageState();
}

class _CrearProductoPageState extends State<CrearProductoPage> {
  // Controladores
  final TextEditingController nombreCtrl = TextEditingController();
  final TextEditingController marcaCtrl = TextEditingController();
  final TextEditingController categoriaCtrl = TextEditingController();
  final TextEditingController precioCtrl = TextEditingController();
  final TextEditingController unidadCtrl = TextEditingController();
  final TextEditingController stockCtrl = TextEditingController();
  final TextEditingController descCtrl = TextEditingController();

  // Listas dinámicas desde Firestore
  List<String> listaCategorias = [];
  List<String> listaMarcas = [];
  List<String> listaUnidades = [];

  // Imagen
  final ImagePicker _picker = ImagePicker();
  File? imagenSeleccionada;

  // Manejo de stream
  StreamSubscription? _subProductos;

  final ProductoService productoService = ProductoService();

  @override
  void initState() {
    super.initState();

    // Suscripción al stream con protección async
    _subProductos = productoService.obtenerProductos().listen((productos) {
      if (!mounted) return;
      setState(() {
        listaCategorias = productos.map((p) => p.categoria).toSet().toList();
        listaMarcas = productos.map((p) => p.marca).toSet().toList();
        listaUnidades = productos.map((p) => p.unidad).toSet().toList();
      });
    });
  }

  @override
  void dispose() {
    _subProductos?.cancel(); // siempre cancelar
    super.dispose();
  }

  Future<void> _seleccionarImagen() async {
    final XFile? img = await _picker.pickImage(
      source: .gallery,
      imageQuality: 85,
    );

    if (!mounted) return;

    if (img != null) {
      setState(() => imagenSeleccionada = File(img.path));
    }
  }

  bool _faltanCampos() {
    return nombreCtrl.text.isEmpty ||
        marcaCtrl.text.isEmpty ||
        categoriaCtrl.text.isEmpty ||
        precioCtrl.text.isEmpty ||
        unidadCtrl.text.isEmpty ||
        stockCtrl.text.isEmpty ||
        imagenSeleccionada == null;
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final isLandscape = media.orientation == .landscape;

    final page = Scaffold(
      appBar: AppBar(title: Text("Cree su item", style: Theme.of(context).textTheme.titleLarge)),
      body: Center(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: .symmetric(
                horizontal: isLandscape ? constraints.maxWidth * 0.10 : 24,
                vertical: 16,
              ),
              child: Column(
                crossAxisAlignment: .center,
                children: [
                  const SizedBox(height: Spacing.xs),
                  CampoTextoFactory.textoGeneral(
                    controller: nombreCtrl,
                    hint: "Hoja bond A4",
                    label: "Producto*",
                  ),
                  const SizedBox(height: Spacing.xl

),
                  CampoTextoFactory.campoSelector(
                    context: context,
                    controller: marcaCtrl,
                    label: "Marca*",
                    hint: "Millenium",
                    icono: const Icon(Icons.branding_watermark),
                    opciones: listaMarcas,
                  ),
                  const SizedBox(height: Spacing.xl

),
                  CampoTextoFactory.campoSelector(
                    context: context,
                    controller: categoriaCtrl,
                    label: "Categoría*",
                    hint: "Papelería",
                    icono: const Icon(Icons.category_rounded),
                    opciones: listaCategorias,
                  ),
                  const SizedBox(height: Spacing.xl

),
                  Row(
                    crossAxisAlignment: .start,
                    children: [
                      Expanded(
                        child: CampoTextoFactory.textoPrecio(
                          controller: precioCtrl,
                          maxLength: 7,
                          hint: "20.0",
                          label: "Precio*",
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CampoTextoFactory.campoSelector(
                          context: context,
                          controller: unidadCtrl,
                          label: "Unidad*",
                          hint: "Paquete",
                          icono: const Icon(Icons.scale_rounded),
                          opciones: listaUnidades,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: Spacing.xl

),
                  CampoTextoFactory.textoEntero(
                    maxLength: 4,
                    controller: stockCtrl,
                    hint: "50",
                    label: "Stock inicial*",
                    imagenIcono: const Icon(Icons.warehouse_rounded),
                  ),
                  const SizedBox(height: Spacing.xl

),
                  CampoTextoFactory.textoGeneral(
                    controller: descCtrl,
                    label: "Descripción",
                    hint:
                        "Paquete de 500 hojas Bond A4 con gramaje 75. Ideal para oficinas.",
                    lineas: 5,
                  ),
                  SizedBox(height: Spacing.sm),
                  TextButton.icon(
                    onPressed: _seleccionarImagen,
                    icon: const Icon(Icons.photo_library_outlined),
                    label: const Text("Seleccionar imagen"),
                  ),
        
                  if (imagenSeleccionada != null) ...[
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: .circular(10),
                      child: Image.file(
                        imagenSeleccionada!,
                        width: .infinity,
                        height: 180,
                        fit: .cover,
                      ),
                    ),
                  ],
                  SizedBox(height: Spacing.sm),
                  ElevatedButton(
                    onPressed: () async {
                      if (_faltanCampos()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Complete todos los campos"),
                            showCloseIcon: true,
                          ),
                        );
                        return;
                      }
                      try {
                        final (urlImagen, imagePath) = await productoService
                            .subirImagen(imagenSeleccionada!);
        
                        final nuevoProducto = Producto(
                          id: "",
                          nombre: nombreCtrl.text.trim(),
                          marca: marcaCtrl.text.trim(),
                          categoria: categoriaCtrl.text.trim(),
                          unidad: unidadCtrl.text.trim(),
                          precio: .parse(precioCtrl.text.trim()),
                          stock: .parse(stockCtrl.text.trim()),
                          descripcion: descCtrl.text.trim(),
                          imagenUrl: urlImagen,
                          imagenPath: imagePath,
                          creadoEn: .now(),
                        );
        
                        await productoService.crearProducto(nuevoProducto);
        
                        if (!context.mounted) return;
                        Navigator.pop(context);
                      } catch (e) {
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Error al crear producto: $e")),
                        );
                      }
                    },
                    child: const Text("Crear Producto"),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
    return isLandscape ? SafeArea(child: page) : page;
  }
}
