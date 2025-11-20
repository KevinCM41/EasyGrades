import 'package:isar/isar.dart';

part 'actividades.g.dart';

@Collection()
class Actividades {
  Id id = Isar.autoIncrement;
  late int asignaturaId;
  late String nombre;
  String? tipo; // Taller, Quiz, Examen, Actividad en Clase, Proyecto, Tarea
  String? descripcion; // Descripción opcional de la actividad
  double? porcentaje; // Porcentaje de peso en la calificación final (0.0 a 100.0)
}