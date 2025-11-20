import 'package:isar/isar.dart';

part 'estudiantes.g.dart';

@Collection()
class Estudiante {
  Id id = Isar.autoIncrement;
  late String nombre;
  DateTime fechaCreacion = DateTime.now(); // Fecha de creación del registro
}