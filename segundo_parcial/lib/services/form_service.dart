import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:segundo_parcial/model/form_data.dart';

class FormService {
  final CollectionReference forms =
      FirebaseFirestore.instance.collection("formularios");

  Future<void> saveForm(FormData data, String imageUrl) async {
    await forms.add({
      "nombre": data.nombre,
      "apellido": data.apellido,
      "imageUrl": imageUrl,
      "grado": data.grado,
      "genero": data.genero,
      "areasFavoritas": data.hobbies,
      "aceptaTerminos": data.aceptaTerminos,
      "timestamp": FieldValue.serverTimestamp(),
    });
  }
}
