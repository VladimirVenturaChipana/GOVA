import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/rendering.dart';
import 'package:gova/screens/inicio.dart';
import 'firebase_options.dart';
import 'package:gova/screens/login/login.dart';
import 'package:gova/theme/app_theme.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  debugPaintSizeEnabled = false;

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: .light,
      theme: AppTheme.lightTheme,
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Se produjo un error inesperado"));
          }
          if (snapshot.connectionState == .waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // Usuario no autenticado
          if (!snapshot.hasData) {
            return const LoginScreen();
          }
          // Usuario autenticado
          final user = snapshot.data!;
          return HomeScreen(userId: user.uid);
        },
      ),
    );
  }
}
