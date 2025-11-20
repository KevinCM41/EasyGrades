import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:easygrades/models/profesor.dart';
import 'package:easygrades/models/asignaturas.dart';
import 'package:easygrades/models/estudiantes.dart';
import 'package:easygrades/models/actividades.dart';
import 'package:easygrades/models/estudiante_asignatura.dart';
import 'package:easygrades/models/notas.dart';

class AppDatabase {
  static Isar? _isar;

  static Future<void> initIsar() async {
    if (_isar != null) return;
    
    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [
        ProfesorSchema,
        AsignaturasSchema,
        EstudianteSchema,
        ActividadesSchema,
        EstudianteAsignaturaSchema,
        NotasSchema,
      ],
      directory: dir.path,
    );
  }

  // === MÉTODOS PARA PROFESOR ===
  
  static Future<Profesor?> getProfesor() async {
    final profesores = await _isar!.profesors.where().findAll();
    return profesores.isNotEmpty ? profesores.first : null;
  }

  static Future<void> saveProfesor(String nombre, [String? email]) async {
    await _isar!.writeTxn(() async {
      final profesorExistente = await getProfesor();
      if (profesorExistente != null) {
        profesorExistente.nombre = nombre;
        await _isar!.profesors.put(profesorExistente);
      } else {
        final nuevoProfesor = Profesor()
          ..nombre = nombre;
        await _isar!.profesors.put(nuevoProfesor);
      }
    });
  }

  // === MÉTODOS PARA ASIGNATURAS ===
  
  static Future<List<Asignaturas>> getAllAsignaturas() async {
    return await _isar!.asignaturas.where().findAll();
  }

  static Future<void> saveAsignatura(String nombre, int profesorId) async {
    await _isar!.writeTxn(() async {
      final asignatura = Asignaturas()
        ..nombre = nombre
        ..profesorId = profesorId;
      await _isar!.asignaturas.put(asignatura);
    });
  }

  static Future<void> updateAsignatura(Asignaturas asignatura) async {
    await _isar!.writeTxn(() async {
      await _isar!.asignaturas.put(asignatura);
    });
  }

  static Future<void> deleteAsignatura(Id asignaturaId) async {
    await _isar!.writeTxn(() async {
      await _isar!.asignaturas.delete(asignaturaId);
    });
  }

  // === MÉTODOS PARA ESTUDIANTES ===
  
  static Future<List<Estudiante>> getAllEstudiantes() async {
    return await _isar!.estudiantes.where().findAll();
  }

  static Future<Estudiante> saveEstudiante(String nombre) async {
    final estudiante = Estudiante()
      ..nombre = nombre
      ..fechaCreacion = DateTime.now();
    
    await _isar!.writeTxn(() async {
      await _isar!.estudiantes.put(estudiante);
    });
    
    return estudiante;
  }

  static Future<void> updateEstudiante(Estudiante estudiante) async {
    await _isar!.writeTxn(() async {
      await _isar!.estudiantes.put(estudiante);
    });
  }

  static Future<void> deleteEstudiante(Id estudianteId) async {
    await _isar!.writeTxn(() async {
      final relaciones = await _isar!.estudianteAsignaturas
          .filter()
          .estudianteIdEqualTo(estudianteId)
          .findAll();
      
      for (final relacion in relaciones) {
        await _isar!.estudianteAsignaturas.delete(relacion.id);
      }
      
      await _isar!.estudiantes.delete(estudianteId);
    });
  }

  // === MÉTODOS PARA RELACIÓN ESTUDIANTE-ASIGNATURA ===
  
  static Future<void> inscribirEstudianteEnAsignatura(int estudianteId, int asignaturaId) async {
    await _isar!.writeTxn(() async {
      final relacion = EstudianteAsignatura()
        ..estudianteId = estudianteId
        ..asignaturaId = asignaturaId;
      await _isar!.estudianteAsignaturas.put(relacion);
    });
  }

  static Future<void> desinscribirEstudianteDeAsignatura(int estudianteId, int asignaturaId) async {
    await _isar!.writeTxn(() async {
      final relacion = await _isar!.estudianteAsignaturas
          .filter()
          .estudianteIdEqualTo(estudianteId)
          .and()
          .asignaturaIdEqualTo(asignaturaId)
          .findFirst();
      
      if (relacion != null) {
        await _isar!.estudianteAsignaturas.delete(relacion.id);
      }
    });
  }

  static Future<List<Asignaturas>> getAsignaturasByEstudiante(int estudianteId) async {
    final relaciones = await _isar!.estudianteAsignaturas
        .filter()
        .estudianteIdEqualTo(estudianteId)
        .findAll();
    
    final asignaturaIds = relaciones.map((r) => r.asignaturaId).toList();
    
    final asignaturas = <Asignaturas>[];
    for (final id in asignaturaIds) {
      final asignatura = await _isar!.asignaturas.get(id);
      if (asignatura != null) {
        asignaturas.add(asignatura);
      }
    }
    
    return asignaturas;
  }

  static Future<List<Estudiante>> getEstudiantesByAsignatura(int asignaturaId) async {
    final relaciones = await _isar!.estudianteAsignaturas
        .filter()
        .asignaturaIdEqualTo(asignaturaId)
        .findAll();
    
    final estudianteIds = relaciones.map((r) => r.estudianteId).toList();
    
    final estudiantes = <Estudiante>[];
    for (final id in estudianteIds) {
      final estudiante = await _isar!.estudiantes.get(id);
      if (estudiante != null) {
        estudiantes.add(estudiante);
      }
    }
    
    return estudiantes;
  }

  // === MÉTODOS PARA ACTIVIDADES ===
  
  static Future<List<Actividades>> getAllActividades() async {
    return await _isar!.actividades.where().findAll();
  }

  static Future<List<Actividades>> getActividadesByAsignatura(int asignaturaId) async {
    return await _isar!.actividades.filter().asignaturaIdEqualTo(asignaturaId).findAll();
  }

  static Future<void> saveActividad(String nombre, int asignaturaId, {String? tipo, String? descripcion, double? porcentaje}) async {
    await _isar!.writeTxn(() async {
      final actividad = Actividades()
        ..nombre = nombre
        ..asignaturaId = asignaturaId
        ..tipo = tipo
        ..descripcion = descripcion
        ..porcentaje = porcentaje;
      await _isar!.actividades.put(actividad);
    });
  }

  static Future<void> updateActividad(Actividades actividad) async {
    await _isar!.writeTxn(() async {
      await _isar!.actividades.put(actividad);
    });
  }

  static Future<void> deleteActividad(Id actividadId) async {
    await _isar!.writeTxn(() async {
      await _isar!.actividades.delete(actividadId);
    });
  }

  static Future<void> deleteActividadesByAsignatura(int asignaturaId) async {
    await _isar!.writeTxn(() async {
      final actividades = await _isar!.actividades.filter().asignaturaIdEqualTo(asignaturaId).findAll();
      final ids = actividades.map((e) => e.id).toList();
      await _isar!.actividades.deleteAll(ids);
    });
  }

  static Future<void> deleteEstudiantesByAsignatura(int asignaturaId) async {
    await _isar!.writeTxn(() async {
      final inscripciones = await _isar!.estudianteAsignaturas
          .filter()
          .asignaturaIdEqualTo(asignaturaId)
          .findAll();
      final ids = inscripciones.map((e) => e.id).toList();
      await _isar!.estudianteAsignaturas.deleteAll(ids);
    });
  }

  // === MÉTODOS PARA NOTAS ===
  
  static Future<void> saveNota(int estudianteId, int asignaturaId, int actividadId, double nota, {String? comentarios}) async {
    await _isar!.writeTxn(() async {
      final notaExistente = await _isar!.notas
          .filter()
          .estudianteIdEqualTo(estudianteId)
          .and()
          .asignaturaIdEqualTo(asignaturaId)
          .and()
          .actividadIdEqualTo(actividadId)
          .findFirst();

      if (notaExistente != null) {
        notaExistente.nota = nota;
        notaExistente.comentarios = comentarios;
        notaExistente.fechaCalificacion = DateTime.now();
        await _isar!.notas.put(notaExistente);
      } else {
        final nuevaNota = Notas.create(
          estudianteId: estudianteId,
          asignaturaId: asignaturaId,
          actividadId: actividadId,
          nota: nota,
          comentarios: comentarios,
        );
        await _isar!.notas.put(nuevaNota);
      }
    });
  }

  static Future<List<Notas>> getAllNotas() async {
    return await _isar!.notas.where().findAll();
  }

  static Future<List<Notas>> getNotasByEstudiante(int estudianteId) async {
    return await _isar!.notas
        .filter()
        .estudianteIdEqualTo(estudianteId)
        .findAll();
  }

  static Future<List<Notas>> getNotasByAsignatura(int asignaturaId) async {
    return await _isar!.notas
        .filter()
        .asignaturaIdEqualTo(asignaturaId)
        .findAll();
  }

  static Future<List<Notas>> getNotasByEstudianteAsignatura(int estudianteId, int asignaturaId) async {
    return await _isar!.notas
        .filter()
        .estudianteIdEqualTo(estudianteId)
        .and()
        .asignaturaIdEqualTo(asignaturaId)
        .findAll();
  }

  static Future<Notas?> getNotaByEstudianteActividad(int estudianteId, int actividadId) async {
    return await _isar!.notas
        .filter()
        .estudianteIdEqualTo(estudianteId)
        .and()
        .actividadIdEqualTo(actividadId)
        .findFirst();
  }

  static Future<void> updateNota(Notas nota) async {
    await _isar!.writeTxn(() async {
      nota.fechaCalificacion = DateTime.now();
      await _isar!.notas.put(nota);
    });
  }

  static Future<void> deleteNota(Id notaId) async {
    await _isar!.writeTxn(() async {
      await _isar!.notas.delete(notaId);
    });
  }

  static Future<void> deleteNotasByEstudiante(int estudianteId) async {
    await _isar!.writeTxn(() async {
      final notas = await _isar!.notas.filter().estudianteIdEqualTo(estudianteId).findAll();
      final ids = notas.map((e) => e.id).toList();
      await _isar!.notas.deleteAll(ids);
    });
  }

  static Future<void> deleteNotasByAsignatura(int asignaturaId) async {
    await _isar!.writeTxn(() async {
      final notas = await _isar!.notas.filter().asignaturaIdEqualTo(asignaturaId).findAll();
      final ids = notas.map((e) => e.id).toList();
      await _isar!.notas.deleteAll(ids);
    });
  }

  static Future<void> deleteNotasByActividad(int actividadId) async {
    await _isar!.writeTxn(() async {
      final notas = await _isar!.notas.filter().actividadIdEqualTo(actividadId).findAll();
      final ids = notas.map((e) => e.id).toList();
      await _isar!.notas.deleteAll(ids);
    });
  }

  // Calcular promedio de un estudiante en una asignatura (ponderado por porcentajes)
  static Future<double> getPromedioEstudianteAsignatura(int estudianteId, int asignaturaId) async {
    final notas = await getNotasByEstudianteAsignatura(estudianteId, asignaturaId);
    if (notas.isEmpty) return 0.0;

    final actividades = await getActividadesByAsignatura(asignaturaId);
    final actividadesMap = {for (var a in actividades) a.id: a};

    double sumaNotas = 0.0;
    double sumaPorcentajes = 0.0;

    for (final nota in notas) {
      final actividad = actividadesMap[nota.actividadId];
      final porcentaje = actividad?.porcentaje ?? 0.0;
      
      if (porcentaje > 0) {
        sumaNotas += nota.nota * (porcentaje / 100.0);
        sumaPorcentajes += porcentaje / 100.0;
      }
    }

    if (sumaPorcentajes == 0.0) {
      return notas.fold<double>(0.0, (suma, nota) => suma + nota.nota) / notas.length;
    }

    return sumaPorcentajes > 0 ? sumaNotas / sumaPorcentajes : 0.0;
  }

  // Calcular promedio de una asignatura
  static Future<double> getPromedioAsignatura(int asignaturaId) async {
    final estudiantes = await getEstudiantesByAsignatura(asignaturaId);
    if (estudiantes.isEmpty) return 0.0;

    double sumaPromedios = 0.0;
    int count = 0;

    for (final estudiante in estudiantes) {
      final promedio = await getPromedioEstudianteAsignatura(estudiante.id, asignaturaId);
      if (promedio > 0) {
        sumaPromedios += promedio;
        count++;
      }
    }

    return count > 0 ? sumaPromedios / count : 0.0;
  }

  // Obtener total de porcentajes asignados en una asignatura
  static Future<double> getTotalPorcentajesAsignatura(int asignaturaId) async {
    final actividades = await getActividadesByAsignatura(asignaturaId);
    return actividades.fold<double>(0.0, (total, actividad) => total + (actividad.porcentaje ?? 0.0));
  }

  // Verificar si los porcentajes suman 100%
  static Future<bool> porcentajesValidos(int asignaturaId) async {
    final total = await getTotalPorcentajesAsignatura(asignaturaId);
    return (total >= 99.0 && total <= 101.0);
  }

  static Future<bool> isFirstTime() async {
    final profesor = await getProfesor();
    return profesor == null;
  }
}
