import 'package:isar/isar.dart';

part 'notas.g.dart';

@collection
class Notas {
  Id id = Isar.autoIncrement;
  
  late int estudianteId;
  late int asignaturaId;
  late int actividadId;
  late double nota;
  String? comentarios;
  DateTime? fechaCalificacion;
  
  // Constructor
  Notas();
  
  // Constructor con parámetros
  Notas.create({
    required this.estudianteId,
    required this.asignaturaId,
    required this.actividadId,
    required this.nota,
    this.comentarios,
    DateTime? fechaCalificacion,
  }) : fechaCalificacion = fechaCalificacion ?? DateTime.now();
}
