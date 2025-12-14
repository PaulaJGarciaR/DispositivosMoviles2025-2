import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:segundo_parcial/presentation/screens/admin/layout.dart';
import 'package:segundo_parcial/config/router/router_model.dart';
import 'package:segundo_parcial/presentation/screens/admin/user/user_screen.dart';
import 'package:segundo_parcial/presentation/screens/admin/register/register_screen.dart';
import 'package:segundo_parcial/presentation/screens/characters/character_screen.dart';
import 'package:segundo_parcial/presentation/screens/home/home_screen.dart';
import 'package:segundo_parcial/presentation/screens/form/form_screen.dart';
import 'package:segundo_parcial/presentation/screens/profile/profile_screen.dart';


final routerConfig = <RouterModel> [
  RouterModel(
    name: HomeScreen.name, 
    screen: (context, state) => const HomeScreen(), 
    title: "Home", 
    patch: '/', 
    icon: Icons.home, 
    description: 'Esta es la pantalla de inicio'
  ),
  RouterModel(
    name: CharacterScreen.name, 
    screen: (context, state) => const CharacterScreen(),
    title: "Characters", 
    patch: '/characters', 
    icon: Icons.person, 
    description: 'Este es el listado de personajes'
  ),
  RouterModel(
    name: FormScreen.name, 
    screen: (context, state) => const FormScreen(),
    title: "Form", 
    patch: '/form', 
    icon: Icons.format_align_center, 
    description: 'Este es el formulario'
  ),
  RouterModel(
    name: ProfileScreen.name, 
    screen: (context, state) => const ProfileScreen(),
    title: "Profile", 
    patch: '/profile', 
    icon: Icons.account_circle, 
    description: 'Perfil del usuario'
  ),
];

final router = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return Layout(child: child);
      },
      routes: <GoRoute>[
        GoRoute(
          path: "/admin/user",
          name: "adminUser",
          builder: (context, state) {
            return UserScreen();
          },
        ),
        GoRoute(
          path: "/admin/register",
          name: "adminRegister",
          builder: (context, state) {
            return RegisterScreen();
          },
        )
      ]
    ),
    ...routerConfig.map((e) => GoRoute(path: e.patch, builder: e.screen,name: e.name,))
  ]
);