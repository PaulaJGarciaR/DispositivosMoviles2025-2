import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LoginService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final _storage = FlutterSecureStorage();

  /// Inicia sesión con Firebase y guarda el token
  static Future<bool> signIn(String email, String password) async {
    try {
      // Login con Firebase Auth
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Obtener el ID token que usará el interceptor
      final idToken = await _auth.currentUser!.getIdToken();

      // Guardarlo de forma segura
      await _storage.write(key: "token", value: idToken);

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Deslogueo
  static Future<void> signOut() async {
    await _auth.signOut();
    await _storage.delete(key: "token");
  }
}