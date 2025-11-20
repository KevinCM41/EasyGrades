import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:easygrades/models/app_database.dart';
import 'package:easygrades/models/asignaturas.dart';
import 'package:easygrades/presentation/screen/curso_detalle_screen.dart';
import 'package:easygrades/config/theme/app_theme.dart';

class CursosScreen extends StatefulWidget {
  const CursosScreen({super.key});

  @override
  State<CursosScreen> createState() => _CursosScreenState();
}

class _CursosScreenState extends State<CursosScreen> {
  List<Asignaturas> _cursos = [];
  bool _isLoading = true;
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _cargarCursos();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _cargarCursos() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final cursos = await AppDatabase.getAllAsignaturas();
      
      setState(() {
        _cursos = cursos;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al cargar cursos: $e'),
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

  List<Asignaturas> get _cursosFiltrados {
    if (_searchQuery.isEmpty) {
      return _cursos;
    }
    return _cursos
        .where((curso) =>
            curso.nombre.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  Future<void> _mostrarDialogoAgregarCurso() async {
    final resultado = await showDialog<String>(
      context: context,
      builder: (context) => const _DialogoAgregarCurso(),
    );

    if (resultado != null) {
      await _agregarCurso(resultado);
    }
  }

  Future<void> _agregarCurso(String nombre) async {
    try {
      // Obtener el profesor actual para asociar el curso
      final profesor = await AppDatabase.getProfesor();
      if (profesor == null) {
        throw Exception('No se encontró información del profesor');
      }

      await AppDatabase.saveAsignatura(nombre, profesor.id);
      await _cargarCursos();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Asignatura "$nombre" creada exitosamente'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al crear asignatura: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _mostrarDialogoEditarCurso(Asignaturas curso) async {
    final resultado = await showDialog<String>(
      context: context,
      builder: (context) => _DialogoEditarCurso(curso: curso),
    );

    if (resultado != null) {
      await _editarCurso(curso.id, resultado);
    }
  }

  Future<void> _editarCurso(int id, String nombre) async {
    try {
      final profesor = await AppDatabase.getProfesor();
      if (profesor == null) {
        throw Exception('No se encontró información del profesor');
      }

      final curso = Asignaturas()
        ..id = id
        ..nombre = nombre
        ..profesorId = profesor.id;
      
      await AppDatabase.updateAsignatura(curso);
      await _cargarCursos();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Asignatura "$nombre" actualizada'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al actualizar asignatura: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _eliminarCurso(Asignaturas curso) async {
    // Verificar si el curso tiene estudiantes
    final estudiantes = await AppDatabase.getEstudiantesByAsignatura(curso.id);
    
    String mensaje = '¿Estás seguro de que quieres eliminar la asignatura "${curso.nombre}"?';
    if (estudiantes.isNotEmpty) {
      mensaje += '\n\n⚠️ Este curso tiene ${estudiantes.length} estudiante${estudiantes.length != 1 ? 's' : ''} matriculado${estudiantes.length != 1 ? 's' : ''}. También se eliminarán del sistema.';
    }

    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: Text(mensaje),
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
        // Primero eliminar todos los estudiantes del curso
        if (estudiantes.isNotEmpty) {
          await AppDatabase.deleteEstudiantesByAsignatura(curso.id);
        }
        
        // Luego eliminar el curso
        await AppDatabase.deleteAsignatura(curso.id);
        await _cargarCursos();
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Asignatura "${curso.nombre}" eliminada'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error al eliminar asignatura: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  Future<void> _abrirDetalleCurso(Asignaturas curso) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CursoDetalleScreen(asignatura: curso),
      ),
    );
    // Recargar cursos al regresar por si hubo cambios
    _cargarCursos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Asignaturas'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _cargarCursos,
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
                        Icons.school,
                        size: 50,
                        color: AppTheme.primaryBlue,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Gestión de Asignaturas',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Crea asignaturas y administra tus estudiantes',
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
                      hintText: 'Buscar asignatura...',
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
                
                // Lista de cursos
                Expanded(
                  child: _cursosFiltrados.isEmpty
                      ? _buildEstadoVacio()
                      : RefreshIndicator(
                          onRefresh: _cargarCursos,
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: _cursosFiltrados.length,
                            itemBuilder: (context, index) {
                              final curso = _cursosFiltrados[index];
                              return _buildCursoCard(curso);
                            },
                          ),
                        ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _mostrarDialogoAgregarCurso,
        icon: const Icon(Icons.add),
        label: const Text('Crear Asignatura'),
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
              _searchQuery.isEmpty ? Icons.school : Icons.search_off,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 20),
            Text(
              _searchQuery.isEmpty
                  ? 'Aún no tienes asignaturas creadas'
                  : 'No se encontraron asignaturas',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _searchQuery.isEmpty
                  ? 'Presiona "Crear Asignatura" para empezar a organizar tus clases y estudiantes'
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

  Widget _buildCursoCard(Asignaturas curso) {
    return FutureBuilder<List<dynamic>>(
      future: Future.wait([
        AppDatabase.getEstudiantesByAsignatura(curso.id),
        AppDatabase.getActividadesByAsignatura(curso.id),
      ]),
      builder: (context, snapshot) {
        int numEstudiantes = 0;
        int numActividades = 0;
        
        if (snapshot.hasData) {
          numEstudiantes = (snapshot.data![0] as List).length;
          numActividades = (snapshot.data![1] as List).length;
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => _abrirDetalleCurso(curso),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: const Color.fromARGB(255, 0, 52, 95).withValues(alpha: 0.1),
                        radius: 25,
                        child: const Icon(
                          Icons.school,
                          color: Color.fromARGB(255, 0, 52, 95),
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              curso.nombre,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Color.fromARGB(255, 0, 52, 95),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Toca para gestionar estudiantes y actividades',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      PopupMenuButton<String>(
                        onSelected: (value) async {
                          switch (value) {
                            case 'editar':
                              await _mostrarDialogoEditarCurso(curso);
                              break;
                            case 'eliminar':
                              await _eliminarCurso(curso);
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
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildEstadisticaChip(
                          Icons.people,
                          '$numEstudiantes estudiante${numEstudiantes != 1 ? 's' : ''}',
                          Colors.blue,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildEstadisticaChip(
                          Icons.assignment,
                          '$numActividades actividad${numActividades != 1 ? 'es' : ''}',
                          Colors.green,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEstadisticaChip(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              text,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

// Diálogo para agregar nuevo curso
class _DialogoAgregarCurso extends StatefulWidget {
  const _DialogoAgregarCurso();

  @override
  State<_DialogoAgregarCurso> createState() => _DialogoAgregarCursoState();
}

class _DialogoAgregarCursoState extends State<_DialogoAgregarCurso> {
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
      title: const Text('Crear Nueva Asignatura'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre de la asignatura',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.school),
                hintText: 'Ej: Inglés Básico A1, Matemáticas 5to...',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Por favor ingresa el nombre de la asignatura';
                }
                if (value.trim().length < 2) {
                  return 'El nombre debe tener al menos 2 caracteres';
                }
                return null;
              },
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 16),
            Text(
              'Una vez creada la asignatura, podrás agregar estudiantes y actividades desde el detalle del curso.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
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
          child: const Text('Crear Asignatura'),
        ),
      ],
    );
  }
}

// Diálogo para editar curso existente
class _DialogoEditarCurso extends StatefulWidget {
  final Asignaturas curso;

  const _DialogoEditarCurso({required this.curso});

  @override
  State<_DialogoEditarCurso> createState() => _DialogoEditarCursoState();
}

class _DialogoEditarCursoState extends State<_DialogoEditarCurso> {
  final _nombreController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nombreController.text = widget.curso.nombre;
  }

  @override
  void dispose() {
    _nombreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Editar Asignatura'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre de la asignatura',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.school),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Por favor ingresa el nombre de la asignatura';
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
