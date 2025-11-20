import 'package:isar/isar.dart';

part 'profesor.g.dart';

@Collection()
class Profesor {
  Id id = Isar.autoIncrement;
  late String nombre;
}