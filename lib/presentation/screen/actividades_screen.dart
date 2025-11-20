import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:easygrades/models/app_database.dart';
import 'package:easygrades/models/actividades.dart';
import 'package:easygrades/models/asignaturas.dart';
import 'package:easygrades/presentation/screen/gestion_porcentajes_screen.dart';
import 'package:easygrades/config/theme/app_theme.dart';

class ActividadesScreen extends StatefulWidget {
  const ActividadesScreen({super.key});

  @override
  State<ActividadesScreen> createState() => _ActividadesScreenState();
}

class _ActividadesScreenState extends State<ActividadesScreen> {
  List<Actividades> _actividades = [];
  List<Asignaturas> _cursos = [];
  bool _isLoading = true;
  final _searchController = TextEditingController();
  String _searchQuery = '';
  String _filtroTipo = 'Todos';

  // Tipos de actividades disponibles
  final List<String> _tiposActividad = [
    'Taller', 'Quiz', 'Examen', 'Actividad en Clase', 'Proyecto', 'Tarea'
  ];

  final List<String> _filtrosTipo = [
    'Todos', 'Taller', 'Quiz', 'Examen', 'Actividad en Clase', 'Proyecto', 'Tarea'
  ];

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _cargarDatos() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final actividades = await AppDatabase.getAllActividades();
      final cursos = await AppDatabase.getAllAsignaturas();
      
      setState(() {
        _actividades = actividades;
        _cursos = cursos;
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

  List<Actividades> get _actividadesFiltradas {
    List<Actividades> resultado = _actividades;

    // Filtrar por tipo
    if (_filtroTipo != 'Todos') {
      resultado = resultado.where((actividad) => actividad.tipo == _filtroTipo).toList();
    }

    // Filtrar por búsqueda
    if (_searchQuery.isNotEmpty) {
      resultado = resultado
          .where((actividad) =>
              actividad.nombre.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              _getNombreCurso(actividad.asignaturaId).toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    return resultado;
  }

  String _getNombreCurso(int asignaturaId) {
    final curso = _cursos.firstWhere(
      (c) => c.id == asignaturaId,
      orElse: () => Asignaturas()..nombre = 'Curso no encontrado',
    );
    return curso.nombre;
  }

  Future<void> _mostrarDialogoAgregarActividad() async {
    if (_cursos.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Primero debes crear al menos un curso'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final resultado = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => _DialogoAgregarActividad(
        cursos: _cursos,
        tiposActividad: _tiposActividad,
      ),
    );

    if (resultado != null) {
      await _agregarActividad(resultado);
    }
  }

  Future<void> _agregarActividad(Map<String, dynamic> datos) async {
    try {
      await AppDatabase.saveActividad(
        datos['nombre'], 
        datos['asignaturaId'],
        tipo: datos['tipo'],
        descripcion: datos['descripcion'],
        porcentaje: datos['porcentaje'],
      );
      
      await _cargarDatos();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${datos['tipo']} "${datos['nombre']}" creada exitosamente'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al crear actividad: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _mostrarDialogoEditarActividad(Actividades actividad) async {
    final resultado = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => _DialogoEditarActividad(
        actividad: actividad,
        cursos: _cursos,
        tiposActividad: _tiposActividad,
      ),
    );

    if (resultado != null) {
      await _editarActividad(actividad.id, resultado);
    }
  }

  Future<void> _editarActividad(int id, Map<String, dynamic> datos) async {
    try {
      final actividad = Actividades()
        ..id = id
        ..nombre = datos['nombre']
        ..tipo = datos['tipo']
        ..descripcion = datos['descripcion'] ?? ''
        ..porcentaje = datos['porcentaje']
        ..asignaturaId = datos['asignaturaId'];
      
      await AppDatabase.updateActividad(actividad);
      await _cargarDatos();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${datos['tipo']} "${datos['nombre']}" actualizada'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al actualizar actividad: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _eliminarActividad(Actividades actividad) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: Text('¿Estás seguro de que quieres eliminar "${actividad.nombre}"?\n\nEsta acción no se puede deshacer.'),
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
        await AppDatabase.deleteActividad(actividad.id);
        await _cargarDatos();
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${actividad.tipo} "${actividad.nombre}" eliminada'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error al eliminar actividad: $e'),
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
  
  void _navegarAGestionPorcentajes() async {
    if (_cursos.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No hay cursos disponibles'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final asignaturaSeleccionada = await showDialog<Asignaturas>(
      context: context,
      builder: (context) => _DialogoSeleccionarAsignatura(cursos: _cursos),
    );

    if (asignaturaSeleccionada != null && mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => GestionPorcentajesScreen(
            asignatura: asignaturaSeleccionada,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Actividades'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.percent),
            onPressed: () => _navegarAGestionPorcentajes(),
            tooltip: 'Gestionar porcentajes',
          ),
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
                // Header con información
                Container(
                  width: double.infinity,
                  decoration: AppTheme.headerDecoration,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(
                        Icons.assignment,
                        size: 50,
                        color: AppTheme.primaryBlue,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Gestión de Actividades',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Organiza talleres, quizzes, exámenes y más',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                // Filtros y búsqueda
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // Barra de búsqueda
                      TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Buscar actividades...',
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
                      const SizedBox(height: 12),
                      
                      // Filtro por tipo
                      Row(
                        children: [
                          Icon(Icons.filter_list, color: Colors.grey[600]),
                          const SizedBox(width: 8),
                          Text(
                            'Filtrar por tipo:',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Colors.grey[700],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: DropdownButton<String>(
                              value: _filtroTipo,
                              isExpanded: true,
                              items: _filtrosTipo.map((tipo) {
                                return DropdownMenuItem(
                                  value: tipo,
                                  child: Text(tipo),
                                );
                              }).toList(),
                              onChanged: (valor) {
                                setState(() {
                                  _filtroTipo = valor!;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Lista de actividades
                Expanded(
                  child: _actividadesFiltradas.isEmpty
                      ? _buildEstadoVacio()
                      : RefreshIndicator(
                          onRefresh: _cargarDatos,
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: _actividadesFiltradas.length,
                            itemBuilder: (context, index) {
                              final actividad = _actividadesFiltradas[index];
                              return _buildActividadCard(actividad);
                            },
                          ),
                        ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _mostrarDialogoAgregarActividad,
        backgroundColor: const Color.fromARGB(255, 0, 52, 95),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Nueva Actividad'),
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
              _searchQuery.isNotEmpty || _filtroTipo != 'Todos' 
                  ? Icons.search_off 
                  : Icons.assignment_outlined,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 20),
            Text(
              _searchQuery.isNotEmpty || _filtroTipo != 'Todos'
                  ? 'No se encontraron actividades'
                  : 'Aún no tienes actividades creadas',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _searchQuery.isNotEmpty || _filtroTipo != 'Todos'
                  ? 'Intenta con otros términos de búsqueda o cambia el filtro'
                  : 'Presiona "Nueva Actividad" para crear talleres, quizzes, exámenes y más',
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

  Widget _buildActividadCard(Actividades actividad) {
    final colorTipo = _getColorTipo(actividad.tipo ?? 'Actividad');
    final iconoTipo = _getIconoTipo(actividad.tipo ?? 'Actividad');

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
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
                    color: colorTipo.withOpacity(0.1),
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
                          color: colorTipo.withOpacity(0.1),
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
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.school, size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              _getNombreCurso(actividad.asignaturaId),
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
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
                      if (actividad.porcentaje != null) ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.percent, size: 16, color: Colors.blue[600]),
                            const SizedBox(width: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.blue[200]!),
                              ),
                              child: Text(
                                '${actividad.porcentaje!.toStringAsFixed(1)}%',
                                style: TextStyle(
                                  color: Colors.blue[700],
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                
                // Menú de opciones
                PopupMenuButton<String>(
                  onSelected: (value) async {
                    switch (value) {
                      case 'editar':
                        await _mostrarDialogoEditarActividad(actividad);
                        break;
                      case 'eliminar':
                        await _eliminarActividad(actividad);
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
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Diálogo para agregar nueva actividad
class _DialogoAgregarActividad extends StatefulWidget {
  final List<Asignaturas> cursos;
  final List<String> tiposActividad;

  const _DialogoAgregarActividad({
    required this.cursos,
    required this.tiposActividad,
  });

  @override
  State<_DialogoAgregarActividad> createState() => _DialogoAgregarActividadState();
}

class _DialogoAgregarActividadState extends State<_DialogoAgregarActividad> {
  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _porcentajeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _tipoSeleccionado;
  Asignaturas? _cursoSeleccionado;

  @override
  void initState() {
    super.initState();
    if (widget.tiposActividad.isNotEmpty) {
      _tipoSeleccionado = widget.tiposActividad.first;
    }
    if (widget.cursos.isNotEmpty) {
      _cursoSeleccionado = widget.cursos.first;
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    _porcentajeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Crear Nueva Actividad'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Tipo de actividad
              DropdownButtonFormField<String>(
                value: _tipoSeleccionado,
                decoration: const InputDecoration(
                  labelText: 'Tipo de actividad',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                items: widget.tiposActividad.map((tipo) {
                  return DropdownMenuItem<String>(
                    value: tipo,
                    child: Text(tipo),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _tipoSeleccionado = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Por favor selecciona un tipo';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Nombre
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre de la actividad',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.assignment),
                  hintText: 'Ej: Quiz Unidad 1, Examen Final...',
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
              const SizedBox(height: 16),
              
              // Curso
              DropdownButtonFormField<Asignaturas>(
                value: _cursoSeleccionado,
                decoration: const InputDecoration(
                  labelText: 'Curso',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.school),
                ),
                items: widget.cursos.map((curso) {
                  return DropdownMenuItem<Asignaturas>(
                    value: curso,
                    child: Text(curso.nombre),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _cursoSeleccionado = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Por favor selecciona un curso';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Descripción (opcional)
              TextFormField(
                controller: _descripcionController,
                decoration: const InputDecoration(
                  labelText: 'Descripción (opcional)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                  hintText: 'Detalles adicionales sobre la actividad...',
                ),
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 16),
              
              // Porcentaje (opcional)
              TextFormField(
                controller: _porcentajeController,
                decoration: const InputDecoration(
                  labelText: 'Porcentaje (opcional)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.percent),
                  hintText: 'Ej: 25.0',
                  suffixText: '%',
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return null; // Campo opcional
                  }
                  final porcentaje = double.tryParse(value.trim());
                  if (porcentaje == null) {
                    return 'Ingresa un número válido';
                  }
                  if (porcentaje < 0 || porcentaje > 100) {
                    return 'El porcentaje debe estar entre 0 y 100';
                  }
                  return null;
                },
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
              final porcentajeText = _porcentajeController.text.trim();
              final porcentaje = porcentajeText.isEmpty ? null : double.tryParse(porcentajeText);
              
              Navigator.of(context).pop({
                'nombre': _nombreController.text.trim(),
                'tipo': _tipoSeleccionado!,
                'descripcion': _descripcionController.text.trim(),
                'asignaturaId': _cursoSeleccionado!.id,
                'porcentaje': porcentaje,
              });
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 0, 52, 95),
            foregroundColor: Colors.white,
          ),
          child: const Text('Crear'),
        ),
      ],
    );
  }
}

// Diálogo para editar actividad existente
class _DialogoEditarActividad extends StatefulWidget {
  final Actividades actividad;
  final List<Asignaturas> cursos;
  final List<String> tiposActividad;

  const _DialogoEditarActividad({
    required this.actividad,
    required this.cursos,
    required this.tiposActividad,
  });

  @override
  State<_DialogoEditarActividad> createState() => _DialogoEditarActividadState();
}

class _DialogoEditarActividadState extends State<_DialogoEditarActividad> {
  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _porcentajeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _tipoSeleccionado;
  Asignaturas? _cursoSeleccionado;

  @override
  void initState() {
    super.initState();
    _nombreController.text = widget.actividad.nombre;
    _descripcionController.text = widget.actividad.descripcion ?? '';
    _porcentajeController.text = widget.actividad.porcentaje?.toString() ?? '';
    _tipoSeleccionado = widget.actividad.tipo ?? widget.tiposActividad.first;
    
    _cursoSeleccionado = widget.cursos.firstWhere(
      (c) => c.id == widget.actividad.asignaturaId,
      orElse: () => widget.cursos.isNotEmpty ? widget.cursos.first : widget.cursos.first,
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    _porcentajeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Editar Actividad'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Tipo de actividad
              DropdownButtonFormField<String>(
                value: _tipoSeleccionado,
                decoration: const InputDecoration(
                  labelText: 'Tipo de actividad',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                items: widget.tiposActividad.map((tipo) {
                  return DropdownMenuItem<String>(
                    value: tipo,
                    child: Text(tipo),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _tipoSeleccionado = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Por favor selecciona un tipo';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Nombre
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre de la actividad',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.assignment),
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
              const SizedBox(height: 16),
              
              // Curso
              DropdownButtonFormField<Asignaturas>(
                value: _cursoSeleccionado,
                decoration: const InputDecoration(
                  labelText: 'Curso',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.school),
                ),
                items: widget.cursos.map((curso) {
                  return DropdownMenuItem<Asignaturas>(
                    value: curso,
                    child: Text(curso.nombre),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _cursoSeleccionado = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Por favor selecciona un curso';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Descripción (opcional)
              TextFormField(
                controller: _descripcionController,
                decoration: const InputDecoration(
                  labelText: 'Descripción (opcional)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 16),
              
              // Porcentaje (opcional)
              TextFormField(
                controller: _porcentajeController,
                decoration: const InputDecoration(
                  labelText: 'Porcentaje (opcional)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.percent),
                  hintText: 'Ej: 25.0',
                  suffixText: '%',
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return null; // Campo opcional
                  }
                  final porcentaje = double.tryParse(value.trim());
                  if (porcentaje == null) {
                    return 'Ingresa un número válido';
                  }
                  if (porcentaje < 0 || porcentaje > 100) {
                    return 'El porcentaje debe estar entre 0 y 100';
                  }
                  return null;
                },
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
              final porcentajeText = _porcentajeController.text.trim();
              final porcentaje = porcentajeText.isEmpty ? null : double.tryParse(porcentajeText);
              
              Navigator.of(context).pop({
                'nombre': _nombreController.text.trim(),
                'tipo': _tipoSeleccionado!,
                'descripcion': _descripcionController.text.trim(),
                'asignaturaId': _cursoSeleccionado!.id,
                'porcentaje': porcentaje,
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

class _DialogoSeleccionarAsignatura extends StatelessWidget {
  final List<Asignaturas> cursos;

  const _DialogoSeleccionarAsignatura({required this.cursos});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Seleccionar Curso'),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: cursos.length,
          itemBuilder: (context, index) {
            final curso = cursos[index];
            return ListTile(
              leading: const Icon(Icons.school),
              title: Text(curso.nombre),
              onTap: () => Navigator.of(context).pop(curso),
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
      ],
    );
  }
}
