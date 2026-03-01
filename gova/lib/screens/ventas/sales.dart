import 'package:flutter/material.dart';

class SalesScreen
 extends StatefulWidget {
  const SalesScreen
({super.key});

  @override
  State<StatefulWidget> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<SalesScreen
> {

  @override
  Widget build(context) {
    return const Center(child: Text("Sección de ventas"));

  }
}