import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CampoTexto extends StatefulWidget {
  final String textoEtiqueta;
  final Icon? imagenIcono;
  final String promptText;
  final TextInputAction accionTeclado;
  final TextInputType tipoTeclado;
  final int ancho; // opcional, pero no se usa responsivamente
  final int lineas;
  final List<TextInputFormatter>? filtros;
  final bool esObscuro;
  final Widget? suffix;
  final TextEditingController? controller;
  final String? Function(String?)? validador;

  const CampoTexto({
    super.key,
    required this.textoEtiqueta,
    required this.promptText,
    this.imagenIcono,
    this.accionTeclado = .next,
    this.tipoTeclado = .text,
    this.ancho = 320,
    this.lineas = 1,
    this.filtros,
    this.esObscuro = false,
    this.suffix,
    this.controller,
    this.validador,
  });

  @override
  State<CampoTexto> createState() => _CamposTextoState();
}

class _CamposTextoState extends State<CampoTexto> {
  late TextEditingController _controller;
  bool mostrarContrasena = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: .infinity,
      child: TextFormField(
        minLines: 1,
        maxLines: widget.lineas,
        controller: _controller,
        obscureText: widget.esObscuro && !mostrarContrasena,
        validator: widget.validador,
        textInputAction: widget.accionTeclado,
        keyboardType: widget.tipoTeclado,
        autovalidateMode: .onUserInteraction,
        inputFormatters: widget.filtros,
        decoration: InputDecoration(
          hintText: widget.promptText,
          labelText: widget.textoEtiqueta,

          // 🔹 Ícono prefijo opcional (sin tamaños artificiales)
          prefixIcon: widget.imagenIcono != null
              ? Padding(
                  padding: const .symmetric(horizontal: 8.0),
                  child: widget.imagenIcono,
                )
              : null,

          // 🔹 Mostrar icono de ver/ocultar contraseña
          suffixIcon: widget.esObscuro
              ? IconButton(
                  icon: Icon(
                    mostrarContrasena
                        ? Icons.visibility_rounded
                        : Icons.visibility_off_rounded,
                    size: 22, // Tamaño estándar, NO responsivo
                  ),
                  onPressed: () {
                    setState(() {
                      mostrarContrasena = !mostrarContrasena;
                    });
                  },
                )
              : widget.suffix,
        ),
      ),
    );
  }
}
