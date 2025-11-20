import 'package:isar/isar.dart';

part 'asignaturas.g.dart';

@Collection()
class Asignaturas {
  Id id = Isar.autoIncrement;  
  late int profesorId;         
  late String nombre;
}