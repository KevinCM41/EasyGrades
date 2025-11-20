import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:easygrades/models/app_database.dart';
import 'package:easygrades/models/estudiantes.dart';
import 'package:easygrades/models/asignaturas.dart';
import 'package:easygrades/presentation/screen/gestion_notas_screen.dart';
import 'package:easygrades/services/pdf_service.dart';
import 'package:easygrades/config/theme/app_theme.dart';

class CursoDetalleScreen extends StatefulWidget {
  final Asignaturas asignatura;

  const CursoDetalleScreen({
    super.key,
    required this.asignatura,
  });

  @override
  State<CursoDetalleScreen> createState() => _CursoDetalleScreenState();
}

class _CursoDetalleScreenState extends State<CursoDetalleScreen> {
  List<Estudiante> _estudiantes = [];
  bool _isLoading = true;
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _cargarEstudiantes();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _cargarEstudiantes() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final estudiantes = await AppDatabase.getEstudiantesByAsignatura(widget.asignatura.id);
      
      setState(() {
        _estudiantes = estudiantes;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al cargar estudiantes: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  List<Estudiante> get _estudiantesFiltrados {
    if (_searchQuery.isEmpty) {
      return _estudiantes;
    }
    return _estudiantes
        .where((estudiante) =>
            estudiante.nombre.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  Future<void> _mostrarDialogoAgregarEstudiante() async {
    final resultado = await showDialog<String>(
      context: context,
      builder: (context) => _DialogoAgregarEstudiante(),
    );

    if (resultado != null) {
      await _agregarEstudiante(resultado);
    }
  }

  Future<void> _agregarEstudiante(String nombre) async {
    try {
      // Crear el estudiante
      final estudiante = await AppDatabase.saveEstudiante(nombre);
      
      // Inscribirlo en la asignatura
      await AppDatabase.inscribirEstudianteEnAsignatura(estudiante.id, widget.asignatura.id);
      
      await _cargarEstudiantes();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Estudiante "$nombre" agregado a la asignatura'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al agregar estudiante: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _mostrarDialogoEditarEstudiante(Estudiante estudiante) async {
    final resultado = await showDialog<String>(
      context: context,
      builder: (context) => _DialogoEditarEstudiante(estudiante: estudiante),
    );

    if (resultado != null) {
      await _editarEstudiante(estudiante.id, resultado);
    }
  }

  Future<void> _editarEstudiante(int id, String nombre) async {
    try {
      final estudiante = Estudiante()
        ..id = id
        ..nombre = nombre;
      
      await AppDatabase.updateEstudiante(estudiante);
      await _cargarEstudiantes();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Estudiante "$nombre" actualizado'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al actualizar estudiante: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _eliminarEstudiante(Estudiante estudiante) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar desinscripción'),
        content: Text('¿Estás seguro de que quieres desinscribir a "${estudiante.nombre}" de este curso?\n\nEl estudiante no será eliminado del sistema.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.orange),
            child: const Text('Desinscribir'),
          ),
        ],
      ),
    );

    if (confirmar == true) {
      try {
        await AppDatabase.desinscribirEstudianteDeAsignatura(estudiante.id, widget.asignatura.id);
        await _cargarEstudiantes();
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Estudiante "${estudiante.nombre}" desinscrito del curso'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error al desinscribir estudiante: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  void _navegarAGestionNotas(Estudiante estudiante) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GestionNotasScreen(
          estudiante: estudiante,
          asignatura: widget.asignatura,
        ),
      ),
    );
  }

  Future<void> _generarReportePDF() async {
    try {
      // Mostrar indicador de carga
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 16),
              Text('Generando reporte PDF...'),
            ],
          ),
        ),
      );

      // Generar el PDF
      final pdfBytes = await PDFService.generarReporteAsignatura(widget.asignatura);
      
      // Cerrar indicador de carga
      if (mounted) {
        Navigator.of(context).pop();
      }

      // Mostrar opciones al usuario
      if (mounted) {
        final accion = await showDialog<String>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Reporte PDF Generado'),
            content: const Text('¿Qué deseas hacer con el reporte?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop('imprimir'),
                child: const Text('Imprimir'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop('compartir'),
                child: const Text('Compartir'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop('guardar'),
                child: const Text('Guardar'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop('cancelar'),
                child: const Text('Cancelar'),
              ),
            ],
          ),
        );

        if (accion == 'imprimir') {
          try {
            await PDFService.imprimirPDF(
              pdfBytes,
              'Reporte_${widget.asignatura.nombre}_${DateTime.now().millisecondsSinceEpoch}',
            );
          } catch (e) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Error al imprimir PDF: $e'),
                  backgroundColor: Colors.red,
                ),
              );
            }
          }
        } else if (accion == 'compartir') {
          try {
            await PDFService.compartirPDF(
              pdfBytes,
              'Reporte_${widget.asignatura.nombre}_${DateTime.now().millisecondsSinceEpoch}',
            );
          } catch (e) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Error al compartir PDF: $e'),
                  backgroundColor: Colors.red,
                ),
              );
            }
          }
        } else if (accion == 'guardar') {
          final nombreArchivo = 'Reporte_${widget.asignatura.nombre}_${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}.pdf';
          final rutaArchivo = await PDFService.guardarPDF(pdfBytes, nombreArchivo);
          
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('PDF guardado en: $rutaArchivo'),
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 5),
                action: SnackBarAction(
                  label: 'OK',
                  onPressed: () {},
                ),
              ),
            );
          }
        }
      }
    } catch (e) {
      // Cerrar indicador de carga si está abierto
      if (mounted && Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al generar PDF: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.asignatura.nombre),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: _estudiantes.isEmpty ? null : () => _generarReportePDF(),
            tooltip: _estudiantes.isEmpty 
                ? 'Sin estudiantes para reportar' 
                : 'Exportar reporte PDF',
            color: _estudiantes.isEmpty ? Colors.grey : null,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _cargarEstudiantes,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Header con información del curso
                Container(
                  width: double.infinity,
                  decoration: AppTheme.headerDecoration,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(
                        Icons.school,
                        size: 50,
                        color: AppTheme.primaryBlue,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        widget.asignatura.nombre,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${_estudiantes.length} estudiante${_estudiantes.length != 1 ? 's' : ''} matriculado${_estudiantes.length != 1 ? 's' : ''}',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                // Barra de búsqueda
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Buscar estudiantes en esta asignatura...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _searchQuery = '';
                                });
                              },
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                  ),
                ),
                
                // Lista de estudiantes
                Expanded(
                  child: _estudiantesFiltrados.isEmpty
                      ? _buildEstadoVacio()
                      : RefreshIndicator(
                          onRefresh: _cargarEstudiantes,
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: _estudiantesFiltrados.length,
                            itemBuilder: (context, index) {
                              final estudiante = _estudiantesFiltrados[index];
                              return _buildEstudianteCard(estudiante);
                            },
                          ),
                        ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _mostrarDialogoAgregarEstudiante,
        backgroundColor: const Color.fromARGB(255, 0, 52, 95),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add),
        label: const Text('Agregar Estudiante'),
      ),
    );
  }

  Widget _buildEstadoVacio() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _searchQuery.isEmpty ? Icons.people_outline : Icons.search_off,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 20),
            Text(
              _searchQuery.isEmpty
                  ? 'Este curso aún no tiene estudiantes'
                  : 'No se encontraron estudiantes',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _searchQuery.isEmpty
                  ? 'Presiona el botón "Agregar Estudiante" para matricular el primer estudiante'
                  : 'Intenta con otro término de búsqueda',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEstudianteCard(Estudiante estudiante) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: const Color.fromARGB(255, 0, 52, 95).withValues(alpha: 0.1),
          radius: 25,
          child: const Icon(
            Icons.person,
            color: Color.fromARGB(255, 0, 52, 95),
            size: 28,
          ),
        ),
        title: Text(
          estudiante.nombre,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.school, size: 16, color: Colors.grey),
                SizedBox(width: 4),
                Text(
                  'Estudiante matriculado',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) async {
            switch (value) {
              case 'editar':
                await _mostrarDialogoEditarEstudiante(estudiante);
                break;
              case 'notas':
                _navegarAGestionNotas(estudiante);
                break;
              case 'eliminar':
                await _eliminarEstudiante(estudiante);
                break;
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'editar',
              child: Row(
                children: [
                  Icon(Icons.edit, size: 18),
                  SizedBox(width: 8),
                  Text('Editar'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'notas',
              child: Row(
                children: [
                  Icon(Icons.grade, size: 18, color: Colors.blue),
                  SizedBox(width: 8),
                  Text('Gestionar Notas', style: TextStyle(color: Colors.blue)),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'eliminar',
              child: Row(
                children: [
                  Icon(Icons.remove_circle, size: 18, color: Colors.orange),
                  SizedBox(width: 8),
                  Text('Desinscribir', style: TextStyle(color: Colors.orange)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Diálogo para agregar nuevo estudiante
class _DialogoAgregarEstudiante extends StatefulWidget {
  const _DialogoAgregarEstudiante();

  @override
  State<_DialogoAgregarEstudiante> createState() => _DialogoAgregarEstudianteState();
}

class _DialogoAgregarEstudianteState extends State<_DialogoAgregarEstudiante> {
  final _nombreController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nombreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Agregar Estudiante'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre del estudiante',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Por favor ingresa un nombre';
                }
                if (value.trim().length < 2) {
                  return 'El nombre debe tener al menos 2 caracteres';
                }
                return null;
              },
              textCapitalization: TextCapitalization.words,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.of(context).pop(_nombreController.text.trim());
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 0, 52, 95),
            foregroundColor: Colors.white,
          ),
          child: const Text('Agregar'),
        ),
      ],
    );
  }
}

// Diálogo para editar estudiante existente
class _DialogoEditarEstudiante extends StatefulWidget {
  final Estudiante estudiante;

  const _DialogoEditarEstudiante({required this.estudiante});

  @override
  State<_DialogoEditarEstudiante> createState() => _DialogoEditarEstudianteState();
}

class _DialogoEditarEstudianteState extends State<_DialogoEditarEstudiante> {
  final _nombreController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nombreController.text = widget.estudiante.nombre;
  }

  @override
  void dispose() {
    _nombreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Editar Estudiante'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre del estudiante',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Por favor ingresa un nombre';
                }
                if (value.trim().length < 2) {
                  return 'El nombre debe tener al menos 2 caracteres';
                }
                return null;
              },
              textCapitalization: TextCapitalization.words,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.of(context).pop(_nombreController.text.trim());
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 0, 52, 95),
            foregroundColor: Colors.white,
          ),
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
