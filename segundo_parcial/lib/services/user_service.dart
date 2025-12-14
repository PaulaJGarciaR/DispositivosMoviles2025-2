import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserService {
  static final _auth = FirebaseAuth.instance;
  static final _db = FirebaseFirestore.instance;

  /// Obtiene los datos del usuario logueado (Auth + Firestore)
  static Future<Map<String, dynamic>?> getUserData() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    // Correo sacado desde Firebase Auth
    final authEmail = user.email ?? "";
    final uid = user.uid;

    // Datos adicionales desde Firestore
    final snap = await _db.collection("users").doc(uid).get();

    if (!snap.exists) {
      // Si no existe, devolvemos al menos el correo
      return {
        "email": authEmail,
        "name": "Sin nombre",
        "role": "Sin rol",
        "photoUrl": "",
      };
    }

    final firestoreData = snap.data()!;

    return {
      "email": authEmail,
      "name": firestoreData["name"] ?? "Sin nombre",
      "role": firestoreData["role"] ?? "Sin rol",
      "photoUrl": firestoreData["image"] ?? "",
    };
  }
}