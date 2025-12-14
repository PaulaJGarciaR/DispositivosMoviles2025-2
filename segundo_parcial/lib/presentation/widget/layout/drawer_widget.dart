import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:segundo_parcial/config/router/router.dart';
import 'package:segundo_parcial/presentation/screens/home/home_screen.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final drawerRoutes = routerConfig
        .where((e) => e.isVisible && e.name != HomeScreen.name)
        .toList();

    return Drawer(
      child: Column(
        children: [
          SizedBox(
            height: 200, 
            child: DrawerHeader(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: const BoxDecoration(
                color: Colors.deepPurple,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start, 
                children: const [
                  CircleAvatar(
                    radius: 38,
                    backgroundImage: NetworkImage(
                      "https://cdn.eldestapeweb.com/eldestape/102024/1729014922225/gatos-negros-gatos-blancos-1-jpg..webp?cw=720&ch=540&extw=jpg",
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Michell Natalia Cardenas Jimenez - 192128",
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Text(
                    "mncardenasj@ufpso.edu.co",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 9,
                    ),
                  ),

                  SizedBox(height: 6),

                  Text(
                    "Paula Johana Garcia Rodriguez - 192092",
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Text(
                    "pjgarciar@ufpso.edu.co",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 9,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ⬇️ RUTAS
          ...drawerRoutes.map(
            (e) => ListTile(
              leading: Icon(e.icon),
              title: Text(
                e.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                e.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () {
                Navigator.pop(context);
                final currentLocation =
                    GoRouterState.of(context).uri.toString();

                if (currentLocation != e.patch) {
                  context.go(e.patch);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
