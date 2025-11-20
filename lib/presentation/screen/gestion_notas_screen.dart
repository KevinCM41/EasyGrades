import 'package:flutter/material.dart';
import 'package:easygrades/models/app_database.dart';
import 'package:easygrades/models/estudiantes.dart';
import 'package:easygrades/models/asignaturas.dart';
import 'package:easygrades/models/actividades.dart';
import 'package:easygrades/models/notas.dart';

class GestionNotasScreen extends StatefulWidget {
  final Estudiante estudiante;
  final Asignaturas asignatura;

  const GestionNotasScreen({
    super.key,
    required this.estudiante,
    required this.asignatura,
  });

  @override
  State<GestionNotasScreen> createState() => _GestionNotasScreenState();
}

class _GestionNotasScreenState extends State<GestionNotasScreen> {
  List<Actividades> _actividades = [];
  List<Notas> _notas = [];
  bool _isLoading = true;
  double _promedio = 0.0;

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  Future<void> _cargarDatos() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final actividades = await AppDatabase.getActividadesByAsignatura(widget.asignatura.id);
      final notas = await AppDatabase.getNotasByEstudianteAsignatura(
        widget.estudiante.id, 
        widget.asignatura.id
      );
      final promedio = await AppDatabase.getPromedioEstudianteAsignatura(
        widget.estudiante.id, 
        widget.asignatura.id
      );
      
      setState(() {
        _actividades = actividades;
        _notas = notas;
        _promedio = promedio;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al cargar datos: $e'),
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

  Notas? _obtenerNotaActividad(int actividadId) {
    try {
      return _notas.firstWhere((nota) => nota.actividadId == actividadId);
    } catch (e) {
      return null;
    }
  }

  Future<void> _editarNota(Actividades actividad) async {
    final notaExistente = _obtenerNotaActividad(actividad.id);
    
    final resultado = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => _DialogoEditarNota(
        actividad: actividad,
        notaActual: notaExistente?.nota,
        comentariosActuales: notaExistente?.comentarios,
      ),
    );

    if (resultado != null) {
      await _guardarNota(actividad.id, resultado);
    }
  }

  Future<void> _guardarNota(int actividadId, Map<String, dynamic> datos) async {
    try {
      await AppDatabase.saveNota(
        widget.estudiante.id,
        widget.asignatura.id,
        actividadId,
        datos['nota'],
        comentarios: datos['comentarios'],
      );
      
      await _cargarDatos();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Nota guardada exitosamente'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al guardar nota: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _eliminarNota(Actividades actividad) async {
    final nota = _obtenerNotaActividad(actividad.id);
    if (nota == null) return;

    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: Text('¿Estás seguro de que quieres eliminar la nota de "${actividad.nombre}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmar == true) {
      try {
        await AppDatabase.deleteNota(nota.id);
        await _cargarDatos();
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Nota de "${actividad.nombre}" eliminada'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error al eliminar nota: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  Color _getColorTipo(String tipo) {
    switch (tipo) {
      case 'Examen':
        return Colors.red[600]!;
      case 'Quiz':
        return Colors.orange[600]!;
      case 'Taller':
        return Colors.blue[600]!;
      case 'Actividad en Clase':
        return Colors.green[600]!;
      case 'Proyecto':
        return Colors.purple[600]!;
      case 'Tarea':
        return Colors.teal[600]!;
      default:
        return Colors.grey[600]!;
    }
  }

  IconData _getIconoTipo(String tipo) {
    switch (tipo) {
      case 'Examen':
        return Icons.quiz;
      case 'Quiz':
        return Icons.help_outline;
      case 'Taller':
        return Icons.build;
      case 'Actividad en Clase':
        return Icons.class_;
      case 'Proyecto':
        return Icons.assignment_turned_in;
      case 'Tarea':
        return Icons.assignment;
      default:
        return Icons.assignment;
    }
  }

  Color _getColorNota(double nota) {
    if (nota >= 4.5) return Colors.green;
    if (nota >= 3.5) return Colors.blue;
    if (nota >= 3.0) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notas de ${widget.estudiante.nombre}'),
        backgroundColor: const Color.fromARGB(255, 0, 52, 95),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _cargarDatos,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Header con información del estudiante y curso
                Container(
                  width: double.infinity,
                  color: Colors.grey[50],
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: const Color.fromARGB(255, 0, 52, 95).withValues(alpha: 0.1),
                            child: Text(
                              widget.estudiante.nombre.isNotEmpty ? widget.estudiante.nombre[0].toUpperCase() : 'E',
                              style: const TextStyle(
                                color: Color.fromARGB(255, 0, 52, 95),
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.estudiante.nombre,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(255, 0, 52, 95),
                                  ),
                                ),
                                Text(
                                  widget.asignatura.nombre,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: _getColorNota(_promedio).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: _getColorNota(_promedio).withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.stars,
                              color: _getColorNota(_promedio),
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Promedio: ${_promedio.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: _getColorNota(_promedio),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Lista de actividades
                Expanded(
                  child: _actividades.isEmpty
                      ? _buildEstadoVacio()
                      : RefreshIndicator(
                          onRefresh: _cargarDatos,
                          child: ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: _actividades.length,
                            itemBuilder: (context, index) {
                              final actividad = _actividades[index];
                              final nota = _obtenerNotaActividad(actividad.id);
                              return _buildActividadCard(actividad, nota);
                            },
                          ),
                        ),
                ),
              ],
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
              Icons.assignment_outlined,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 20),
            Text(
              'No hay actividades creadas',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Crea actividades en el curso para poder calificar',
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

  Widget _buildActividadCard(Actividades actividad, Notas? nota) {
    final colorTipo = _getColorTipo(actividad.tipo ?? 'Actividad');
    final iconoTipo = _getIconoTipo(actividad.tipo ?? 'Actividad');
    final tieneNota = nota != null;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _editarNota(actividad),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icono tipo de actividad
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: colorTipo.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      iconoTipo,
                      color: colorTipo,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  
                  // Información principal
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          actividad.nombre,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: colorTipo.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            actividad.tipo ?? 'Actividad',
                            style: TextStyle(
                              color: colorTipo,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        if (actividad.descripcion?.isNotEmpty == true) ...[
                          const SizedBox(height: 8),
                          Text(
                            actividad.descripcion!,
                            style: TextStyle(
                              color: Colors.grey[700],
                              fontSize: 13,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  
                  // Nota y acciones
                  Column(
                    children: [
                      if (tieneNota) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: _getColorNota(nota.nota).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: _getColorNota(nota.nota).withValues(alpha: 0.3),
                            ),
                          ),
                          child: Text(
                            nota.nota.toStringAsFixed(1),
                            style: TextStyle(
                              color: _getColorNota(nota.nota),
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        PopupMenuButton<String>(
                          onSelected: (value) {
                            switch (value) {
                              case 'editar':
                                _editarNota(actividad);
                                break;
                              case 'eliminar':
                                _eliminarNota(actividad);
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
                              value: 'eliminar',
                              child: Row(
                                children: [
                                  Icon(Icons.delete, size: 18, color: Colors.red),
                                  SizedBox(width: 8),
                                  Text('Eliminar', style: TextStyle(color: Colors.red)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ] else ...[
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.grey[300]!),
                          ),
                          child: Text(
                            'Sin calificar',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton.icon(
                          onPressed: () => _editarNota(actividad),
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('Calificar'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 0, 52, 95),
                            foregroundColor: Colors.white,
                            minimumSize: const Size(80, 32),
                            textStyle: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
              if (tieneNota && nota.comentarios?.isNotEmpty == true) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue[200]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.comment, size: 16, color: Colors.blue[700]),
                          const SizedBox(width: 6),
                          Text(
                            'Comentarios:',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Colors.blue[700],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        nota.comentarios!,
                        style: TextStyle(
                          color: Colors.blue[800],
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// Diálogo para editar/agregar nota
class _DialogoEditarNota extends StatefulWidget {
  final Actividades actividad;
  final double? notaActual;
  final String? comentariosActuales;

  const _DialogoEditarNota({
    required this.actividad,
    this.notaActual,
    this.comentariosActuales,
  });

  @override
  State<_DialogoEditarNota> createState() => _DialogoEditarNotaState();
}

class _DialogoEditarNotaState extends State<_DialogoEditarNota> {
  final _notaController = TextEditingController();
  final _comentariosController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (widget.notaActual != null) {
      _notaController.text = widget.notaActual!.toStringAsFixed(1);
    }
    _comentariosController.text = widget.comentariosActuales ?? '';
  }

  @override
  void dispose() {
    _notaController.dispose();
    _comentariosController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.notaActual != null ? 'Editar Nota' : 'Calificar Actividad',
      ),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Información de la actividad
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.actividad.nombre,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    if (widget.actividad.tipo != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        widget.actividad.tipo!,
                        style: TextStyle(
                          color: Colors.blue[700],
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Campo de nota
              TextFormField(
                controller: _notaController,
                decoration: const InputDecoration(
                  labelText: 'Nota (0.0 - 5.0)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.grade),
                  hintText: '4.5',
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingresa una nota';
                  }
                  
                  final nota = double.tryParse(value.trim().replaceAll(',', '.'));
                  if (nota == null) {
                    return 'Ingresa un número válido';
                  }
                  
                  if (nota < 0.0 || nota > 5.0) {
                    return 'La nota debe estar entre 0.0 y 5.0';
                  }
                  
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Campo de comentarios
              TextFormField(
                controller: _comentariosController,
                decoration: const InputDecoration(
                  labelText: 'Comentarios (opcional)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.comment),
                  hintText: 'Observaciones sobre la calificación...',
                ),
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
              ),
            ],
          ),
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
              final nota = double.parse(_notaController.text.trim().replaceAll(',', '.'));
              Navigator.of(context).pop({
                'nota': nota,
                'comentarios': _comentariosController.text.trim(),
              });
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
