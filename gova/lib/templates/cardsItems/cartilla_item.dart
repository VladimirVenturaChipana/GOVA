import 'package:flutter/material.dart';
import 'package:gova/theme/app_theme.dart';
import 'package:gova/templates/cardsItems/stock_indicador.dart';
import 'package:gova/theme/spacing.dart';
import '../cardsItems/imagen_item.dart';

class CartillaItem extends StatelessWidget {
  final String imagenUrl;
  final String nombreProducto;
  final String nombreMarca;
  final String unidadMedida;
  final double precio;
  final int stock;

  const CartillaItem({
    super.key,
    required this.nombreProducto,
    required this.imagenUrl,
    required this.nombreMarca,
    required this.unidadMedida,
    required this.precio,
    required this.stock,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        children: [
          Expanded(
              child: Padding(
                padding: const .symmetric(horizontal: Spacing.lg, vertical: Spacing.xxs),
                child: Column(
                  spacing: Spacing.xxs,
                  crossAxisAlignment: .start,
                  children: [
                    Text(nombreProducto,
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLines: 1,
                      overflow: .ellipsis,
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(nombreMarca),
                        Text(unidadMedida),
                      ]
                    ),
                    Divider(),
                    Row(
                      mainAxisAlignment: .spaceAround,
                      children: [
                      Text("\$ ${precio.toString()}",
                        style: Theme.of(context).textTheme.bodyLarge,),
                      StockIndicador(stock: stock),
                      IconButton.filled(onPressed: () {}, icon: Icon(Icons.add_shopping_cart))
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ImagenItem(imagenUrl: imagenUrl)],
      ),
    );
  }
}
