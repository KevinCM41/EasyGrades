import 'package:easygrades/presentation/screen/main_screen.dart';
import 'package:easygrades/presentation/screen/agregar_estudiantes_screen.dart';
import 'package:easygrades/presentation/screen/agregar_asignaturas_screen.dart';
import 'package:easygrades/presentation/screen/cursos_screen.dart';
import 'package:easygrades/presentation/screen/actividades_screen.dart' as nueva_actividades;
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'main',
      builder: (context, state) => const MainScreen(),
    ),
    GoRoute(
      path: '/cursos',
      name: 'cursos',
      builder: (context, state) => const CursosScreen(),
    ),
    GoRoute(
      path: '/estudiantes',
      name: 'estudiantes',
      builder: (context, state) => const EstudiantesScreen(),
    ),
    GoRoute(
      path: '/asignaturas',
      name: 'asignaturas',
      builder: (context, state) => const AsignaturasScreen(),
    ),
    GoRoute(
      path: '/actividades',
      name: 'actividades',
      builder: (context, state) => const nueva_actividades.ActividadesScreen(),
    ),
  ],
);

