import 'dart:io';
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:easygrades/models/app_database.dart';
import 'package:easygrades/models/asignaturas.dart';
import 'package:easygrades/models/profesor.dart';

class PDFService {
  /// Genera un PDF con la lista de estudiantes y sus notas para una asignatura
  static Future<Uint8List> generarReporteAsignatura(Asignaturas asignatura) async {
    final pdf = pw.Document();
    
    // Obtener datos necesarios
    final estudiantes = await AppDatabase.getEstudiantesByAsignatura(asignatura.id);
    final profesor = await AppDatabase.getProfesor(); // Solo hay un profesor en el sistema
    final actividades = await AppDatabase.getActividadesByAsignatura(asignatura.id);
    
    // Crear lista de datos de estudiantes con sus promedios
    List<Map<String, dynamic>> datosEstudiantes = [];
    
    for (final estudiante in estudiantes) {
      final promedio = await AppDatabase.getPromedioEstudianteAsignatura(
        estudiante.id, 
        asignatura.id
      );
      
      // Obtener notas por actividad
      Map<String, double> notasPorActividad = {};
      for (final actividad in actividades) {
        final nota = await AppDatabase.getNotaByEstudianteActividad(
          estudiante.id, 
          actividad.id
        );
        if (nota != null) {
          notasPorActividad[actividad.nombre] = nota.nota;
        }
      }
      
      datosEstudiantes.add({
        'nombre': estudiante.nombre,
        'promedio': promedio,
        'notas': notasPorActividad,
      });
    }
    
    // Ordenar estudiantes por promedio (mayor a menor)
    datosEstudiantes.sort((a, b) => (b['promedio'] as double).compareTo(a['promedio'] as double));
    
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        header: (context) => _buildHeader(asignatura, profesor),
        footer: (context) => _buildFooter(context),
        build: (context) => [
          _buildResumenGeneral(datosEstudiantes.length, actividades.length),
          pw.SizedBox(height: 20),
          _buildResumenActividades(actividades),
          pw.SizedBox(height: 20),
          _buildTablaEstudiantes(datosEstudiantes, actividades),
          pw.SizedBox(height: 20),
          _buildEstadisticas(datosEstudiantes),
        ],
      ),
    );
    
    return pdf.save();
  }
  
  /// Construye el header del PDF
  static pw.Widget _buildHeader(Asignaturas asignatura, Profesor? profesor) {
    return pw.Container(
      padding: const pw.EdgeInsets.only(bottom: 20),
      decoration: const pw.BoxDecoration(
        border: pw.Border(
          bottom: pw.BorderSide(width: 2, color: PdfColors.blue900),
        ),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'REPORTE DE CALIFICACIONES',
                style: pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 8),
              pw.Text(
                asignatura.nombre,
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              if (profesor != null) ...[
                pw.SizedBox(height: 4),
                pw.Text(
                  'Profesor: ${profesor.nombre}',
                  style: const pw.TextStyle(
                    fontSize: 12,
                    color: PdfColors.grey700,
                  ),
                ),
              ],
            ],
          ),
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.Text(
                'Fecha: ${DateTime.now().day.toString().padLeft(2, '0')}/${DateTime.now().month.toString().padLeft(2, '0')}/${DateTime.now().year}',
                style: const pw.TextStyle(
                  fontSize: 10,
                  color: PdfColors.grey600,
                ),
              ),
              pw.Text(
                'EasyGrades',
                style: pw.TextStyle(
                  fontSize: 10,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.blue900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  /// Construye el footer del PDF
  static pw.Widget _buildFooter(pw.Context context) {
    return pw.Container(
      alignment: pw.Alignment.centerRight,
      padding: const pw.EdgeInsets.only(top: 10),
      decoration: const pw.BoxDecoration(
        border: pw.Border(
          top: pw.BorderSide(width: 1, color: PdfColors.grey300),
        ),
      ),
      child: pw.Text(
        'Página ${context.pageNumber} de ${context.pagesCount}',
        style: const pw.TextStyle(
          fontSize: 10,
          color: PdfColors.grey600,
        ),
      ),
    );
  }
  
  /// Construye un resumen general
  static pw.Widget _buildResumenGeneral(int totalEstudiantes, int totalActividades) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(16),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
        children: [
          pw.Column(
            children: [
              pw.Text(
                '$totalEstudiantes',
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.blue900,
                ),
              ),
              pw.Text(
                'Estudiantes',
                style: const pw.TextStyle(
                  fontSize: 12,
                  color: PdfColors.grey700,
                ),
              ),
            ],
          ),
          pw.Column(
            children: [
              pw.Text(
                '$totalActividades',
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.green700,
                ),
              ),
              pw.Text(
                'Actividades',
                style: const pw.TextStyle(
                  fontSize: 12,
                  color: PdfColors.grey700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  /// Construye un resumen de las actividades del curso
  static pw.Widget _buildResumenActividades(List actividades) {
    if (actividades.isEmpty) {
      return pw.Container(
        padding: const pw.EdgeInsets.all(16),
        decoration: pw.BoxDecoration(
          color: PdfColors.orange100,
          borderRadius: pw.BorderRadius.circular(8),
        ),
        child: pw.Text(
          'No hay actividades registradas para este curso',
          style: const pw.TextStyle(
            fontSize: 12,
            color: PdfColors.orange900,
          ),
        ),
      );
    }

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'ACTIVIDADES DEL CURSO',
          style: pw.TextStyle(
            fontSize: 14,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.blue900,
          ),
        ),
        pw.SizedBox(height: 10),
        pw.Container(
          padding: const pw.EdgeInsets.all(12),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: PdfColors.grey300),
            borderRadius: pw.BorderRadius.circular(8),
          ),
          child: pw.Wrap(
            spacing: 20,
            runSpacing: 10,
            children: actividades.map((actividad) {
              final tienePortcentaje = actividad.porcentaje != null && actividad.porcentaje > 0;
              return pw.Container(
                padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: pw.BoxDecoration(
                  color: tienePortcentaje ? PdfColors.blue50 : PdfColors.grey100,
                  borderRadius: pw.BorderRadius.circular(4),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      _truncateText(actividad.nombre, 15),
                      style: pw.TextStyle(
                        fontSize: 10,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.Text(
                      actividad.tipo ?? 'Sin tipo',
                      style: const pw.TextStyle(
                        fontSize: 8,
                        color: PdfColors.grey600,
                      ),
                    ),
                    if (tienePortcentaje) ...[
                      pw.Text(
                        '${actividad.porcentaje!.toStringAsFixed(1)}%',
                        style: pw.TextStyle(
                          fontSize: 8,
                          color: PdfColors.blue700,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
  
  /// Construye la tabla de estudiantes con actividades detalladas
  static pw.Widget _buildTablaEstudiantes(
    List<Map<String, dynamic>> datosEstudiantes,
    List actividades,
  ) {
    if (datosEstudiantes.isEmpty) {
      return pw.Text('No hay estudiantes matriculados en este curso.');
    }

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'LISTA DE ESTUDIANTES Y CALIFICACIONES DETALLADAS',
          style: pw.TextStyle(
            fontSize: 14,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.blue900,
          ),
        ),
        pw.SizedBox(height: 10),
        
        // Crear tabla dinámica según el número de actividades
        _buildTablaDinamica(datosEstudiantes, actividades),
      ],
    );
  }
  
  /// Construye tabla dinámica según el número de actividades
  static pw.Widget _buildTablaDinamica(
    List<Map<String, dynamic>> datosEstudiantes,
    List actividades,
  ) {
    // Definir anchos de columna dinámicamente
    Map<int, pw.TableColumnWidth> columnWidths = {
      0: const pw.FixedColumnWidth(30), // #
      1: const pw.FlexColumnWidth(3),   // Nombre
    };
    
    // Agregar columnas para cada actividad
    for (int i = 0; i < actividades.length; i++) {
      columnWidths[i + 2] = const pw.FixedColumnWidth(50);
    }
    
    // Columna para promedio y estado
    columnWidths[actividades.length + 2] = const pw.FixedColumnWidth(60); // Promedio
    columnWidths[actividades.length + 3] = const pw.FixedColumnWidth(80); // Estado
    
    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.grey300),
      columnWidths: columnWidths,
      children: [
        // Header row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.blue900),
          children: [
            _buildTableCell('#', isHeader: true),
            _buildTableCell('Estudiante', isHeader: true),
            // Headers para cada actividad
            ...actividades.map((actividad) => 
              _buildTableCell(_truncateText(actividad.nombre, 8), isHeader: true)
            ),
            _buildTableCell('Prom.', isHeader: true),
            _buildTableCell('Estado', isHeader: true),
          ],
        ),
        
        // Filas de datos
        ...datosEstudiantes.asMap().entries.map((entry) {
          final index = entry.key;
          final datos = entry.value;
          final promedio = datos['promedio'] as double;
          final notasPorActividad = datos['notas'] as Map<String, double>;
          final estado = _getEstadoNota(promedio);
          
          return pw.TableRow(
            decoration: pw.BoxDecoration(
              color: index % 2 == 0 ? PdfColors.grey50 : PdfColors.white,
            ),
            children: [
              _buildTableCell('${index + 1}'),
              _buildTableCell(_truncateText(datos['nombre'], 20)),
              // Notas por cada actividad
              ...actividades.map((actividad) {
                final nota = notasPorActividad[actividad.nombre];
                return _buildTableCell(
                  nota != null ? nota.toStringAsFixed(1) : '-',
                  color: nota != null ? _getColorNota(nota) : PdfColors.grey400,
                );
              }),
              _buildTableCell(promedio.toStringAsFixed(1), 
                color: _getColorNota(promedio)),
              _buildTableCell(estado['texto'], color: estado['color']),
            ],
          );
        }),
      ],
    );
  }
  
  /// Construye estadísticas
  static pw.Widget _buildEstadisticas(List<Map<String, dynamic>> datosEstudiantes) {
    if (datosEstudiantes.isEmpty) {
      return pw.Container();
    }
    
    final promedios = datosEstudiantes.map((d) => d['promedio'] as double).toList();
    final promedioGeneral = promedios.fold<double>(0.0, (sum, p) => sum + p) / promedios.length;
    final aprobados = promedios.where((p) => p >= 3.0).length;
    final reprobados = promedios.length - aprobados;
    final notaMaxima = promedios.reduce((a, b) => a > b ? a : b);
    final notaMinima = promedios.reduce((a, b) => a < b ? a : b);
    
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'ESTADÍSTICAS DEL CURSO',
          style: pw.TextStyle(
            fontSize: 14,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.blue900,
          ),
        ),
        pw.SizedBox(height: 10),
        pw.Container(
          padding: const pw.EdgeInsets.all(16),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: PdfColors.grey300),
            borderRadius: pw.BorderRadius.circular(8),
          ),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
            children: [
              _buildEstadisticaItem('Promedio General', promedioGeneral.toStringAsFixed(1)),
              _buildEstadisticaItem('Aprobados', '$aprobados'),
              _buildEstadisticaItem('Reprobados', '$reprobados'),
              _buildEstadisticaItem('Nota Máxima', notaMaxima.toStringAsFixed(1)),
              _buildEstadisticaItem('Nota Mínima', notaMinima.toStringAsFixed(1)),
            ],
          ),
        ),
      ],
    );
  }
  
  /// Helper para construir items de estadística
  static pw.Widget _buildEstadisticaItem(String label, String value) {
    return pw.Column(
      children: [
        pw.Text(
          value,
          style: pw.TextStyle(
            fontSize: 18,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.blue900,
          ),
        ),
        pw.Text(
          label,
          style: const pw.TextStyle(
            fontSize: 10,
            color: PdfColors.grey700,
          ),
          textAlign: pw.TextAlign.center,
        ),
      ],
    );
  }
  
  /// Helper para construir celdas de tabla
  static pw.Widget _buildTableCell(String text, {bool isHeader = false, PdfColor? color}) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(8),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: isHeader ? 10 : 9,
          fontWeight: isHeader ? pw.FontWeight.bold : pw.FontWeight.normal,
          color: isHeader ? PdfColors.white : (color ?? PdfColors.black),
        ),
        textAlign: pw.TextAlign.center,
      ),
    );
  }
  
  /// Helper para obtener estado de nota
  static Map<String, dynamic> _getEstadoNota(double promedio) {
    if (promedio >= 4.5) {
      return {'texto': 'Excelente', 'color': PdfColors.green700};
    } else if (promedio >= 4.0) {
      return {'texto': 'Bueno', 'color': PdfColors.green500};
    } else if (promedio >= 3.0) {
      return {'texto': 'Aprobado', 'color': PdfColors.orange700};
    } else {
      return {'texto': 'Reprobado', 'color': PdfColors.red700};
    }
  }
  
  /// Helper para obtener color de nota individual
  static PdfColor _getColorNota(double nota) {
    if (nota >= 4.5) {
      return PdfColors.green700;
    } else if (nota >= 4.0) {
      return PdfColors.green500;
    } else if (nota >= 3.0) {
      return PdfColors.orange700;
    } else {
      return PdfColors.red700;
    }
  }
  
  /// Helper para truncar texto a una longitud específica
  static String _truncateText(String text, int maxLength) {
    if (text.length <= maxLength) {
      return text;
    }
    return '${text.substring(0, maxLength - 3)}...';
  }
  
  /// Guarda el PDF en el dispositivo y retorna la ruta
  static Future<String> guardarPDF(Uint8List pdfBytes, String nombreArchivo) async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/$nombreArchivo');
    await file.writeAsBytes(pdfBytes);
    return file.path;
  }
  
  /// Imprime o comparte el PDF - Optimizado para Android
  static Future<void> imprimirPDF(Uint8List pdfBytes, String titulo) async {
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdfBytes,
      name: titulo,
    );
  }
  
  /// Comparte el PDF usando el sistema de compartir nativo
  static Future<void> compartirPDF(Uint8List pdfBytes, String titulo) async {
    await Printing.sharePdf(
      bytes: pdfBytes,
      filename: '$titulo.pdf',
    );
  }
}
