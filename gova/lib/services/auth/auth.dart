import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

Future<User?> loginWithGoogle() async {
  try {
    // 1. Inicializar GoogleSignIn (solo una vez)
    await GoogleSignIn.instance.initialize();

    // 2. Iniciar autenticación interactiva
    final GoogleSignInAccount account =
        await GoogleSignIn.instance.authenticate();

    // 3. Obtener el ID Token (ya no existe accessToken)
    final GoogleSignInAuthentication gAuth = account.authentication;

    final credential = GoogleAuthProvider.credential(idToken: gAuth.idToken);

    // 4. Iniciar sesión en Firebase
    final userCredential = await FirebaseAuth.instance.signInWithCredential(
      credential,
    );

    return userCredential.user;
  } catch (e) {
    return null;
  }
}

Future<void> logoutFromGoogle() async {
  await GoogleSignIn.instance.signOut();
  await FirebaseAuth.instance.signOut();
}
