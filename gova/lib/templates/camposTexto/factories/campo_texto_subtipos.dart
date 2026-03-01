import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gova/theme/spacing.dart';
import '../clase_base/campo_texto.dart';

class CampoTextoFactory {
  // Campo de email
  static CampoTexto gmail({
    TextEditingController? controller,
    String label = 'Inserte su correo',
    String hint = '********@gmail.com',
    int? ancho,
  }) {
    return CampoTexto(
      ancho: ancho ?? 320,
      controller: controller,
      filtros: [
        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9.@]')),
        LengthLimitingTextInputFormatter(40),
      ],
      tipoTeclado: .emailAddress,
      textoEtiqueta: label,
      imagenIcono: const Icon(Icons.email_rounded, size: 24),
      promptText: hint,
      validador: _validarEmail,
    );
  }

  // Campo de contraseña
  static CampoTexto password({
    TextEditingController? controller,
    String label = 'Inserte contraseña',
    String hint = '********',
    bool obscureText = true,
    int? ancho,
  }) {
    return CampoTexto(
      ancho: ancho ?? 320,
      controller: controller,
      filtros: [
        FilteringTextInputFormatter.allow(
          RegExp(r'[a-zA-Z0-9!@#$%^&*()_+\-=\[\]{};:"\\|,.<>/?~]'),
        ),
      ],
      textoEtiqueta: label,
      imagenIcono: const Icon(Icons.lock_rounded, size: 24),
      promptText: hint,
      accionTeclado: TextInputAction.done,
      esObscuro: obscureText,
      validador: _validarPassword,
    );
  }

  // Campo de nombre
  static CampoTexto nombres({
    TextEditingController? controller,
    String label = 'Ingrese su nombre completo',
    String hint = 'Juan Pérez',
    int? ancho,
  }) {
    return CampoTexto(
      ancho: ancho ?? 320,
      controller: controller,
      filtros: [
        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]')),
        LengthLimitingTextInputFormatter(50),
      ],
      tipoTeclado: .name,
      textoEtiqueta: label,
      imagenIcono: const Icon(Icons.person_rounded, size: 24),
      promptText: hint,
      validador: _validarNombre,
    );
  }

  // Campo general
  static CampoTexto textoGeneral({
    TextEditingController? controller,
    String label = 'Titulo',
    String hint = 'Escriba aquí...',
    int maxLength = 200,
    int? ancho,
    int? lineas,
    Icon imagenIcono = const Icon(Icons.text_fields_rounded),
  }) {
    return CampoTexto(
      ancho: ancho ?? 320,
      controller: controller,
      filtros: [
        LengthLimitingTextInputFormatter(maxLength),
        FilteringTextInputFormatter.allow(
          RegExp(r'[a-zA-Z0-9áéíóúÁÉÍÓÚñÑ\s\.,]'),
        ),
      ],
      tipoTeclado: .text,
      textoEtiqueta: label,
      imagenIcono: imagenIcono,
      promptText: hint,
      lineas: lineas ?? 1,
      validador: _validarNombre,
    );
  }

  // Campo teléfono
  static CampoTexto telefono({
    TextEditingController? controller,
    String label = 'Teléfono',
    String hint = '(+51) 000-000-000',
    int? ancho,
  }) {
    return CampoTexto(
      ancho: ancho ?? 320,
      controller: controller,
      filtros: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(9),
      ],
      tipoTeclado: .phone,
      textoEtiqueta: label,
      imagenIcono: const Icon(Icons.phone_rounded, size: 24),
      promptText: hint,
      validador: _validarTelefono,
    );
  }

  // Campo precio
  static CampoTexto textoPrecio({
    TextEditingController? controller,
    String label = 'Precio',
    String hint = 'Ingrese el precio',
    int maxLength = 6,
    int? ancho,
    Icon imagenIcono = const Icon(Icons.attach_money_rounded),
  }) {
    return CampoTexto(
      ancho: ancho ?? 320,
      controller: controller,
      filtros: [
        LengthLimitingTextInputFormatter(maxLength),
        FilteringTextInputFormatter.allow(RegExp(r'^\d+(\.\d{0,2})?$')),
      ],
      tipoTeclado: const .numberWithOptions(decimal: true),
      textoEtiqueta: label,
      imagenIcono: imagenIcono,
      promptText: hint,
      validador: _validarPrecio,
    );
  }

  // Campo entero
  static CampoTexto textoEntero({
    TextEditingController? controller,
    String label = 'Número entero',
    String hint = 'Ingrese un número entero',
    int maxLength = 10,
    int? ancho,
    Icon imagenIcono = const Icon(Icons.numbers_rounded),
  }) {
    return CampoTexto(
      ancho: ancho ?? 320,
      controller: controller,
      filtros: [
        LengthLimitingTextInputFormatter(maxLength),
        FilteringTextInputFormatter.digitsOnly,
      ],
      tipoTeclado: .number,
      textoEtiqueta: label,
      imagenIcono: imagenIcono,
      promptText: hint,
      validador: _validarEntero,
    );
  }

  // ---------------- SELECTOR ----------------

  static Future<String?> _mostrarSelector(
    BuildContext context,
    String titulo,
    List<String> opciones,
  ) {
    opciones.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));

    final TextEditingController searchCtrl = TextEditingController();
    List<String> filtradas = List.from(opciones);

    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return SafeArea(
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.40,
                child: Column(
                  children: [
                    const SizedBox(height: Spacing.xxs),
                    // SearchBar 100% ancho
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SearchBar(
                        controller: searchCtrl,
                        hintText: "Buscar" + " $titulo".toLowerCase().replaceAll('*', ''),
                        leading: Icon(Icons.search, color: Theme.of(context).colorScheme.onSurface),
                        onChanged: (texto) {
                          setState(() {
                            filtradas = opciones
                                .where(
                                  (item) => item.toLowerCase().contains(
                                    texto.toLowerCase(),
                                  ),
                                ).toList();
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(),
                    Expanded(
                      child: filtradas.isEmpty
                          ? Center(
                              child: Text(
                                "No hay coincidencias",
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            )
                          : ListView.builder(
                              itemCount: filtradas.length,
                              itemBuilder: (_, i) {
                                return ListTile(
                                  title: Text(filtradas[i]),
                                  onTap: () =>
                                      Navigator.pop(context, filtradas[i]),
                                );
                              },
                            ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ------------- Campo con selector -------------

  static CampoTexto campoSelector({
    required BuildContext context,
    required TextEditingController controller,
    required String label,
    required String hint,
    required Icon icono,
    required List<String> opciones,
    int? ancho,
  }) {
    return CampoTexto(
      ancho: ancho ?? 320,
      controller: controller,
      textoEtiqueta: label,
      promptText: hint,
      imagenIcono: icono,
      suffix: IconButton(
        icon: const Icon(Icons.arrow_drop_down),
        onPressed: () async {
          final seleccion = await _mostrarSelector(context, label, opciones);
          if (seleccion != null) controller.text = seleccion;
        },
      ),
      validador: _validarNombre,
    );
  }

  // ---------------- VALIDADORES ----------------

  static String? _validarEmail(String? texto) {
    if (texto == null || texto.isEmpty) return "*Campo obligatorio";
    if (!texto.endsWith('@gmail.com')) return "Debe ser un correo Gmail";
    return null;
  }

  static String? _validarPassword(String? texto) {
    if (texto == null || texto.isEmpty) return "Campo obligatorio";
    if (texto.length < 8) return "Al menos 8 caracteres";
    return null;
  }

  static String? _validarNombre(String? texto) {
    if (texto == null || texto.isEmpty) return "*Campo obligatorio";
    return null;
  }

  static String? _validarTelefono(String? texto) {
    if (texto == null || texto.length != 9) return "Número inválido";
    return null;
  }

  static String? _validarPrecio(String? valor) {
    if (valor == null || valor.isEmpty) return 'Ingrese un precio';
    final num? p = num.tryParse(valor);
    if (p == null || p <= 0) return 'Precio inválido';
    return null;
  }

  static String? _validarEntero(String? valor) {
    if (valor == null || valor.isEmpty) return 'Ingrese un número';
    if (int.tryParse(valor) == null) return 'Número inválido';
    return null;
  }
}
