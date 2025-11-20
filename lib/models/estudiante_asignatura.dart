import 'package:isar/isar.dart';

part 'estudiante_asignatura.g.dart';

@Collection()
class EstudianteAsignatura {
  Id id = Isar.autoIncrement;
  late int estudianteId;    // Referencia al estudiante
  late int asignaturaId;    // Referencia a la asignatura
  DateTime fechaInscripcion = DateTime.now(); // Fecha cuando se inscribió
  
  // Índices para búsquedas eficientes
  @Index()
  int get estudianteIdIndex => estudianteId;
  
  @Index()
  int get asignaturaIdIndex => asignaturaId;
  
  // Índice compuesto para evitar duplicados
  @Index(unique: true, composite: [CompositeIndex('asignaturaId')])
  int get estudianteAsignaturaIndex => estudianteId;
}