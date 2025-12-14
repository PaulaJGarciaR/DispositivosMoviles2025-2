import 'package:go_router/go_router.dart';
import 'package:flutter/widgets.dart';


// Modelo para la configuración de rutas
class RouterModel {
  String name;
  GoRouterWidgetBuilder screen;
  String title;
  String patch;
  IconData icon;
  String description;
  bool isVisible;

  RouterModel({
    required this.name,
    required this.screen,
    required this.title,
    required this.patch,
    required this.icon,
    required this.description,
    this.isVisible = true,
  });
}