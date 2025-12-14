import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LoginService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final _storage = FlutterSecureStorage();

  /// Inicia sesión con Firebase y guarda el token + refresh token
  static Future<bool> signIn(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Obtener el token válido
      final idToken = await credential.user!.getIdToken(true);

      // Guardarlo en Secure Storage
      await _storage.write(key: "token", value: idToken);

      // También guardamos uid por si lo necesitas
      await _storage.write(key: "uid", value: credential.user!.uid);

      return true;
    } catch (e) {
      print("Login error: $e");
      return false;
    }
  }

  /// Obtiene token válido (renovándolo si ya expiró)
  static Future<String?> getValidToken() async {
    try {
      final token = await _auth.currentUser?.getIdToken(true);
      if (token != null) {
        await _storage.write(key: "token", value: token);
      }
      return token;
    } catch (_) {
      return null;
    }
  }

  /// Cerrar sesión
  static Future<void> signOut() async {
    await _auth.signOut();
    await _storage.delete(key: "token");
    await _storage.delete(key: "uid");
  }
}