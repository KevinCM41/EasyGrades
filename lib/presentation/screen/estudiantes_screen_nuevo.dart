import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:easygrades/models/app_database.dart';
import 'package:easygrades/models/estudiantes.dart';
import 'package:easygrades/models/asignaturas.dart';

class EstudiantesScreen extends StatefulWidget {
  const EstudiantesScreen({super.key});

  @override
  State<EstudiantesScreen> createState() => _EstudiantesScreenState();
}

class _EstudiantesScreenState extends State<EstudiantesScreen> {
  List<Estudiante> _estudiantes = [];
  bool _isLoading = true;
  final _searchController = TextEditingController();
  String _searchQuery = '';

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
      final estudiantes = await AppDatabase.getAllEstudiantes();
      
      setState(() {
        _estudiantes = estudiantes;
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
    final resultado = await showDialog<Map<String, String>>(
      context: context,
      builder: (context) => _DialogoAgregarEstudiante(),
    );

    if (resultado != null) {
      await _agregarEstudiante(resultado);
    }
  }

  Future<void> _agregarEstudiante(Map<String, String> datos) async {
    try {
      await AppDatabase.saveEstudiante(
        datos['nombre']!,
      );
      await _cargarDatos();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Estudiante "${datos['nombre']}" agregado exitosamente'),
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
    final resultado = await showDialog<Map<String, String>>(
      context: context,
      builder: (context) => _DialogoEditarEstudiante(estudiante: estudiante),
    );

    if (resultado != null) {
      await _editarEstudiante(estudiante.id, resultado);
    }
  }

  Future<void> _editarEstudiante(int id, Map<String, String> datos) async {
    try {
      final estudiante = Estudiante()
        ..id = id
        ..nombre = datos['nombre']!;
      
      await AppDatabase.updateEstudiante(estudiante);
      await _cargarDatos();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Estudiante "${datos['nombre']}" actualizado exitosamente'),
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
        title: const Text('Confirmar eliminación'),
        content: Text('¿Estás seguro de que quieres eliminar a "${estudiante.nombre}"?\n\nEsto eliminará al estudiante de todos los cursos y no se puede deshacer.'),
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
        await AppDatabase.deleteEstudiante(estudiante.id);
        await _cargarDatos();
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Estudiante "${estudiante.nombre}" eliminado'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error al eliminar estudiante: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  void _mostrarGestorAsignaturas(Estudiante estudiante) {
    showDialog(
      context: context,
      builder: (context) => _GestorAsignaturasDialog(estudiante: estudiante),
    ).then((_) => _cargarDatos());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Estudiantes'),
        backgroundColor: const Color.fromARGB(255, 0, 52, 95),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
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
                // Barra de búsqueda
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Buscar estudiantes...',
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
                          onRefresh: _cargarDatos,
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
      floatingActionButton: FloatingActionButton(
        onPressed: _mostrarDialogoAgregarEstudiante,
        backgroundColor: const Color.fromARGB(255, 0, 52, 95),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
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
              _searchQuery.isEmpty ? Icons.people : Icons.search_off,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 20),
            Text(
              _searchQuery.isEmpty
                  ? 'No hay estudiantes registrados'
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
                  ? 'Presiona el botón + para agregar el primer estudiante'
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
    return FutureBuilder<List<Asignaturas>>(
      future: AppDatabase.getAsignaturasByEstudiante(estudiante.id),
      builder: (context, snapshot) {
        final asignaturas = snapshot.data ?? [];
        
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => _mostrarGestorAsignaturas(estudiante),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: const Color.fromARGB(255, 0, 52, 95).withValues(alpha: 0.1),
                        child: Text(
                          estudiante.nombre.isNotEmpty ? estudiante.nombre[0].toUpperCase() : 'E',
                          style: const TextStyle(
                            color: Color.fromARGB(255, 0, 52, 95),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              estudiante.nombre,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      PopupMenuButton<String>(
                        onSelected: (value) {
                          switch (value) {
                            case 'edit':
                              _mostrarDialogoEditarEstudiante(estudiante);
                              break;
                            case 'manage_courses':
                              _mostrarGestorAsignaturas(estudiante);
                              break;
                            case 'delete':
                              _eliminarEstudiante(estudiante);
                              break;
                          }
                        },
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                            value: 'edit',
                            child: Row(
                              children: [
                                Icon(Icons.edit, size: 20),
                                SizedBox(width: 8),
                                Text('Editar'),
                              ],
                            ),
                          ),
                          const PopupMenuItem(
                            value: 'manage_courses',
                            child: Row(
                              children: [
                                Icon(Icons.school, size: 20),
                                SizedBox(width: 8),
                                Text('Gestionar Cursos'),
                              ],
                            ),
                          ),
                          const PopupMenuItem(
                            value: 'delete',
                            child: Row(
                              children: [
                                Icon(Icons.delete, size: 20, color: Colors.red),
                                SizedBox(width: 8),
                                Text('Eliminar', style: TextStyle(color: Colors.red)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (asignaturas.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    const Text(
                      'Cursos inscritos:',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: asignaturas.map((asignatura) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 0, 52, 95).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          asignatura.nombre,
                          style: const TextStyle(
                            color: Color.fromARGB(255, 0, 52, 95),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )).toList(),
                    ),
                  ] else ...[
                    const SizedBox(height: 8),
                    Text(
                      'Sin cursos asignados',
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontStyle: FontStyle.italic,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// Diálogo para gestionar las asignaturas de un estudiante
class _GestorAsignaturasDialog extends StatefulWidget {
  final Estudiante estudiante;

  const _GestorAsignaturasDialog({required this.estudiante});

  @override
  State<_GestorAsignaturasDialog> createState() => _GestorAsignaturasDialogState();
}

class _GestorAsignaturasDialogState extends State<_GestorAsignaturasDialog> {
  List<Asignaturas> _todasAsignaturas = [];
  List<Asignaturas> _asignaturasEstudiante = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  Future<void> _cargarDatos() async {
    try {
      final todas = await AppDatabase.getAllAsignaturas();
      final estudiante = await AppDatabase.getAsignaturasByEstudiante(widget.estudiante.id);
      
      setState(() {
        _todasAsignaturas = todas;
        _asignaturasEstudiante = estudiante;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _inscribirEnAsignatura(Asignaturas asignatura) async {
    try {
      await AppDatabase.inscribirEstudianteEnAsignatura(widget.estudiante.id, asignatura.id);
      await _cargarDatos();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${widget.estudiante.nombre} inscrito en ${asignatura.nombre}'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _desinscribirDeAsignatura(Asignaturas asignatura) async {
    try {
      await AppDatabase.desinscribirEstudianteDeAsignatura(widget.estudiante.id, asignatura.id);
      await _cargarDatos();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${widget.estudiante.nombre} desinscrito de ${asignatura.nombre}'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.school),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Cursos de ${widget.estudiante.nombre}',
              style: const TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
      content: _isLoading
        ? const SizedBox(
            height: 200,
            child: Center(child: CircularProgressIndicator()),
          )
        : SizedBox(
            width: double.maxFinite,
            height: 400,
            child: Column(
              children: [
                if (_todasAsignaturas.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'No hay cursos disponibles.\nCrea algunos cursos primero.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                else
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _todasAsignaturas.length,
                      itemBuilder: (context, index) {
                        final asignatura = _todasAsignaturas[index];
                        final estaInscrito = _asignaturasEstudiante.any((a) => a.id == asignatura.id);
                        
                        return ListTile(
                          leading: Icon(
                            Icons.school,
                            color: estaInscrito 
                              ? const Color.fromARGB(255, 0, 52, 95)
                              : Colors.grey,
                          ),
                          title: Text(asignatura.nombre),
                          trailing: estaInscrito
                            ? IconButton(
                                icon: const Icon(Icons.remove_circle, color: Colors.red),
                                onPressed: () => _desinscribirDeAsignatura(asignatura),
                                tooltip: 'Desinscribir',
                              )
                            : IconButton(
                                icon: const Icon(Icons.add_circle, color: Colors.green),
                                onPressed: () => _inscribirEnAsignatura(asignatura),
                                tooltip: 'Inscribir',
                              ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cerrar'),
        ),
      ],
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
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre completo',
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
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.of(context).pop({
                'nombre': _nombreController.text.trim(),
              });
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
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre completo',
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
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.of(context).pop({
                'nombre': _nombreController.text.trim(),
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
