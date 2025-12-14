import 'package:flutter/material.dart';
import 'package:segundo_parcial/model/form_data.dart';
import 'package:segundo_parcial/services/form_service.dart';

class FormatScreen extends StatefulWidget {
  const FormatScreen({super.key});

  @override
  State<FormatScreen> createState() => _FormatScreenState();
}

class _FormatScreenState extends State<FormatScreen> {
  final _formKey = GlobalKey<FormState>();
  final _formService = FormService();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();

  String? _selectedGrade;
  String _gender = "Femenino";
  bool _acceptedTerms = false;
  bool _isSubmitting = false;

  bool _matematicas = false;
  bool _espanol = false;
  bool _ciencias = false;
  bool _sociales = false;
  bool _artistica = false;
  bool _ingles = false;

  static const Color pastelPurple = Color(0xFFC3ADFF);
  static const Color pastelMint = Color(0xFFE0FFF4);
  static const Color pastelPink = Color(0xFFFFC7BA);

  bool _validarAreas() =>
      _matematicas ||
      _espanol ||
      _ciencias ||
      _sociales ||
      _artistica ||
      _ingles;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Text(
              "Formulario de registro",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: pastelPurple,
              ),
            ),
            Container(
              margin: const EdgeInsets.all(50),
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                border: Border.all(color: pastelPurple, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              constraints: const BoxConstraints(maxWidth: 600),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: "Nombre",
                        icon: Icon(Icons.person, color: pastelPurple),
                      ),
                      validator: (v) => v!.isEmpty ? "Ingrese su nombre" : null,
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      controller: _lastNameController,
                      decoration: const InputDecoration(
                        labelText: "Apellido",
                        icon: Icon(Icons.person_outline, color: pastelPurple),
                      ),
                      validator: (v) => v!.isEmpty ? "Ingrese su apellido" : null,
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      controller: _imageUrlController,
                      decoration: const InputDecoration(
                        labelText: "URL de la imagen",
                        icon: Icon(Icons.image, color: pastelPurple),
                        hintText: "https://...",
                      ),
                    ),

                    const SizedBox(height: 15),

                    DropdownButtonFormField<String>(
                      value: _selectedGrade,
                      decoration: const InputDecoration(
                        labelText: "Grado",
                        icon: Icon(Icons.school, color: pastelMint),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: "Primaria",
                          child: Text("Primaria"),
                        ),
                        DropdownMenuItem(
                          value: "Bachillerato",
                          child: Text("Bachillerato"),
                        ),
                        DropdownMenuItem(
                          value: "Universitario",
                          child: Text("Universitario"),
                        ),
                      ],
                      onChanged: (v) => setState(() => _selectedGrade = v),
                      validator: (v) => v == null ? "Seleccione un grado" : null,
                    ),

                    const SizedBox(height: 20),

                    RadioListTile(
                      title: const Text("Femenino"),
                      value: "Femenino",
                      groupValue: _gender,
                      onChanged: (v) => setState(() => _gender = v!),
                      activeColor: pastelPink,
                    ),
                    RadioListTile(
                      title: const Text("Masculino"),
                      value: "Masculino",
                      groupValue: _gender,
                      onChanged: (v) => setState(() => _gender = v!),
                      activeColor: pastelPink,
                    ),

                    CheckboxListTile(
                      title: const Text("Matemáticas"),
                      value: _matematicas,
                      onChanged: (v) => setState(() => _matematicas = v!),
                    ),
                    CheckboxListTile(
                      title: const Text("Español"),
                      value: _espanol,
                      onChanged: (v) => setState(() => _espanol = v!),
                    ),
                    CheckboxListTile(
                      title: const Text("Ciencias"),
                      value: _ciencias,
                      onChanged: (v) => setState(() => _ciencias = v!),
                    ),
                    CheckboxListTile(
                      title: const Text("Sociales"),
                      value: _sociales,
                      onChanged: (v) => setState(() => _sociales = v!),
                    ),
                    CheckboxListTile(
                      title: const Text("Artística"),
                      value: _artistica,
                      onChanged: (v) => setState(() => _artistica = v!),
                    ),
                    CheckboxListTile(
                      title: const Text("Inglés"),
                      value: _ingles,
                      onChanged: (v) => setState(() => _ingles = v!),
                    ),

                    SwitchListTile(
                      title: const Text("Acepto términos"),
                      value: _acceptedTerms,
                      onChanged: (v) => setState(() => _acceptedTerms = v),
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton(
                      onPressed: _isSubmitting
                          ? null
                          : () async {
                              if (!_formKey.currentState!.validate() ||
                                  !_acceptedTerms ||
                                  !_validarAreas())
                                return;

                              setState(() => _isSubmitting = true);

                              final data = FormData(
                                nombre: _nameController.text.trim(),
                                apellido: _lastNameController.text.trim(),
                                grado: _selectedGrade!,
                                genero: _gender,
                                hobbies: [
                                  if (_matematicas) "Matemáticas",
                                  if (_espanol) "Español",
                                  if (_ciencias) "Ciencias",
                                  if (_sociales) "Sociales",
                                  if (_artistica) "Artística",
                                  if (_ingles) "Inglés",
                                ],
                                aceptaTerminos: _acceptedTerms, imageUrl: '',
                              );

                              await _formService.saveForm(
                                data,
                                _imageUrlController.text.trim(),
                              );

                              if (!mounted) return;

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Formulario enviado con éxito"),
                                ),
                              );

                              _formKey.currentState!.reset();
                              _nameController.clear();
                              _lastNameController.clear();
                              _imageUrlController.clear();

                              setState(() {
                                _selectedGrade = null;
                                _acceptedTerms = false;
                                _gender = "Femenino";
                                _matematicas = false;
                                _espanol = false;
                                _ciencias = false;
                                _sociales = false;
                                _artistica = false;
                                _ingles = false;
                                _isSubmitting = false;
                              });
                            },
                      child: const Text("Enviar"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}