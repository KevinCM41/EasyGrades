import 'package:flutter/material.dart';
import 'package:easygrades/models/app_database.dart';
import 'package:easygrades/models/profesor.dart';
import 'package:easygrades/models/asignaturas.dart';
import 'package:easygrades/presentation/dialogs/nombre_dialog.dart';
import 'package:easygrades/presentation/screen/cursos_screen.dart';
import 'package:easygrades/config/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  final bool showAppBar;
  final Profesor? profesor; // Profesor pasado desde MainScreen
  
  const HomeScreen({
    super.key,
    this.showAppBar = false,
    this.profesor,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Profesor? _profesor;
  bool _isLoading = true;
  List<Asignaturas> _asignaturas = [];

  @override
  void initState() {
    super.initState();
    // Si se pasa un profesor desde MainScreen, usarlo
    if (widget.profesor != null) {
      _profesor = widget.profesor;
      _cargarAsignaturas();
      setState(() {
        _isLoading = false;
      });
    } else {
      _initializeApp();
    }
  }

  @override
  void didUpdateWidget(HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Actualizar cuando el profesor cambie desde MainScreen
    if (widget.profesor != oldWidget.profesor && widget.profesor != null) {
      setState(() {
        _profesor = widget.profesor;
      });
    }
  }

  Future<void> _initializeApp() async {
    try {
      // Verificar si es la primera vez
      final isFirstTime = await AppDatabase.isFirstTime();
      
      if (isFirstTime) {
        // Mostrar diálogo para nuevo usuario
        _mostrarDialogoNombre(esUsuarioNuevo: true);
      } else {
        // Cargar profesor existente
        await _cargarProfesor();
      }
    } catch (e) {
      debugPrint('Error al inicializar la app: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _cargarProfesor() async {
    final profesor = await AppDatabase.getProfesor();
    setState(() {
      _profesor = profesor;
    });
    
    // Cargar datos después de obtener el profesor
    await _cargarAsignaturas();
  }

  Future<void> _cargarAsignaturas() async {
    final asignaturas = await AppDatabase.getAllAsignaturas();
    setState(() {
      _asignaturas = asignaturas;
    });
  }

  Future<void> _mostrarDialogoNombre({bool esUsuarioNuevo = false}) async {
    final nombre = await showDialog<String>(
      context: context,
      barrierDismissible: !esUsuarioNuevo,
      builder: (context) => NombreDialog(
        nombreActual: _profesor?.nombre,
        esUsuarioNuevo: esUsuarioNuevo,
      ),
    );

    if (nombre != null) {
      await AppDatabase.saveProfesor(nombre);
      await _cargarProfesor();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(esUsuarioNuevo 
              ? '¡Bienvenido, $nombre!' 
              : 'Nombre actualizado a $nombre'),
            backgroundColor: AppTheme.successGreen,
          ),
        );
      }
    }
  }

  // Método público para ser llamado desde MainScreen si es necesario
  void mostrarDialogoNombre() {
    _mostrarDialogoNombre();
  }

  Widget _buildContent() {
    return Column(
      children: [
        _buildHeader(),
        
        // Botón principal para gestionar cursos
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const CursosScreen(),
                  ),
                );
                // Recargar datos al regresar
                await _cargarAsignaturas();
              },
              icon: const Icon(Icons.school, size: 24),
              label: const Text(
                'Gestionar Mis Asignaturas',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
        
        // Resumen de cursos
        if (_asignaturas.isEmpty)
          _buildEmptyState('No tienes asignaturas creadas', Icons.school)
        else
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Asignaturas:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                ..._asignaturas.take(3).map((asignatura) => _buildCursoResumenItem(asignatura)),
                if (_asignaturas.length > 3) ...[
                  const SizedBox(height: 8),
                  Text(
                    'y ${_asignaturas.length - 3} curso${_asignaturas.length - 3 != 1 ? 's' : ''} más...',
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Text(
          'Hola ${_profesor?.nombre ?? 'Usuario'}',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w500,
            color: AppTheme.textSecondary,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Mis Asignaturas',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryBlue,
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  Widget _buildEmptyState(String message, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(
            icon,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 20),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCursoResumenItem(Asignaturas asignatura) {
    return FutureBuilder<int>(
      future: AppDatabase.getEstudiantesByAsignatura(asignatura.id).then((estudiantes) => estudiantes.length),
      builder: (context, snapshot) {
        int numEstudiantes = snapshot.data ?? 0;
        
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: AppTheme.cardDecoration,
          child: Row(
            children: [
              Icon(
                Icons.school,
                color: AppTheme.primaryBlue,
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      asignatura.nombre,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      '$numEstudiantes estudiante${numEstudiantes != 1 ? 's' : ''}',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey[400],
                size: 16,
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
        ),
      );
    }

    return ListView(
      shrinkWrap: true,
      children: [
        const SizedBox(height: 30),
        _buildContent(),
      ],
    );
  }
}
