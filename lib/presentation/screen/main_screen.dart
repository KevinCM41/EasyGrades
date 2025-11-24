import 'package:flutter/material.dart';
import 'package:easygrades/presentation/screen/home_screen.dart';
import 'package:easygrades/presentation/screen/agregar.dart';
import 'package:easygrades/util/bottom_nav.dart';
import 'package:easygrades/config/theme/app_theme.dart';
import 'package:easygrades/models/app_database.dart';
import 'package:easygrades/models/profesor.dart';
import 'package:easygrades/presentation/dialogs/nombre_dialog.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  Profesor? _profesor;

  // Crear las pantallas dinámicamente para pasar el profesor actualizado
  List<Widget> get _screens => [
    HomeScreen(showAppBar: false, profesor: _profesor),
    const AgregarScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _loadProfesorData();
  }

  Future<void> _loadProfesorData() async {
    try {
      final profesor = await AppDatabase.getProfesor();
      if (mounted) {
        setState(() {
          _profesor = profesor;
        });
      }
    } catch (e) {
      // Handle error silently or show message if needed
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Future<void> _mostrarDialogoCambiarNombre() async {
    final nombre = await showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (context) => NombreDialog(
        nombreActual: _profesor?.nombre,
        esUsuarioNuevo: false,
      ),
    );

    if (nombre != null && nombre.isNotEmpty) {
      try {
        await AppDatabase.saveProfesor(nombre);
        await _loadProfesorData();
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Nombre actualizado a $nombre'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error al actualizar nombre: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: AppTheme.primaryBlue,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 40,
                    color: AppTheme.primaryBlue,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  _profesor?.nombre ?? 'Usuario',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Profesor',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          // Botón para cambiar nombre del profesor
          ListTile(
            leading: const Icon(Icons.edit, color: Colors.blue),
            title: const Text(
              'Cambiar Nombre',
              style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.w500,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              _mostrarDialogoCambiarNombre();
            },
          ),
          const Divider(),
          ListTile(
            leading: Icon(Icons.school, color: _selectedIndex == 0 ? AppTheme.primaryBlue : Colors.grey),
            title: Text(
              'Inicio',
              style: TextStyle(
                fontWeight: _selectedIndex == 0 ? FontWeight.bold : FontWeight.normal,
                color: _selectedIndex == 0 ? AppTheme.primaryBlue : Colors.black87,
              ),
            ),
            selected: _selectedIndex == 0,
            onTap: () {
              Navigator.pop(context);
              _onItemTapped(0);
            },
          ),
          ListTile(
            leading: Icon(Icons.add, color: _selectedIndex == 1 ? AppTheme.primaryBlue : Colors.grey),
            title: Text(
              'Agregar',
              style: TextStyle(
                fontWeight: _selectedIndex == 1 ? FontWeight.bold : FontWeight.normal,
                color: _selectedIndex == 1 ? AppTheme.primaryBlue : Colors.black87,
              ),
            ),
            selected: _selectedIndex == 1,
            onTap: () {
              Navigator.pop(context);
              _onItemTapped(1);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings, color: Colors.grey),
            title: const Text('Configuración'),
            onTap: () {
              Navigator.pop(context);
              // TODO: Implementar configuración
            },
          ),
          ListTile(
            leading: const Icon(Icons.info, color: Colors.grey),
            title: const Text('Acerca de'),
            onTap: () {
              Navigator.pop(context);
              // TODO: Implementar acerca de
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Si estamos en la pantalla Home, mostramos el AppBar con el título personalizado
    if (_selectedIndex == 0) {
      return Scaffold(
        appBar: AppBar(
          title: Image.asset('assets/Logo_Paula_ver2_nobg_scaled.png', height: 50),
          centerTitle: true,
          backgroundColor: Colors.white,
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        drawer: _buildDrawer(),
        body: _screens[_selectedIndex],
        bottomNavigationBar: BottomNav(
          selectedIndex: _selectedIndex,
          onTap: _onItemTapped,
        ),
      );
    }
    
    // Para otras pantallas, mantenemos el AppBar con logo
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          'assets/Logo_Paula_ver2_nobg_scaled.png',
          height: 50),
        centerTitle: true,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      drawer: _buildDrawer(),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNav(
        selectedIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
