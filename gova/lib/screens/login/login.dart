import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gova/services/auth/auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;

  final List<Map<String, String>> slides = [
    {
      "img":
          "https://www.shutterstock.com/image-photo/consult-investment-team-stock-market-600nw-2301157493.jpg",
      "text": "GESTIONE",
    },
    {
      "img":
          "https://img.freepik.com/foto-gratis/gran-almacen-mujer-casco-protector-blanco-tableta-pie-gran-almacen-industrial-pasillo-estanterias-altas-mercancias_259150-56920.jpg?semt=ais_hybrid&w=740&q=80",
      "text": "ORGANICE",
    },
    {
      "img":
          "https://img.freepik.com/foto-gratis/compras-familiares-mascarilla_23-2149565243.jpg?semt=ais_hybrid&w=740&q=80",
      "text": "VENDA",
    },
    {
      "img":
          "https://images.pexels.com/photos/5922204/pexels-photo-5922204.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "text": "APRENDA",
    },
  ];

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      _currentPage = (_currentPage + 1) % slides.length;

      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: slides.length,
            itemBuilder: (context, index) {
              final slide = slides[index];
              return Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(slide["img"]!, fit: BoxFit.cover),
                  Container(color: const Color.fromARGB(170, 0, 0, 0)),
                  Center(
                    child: Text(
                      slide["text"]!,
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                  ),
                ],
              );
            },
          ),

          Positioned.fill(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final maxHeight = constraints.maxHeight;
                final maxWidth = constraints.maxWidth;

                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: maxWidth * 0.10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "Bienvenido a GOVA",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      SizedBox(height: maxHeight * 0.02),
                      const Divider(),
                      SizedBox(height: maxHeight * 0.02),
                      ElevatedButton.icon(
                        onPressed: () => loginWithGoogle(),
                        icon: const Icon(Icons.login, color: Colors.white),
                        label: const Text(
                          "Continuar con Google",
                        ),
                      ),
                      SizedBox(height: maxHeight * 0.05),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
