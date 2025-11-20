import 'package:flutter/material.dart';
import 'package:easygrades/models/app_database.dart';
import 'package:easygrades/models/profesor.dart';
import 'package:easygrades/models/asignaturas.dart';
import 'package:easygrades/models/estudiantes.dart';
import 'package:easygrades/models/actividades.dart';
import 'package:easygrades/models/notas.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    print('🚀 Iniciando prueba del sistema de notas...');
    
    // Inicializar base de datos
    await AppDatabase.initIsar();
    print('✅ Base de datos inicializada');
    
    // Crear datos de ejemplo para pruebas
    await _crearDatosEjemplo();
    
    // Probar funcionalidad de notas
    await _probarFuncionalidadNotas();
    
    print('🎉 ¡Todas las pruebas completadas exitosamente!');
    
  } catch (e) {
    print('❌ Error durante las pruebas: $e');
  }
}

Future<void> _crearDatosEjemplo() async {
  print('\n📚 Creando datos de ejemplo...');
  
  // Crear profesor si no existe
  final profesorExistente = await AppDatabase.getProfesor();
  if (profesorExistente == null) {
    await AppDatabase.saveProfesor('Prof. María García', 'maria@escuela.edu');
    print('👩‍🏫 Profesor creado');
  }
  
  // Crear asignatura
  final profesor = await AppDatabase.getProfesor();
  await AppDatabase.saveAsignatura('Matemáticas Avanzadas', profesor!.id);
  final asignaturas = await AppDatabase.getAllAsignaturas();
  final matematicas = asignaturas.first;
  print('📖 Asignatura creada: ${matematicas.nombre}');
  
  // Crear estudiantes
  final estudiante1 = await AppDatabase.saveEstudiante('Ana Rodríguez');
  final estudiante2 = await AppDatabase.saveEstudiante('Carlos Martínez');
  final estudiante3 = await AppDatabase.saveEstudiante('Sofía López');
  print('👥 Estudiantes creados: Ana, Carlos, Sofía');
  
  // Inscribir estudiantes en la asignatura
  await AppDatabase.inscribirEstudianteEnAsignatura(estudiante1.id, matematicas.id);
  await AppDatabase.inscribirEstudianteEnAsignatura(estudiante2.id, matematicas.id);
  await AppDatabase.inscribirEstudianteEnAsignatura(estudiante3.id, matematicas.id);
  print('📝 Estudiantes inscritos en ${matematicas.nombre}');
  
  // Crear actividades
  await AppDatabase.saveActividad('Primer Examen', matematicas.id, tipo: 'Examen', descripcion: 'Examen de funciones y derivadas');
  await AppDatabase.saveActividad('Quiz Límites', matematicas.id, tipo: 'Quiz', descripcion: 'Evaluación rápida de límites');
  await AppDatabase.saveActividad('Taller Integrales', matematicas.id, tipo: 'Taller', descripcion: 'Práctica de integrales definidas e indefinidas');
  await AppDatabase.saveActividad('Proyecto Final', matematicas.id, tipo: 'Proyecto', descripcion: 'Proyecto de aplicación de cálculo integral');
  print('📋 Actividades creadas: Examen, Quiz, Taller, Proyecto');
}

Future<void> _probarFuncionalidadNotas() async {
  print('\n🔍 Probando funcionalidad de notas...');
  
  // Obtener datos
  final estudiantes = await AppDatabase.getAllEstudiantes();
  final actividades = await AppDatabase.getAllActividades();
  final asignaturas = await AppDatabase.getAllAsignaturas();
  
  final ana = estudiantes.firstWhere((e) => e.nombre.contains('Ana'));
  final carlos = estudiantes.firstWhere((e) => e.nombre.contains('Carlos'));
  final sofia = estudiantes.firstWhere((e) => e.nombre.contains('Sofía'));
  final matematicas = asignaturas.first;
  
  // Agregar notas para Ana
  print('\n📊 Agregando notas para Ana...');
  for (int i = 0; i < actividades.length; i++) {
    final actividad = actividades[i];
    final nota = 4.5 - (i * 0.3); // 4.5, 4.2, 3.9, 3.6
    await AppDatabase.saveNota(
      ana.id, 
      matematicas.id, 
      actividad.id, 
      nota,
      comentarios: 'Excelente trabajo en ${actividad.nombre}',
    );
    print('  ✏️ ${actividad.nombre}: ${nota.toStringAsFixed(1)}');
  }
  
  // Agregar notas para Carlos
  print('\n📊 Agregando notas para Carlos...');
  for (int i = 0; i < actividades.length - 1; i++) { // Le falta una nota
    final actividad = actividades[i];
    final nota = 3.8 - (i * 0.2); // 3.8, 3.6, 3.4
    await AppDatabase.saveNota(
      carlos.id, 
      matematicas.id, 
      actividad.id, 
      nota,
      comentarios: 'Buen desempeño, sigue así',
    );
    print('  ✏️ ${actividad.nombre}: ${nota.toStringAsFixed(1)}');
  }
  
  // Agregar notas para Sofía (solo algunas)
  print('\n📊 Agregando notas para Sofía...');
  for (int i = 0; i < 2; i++) { // Solo las primeras dos actividades
    final actividad = actividades[i];
    final nota = 5.0 - (i * 0.1); // 5.0, 4.9
    await AppDatabase.saveNota(
      sofia.id, 
      matematicas.id, 
      actividad.id, 
      nota,
      comentarios: 'Excelente dominio del tema',
    );
    print('  ✏️ ${actividad.nombre}: ${nota.toStringAsFixed(1)}');
  }
  
  // Calcular y mostrar promedios
  print('\n📈 Calculando promedios...');
  final promedioAna = await AppDatabase.getPromedioEstudianteAsignatura(ana.id, matematicas.id);
  final promedioCarlos = await AppDatabase.getPromedioEstudianteAsignatura(carlos.id, matematicas.id);
  final promedioSofia = await AppDatabase.getPromedioEstudianteAsignatura(sofia.id, matematicas.id);
  
  print('  📊 Ana: ${promedioAna.toStringAsFixed(2)}');
  print('  📊 Carlos: ${promedioCarlos.toStringAsFixed(2)}');
  print('  📊 Sofía: ${promedioSofia.toStringAsFixed(2)}');
  
  // Promedio general de la asignatura
  final promedioGeneral = await AppDatabase.getPromedioAsignatura(matematicas.id);
  print('  📊 Promedio general de ${matematicas.nombre}: ${promedioGeneral.toStringAsFixed(2)}');
  
  // Probar actualización de nota
  print('\n✏️ Actualizando nota de Ana en el primer examen...');
  await AppDatabase.saveNota(
    ana.id, 
    matematicas.id, 
    actividades[0].id, 
    4.8,
    comentarios: 'Nota actualizada - Revisión adicional',
  );
  
  final nuevoPromedioAna = await AppDatabase.getPromedioEstudianteAsignatura(ana.id, matematicas.id);
  print('  📊 Nuevo promedio de Ana: ${nuevoPromedioAna.toStringAsFixed(2)}');
  
  // Mostrar todas las notas
  print('\n📋 Resumen de todas las notas:');
  final todasLasNotas = await AppDatabase.getAllNotas();
  for (final nota in todasLasNotas) {
    final estudiante = estudiantes.firstWhere((e) => e.id == nota.estudianteId);
    final actividad = actividades.firstWhere((a) => a.id == nota.actividadId);
    print('  • ${estudiante.nombre} - ${actividad.nombre}: ${nota.nota.toStringAsFixed(1)}');
  }
  
  print('\n✅ Pruebas de funcionalidad de notas completadas');
}
