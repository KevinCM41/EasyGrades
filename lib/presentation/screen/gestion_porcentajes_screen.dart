import 'package:flutter/material.dart';
import 'package:easygrades/models/app_database.dart';
import 'package:easygrades/models/asignaturas.dart';
import 'package:easygrades/models/actividades.dart';

class GestionPorcentajesScreen extends StatefulWidget {
  final Asignaturas asignatura;

  const GestionPorcentajesScreen({
    super.key,
    required this.asignatura,
  });

  @override
  State<GestionPorcentajesScreen> createState() => _GestionPorcentajesScreenState();
}

class _GestionPorcentajesScreenState extends State<GestionPorcentajesScreen> {
  List<Actividades> _actividades = [];
  bool _isLoading = true;
  double _totalPorcentajes = 0.0;
  final Map<int, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _cargarDatos() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final actividades = await AppDatabase.getActividadesByAsignatura(widget.asignatura.id);
      final total = await AppDatabase.getTotalPorcentajesAsignatura(widget.asignatura.id);
      
      // Crear controladores para cada actividad
      for (final controller in _controllers.values) {
        controller.dispose();
      }
      _controllers.clear();
      
      for (final actividad in actividades) {
        final controller = TextEditingController();
        controller.text = actividad.porcentaje?.toStringAsFixed(1) ?? '';
        _controllers[actividad.id] = controller;
      }
      
      setState(() {
        _actividades = actividades;
        _totalPorcentajes = total;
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

  Future<void> _guardarPorcentajes() async {
    try {
      bool hasErrors = false;
      double nuevoTotal = 0.0;
      
      // Validar todos los porcentajes
      for (final actividad in _actividades) {
        final controller = _controllers[actividad.id];
        if (controller != null) {
          final text = controller.text.trim();
          if (text.isNotEmpty) {
            final porcentaje = double.tryParse(text.replaceAll(',', '.'));
            if (porcentaje == null || porcentaje < 0 || porcentaje > 100) {
              hasErrors = true;
              break;
            }
            nuevoTotal += porcentaje;
          }
        }
      }

      if (hasErrors) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error: Verifica que todos los porcentajes sean números válidos entre 0 y 100'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Validar que el total no supere el 100%
      if (nuevoTotal > 100.0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: El total de porcentajes (${nuevoTotal.toStringAsFixed(1)}%) supera el 100%. Por favor ajusta los valores.'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 4),
          ),
        );
        return;
      }

      // Guardar cada porcentaje
      for (final actividad in _actividades) {
        final controller = _controllers[actividad.id];
        if (controller != null) {
          final text = controller.text.trim();
          final porcentaje = text.isNotEmpty 
              ? double.tryParse(text.replaceAll(',', '.'))
              : null;
          
          actividad.porcentaje = porcentaje;
          await AppDatabase.updateActividad(actividad);
        }
      }

      await _cargarDatos();
      
      if (mounted) {
        final esValido = await AppDatabase.porcentajesValidos(widget.asignatura.id);
        final mensaje = esValido 
            ? 'Porcentajes guardados correctamente' 
            : 'Porcentajes guardados. Nota: El total no suma 100%';
        final color = esValido ? Colors.green : Colors.orange;
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(mensaje),
            backgroundColor: color,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al guardar porcentajes: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _calcularTotalActual() {
    double total = 0.0;
    for (final actividad in _actividades) {
      final controller = _controllers[actividad.id];
      if (controller != null) {
        final text = controller.text.trim();
        if (text.isNotEmpty) {
          final porcentaje = double.tryParse(text.replaceAll(',', '.'));
          if (porcentaje != null && porcentaje >= 0 && porcentaje <= 100) {
            total += porcentaje;
          }
        }
      }
    }
    setState(() {
      _totalPorcentajes = total;
    });

    // Mostrar advertencia si supera el 100%
    if (total > 100.0 && mounted) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.warning, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text('Total actual: ${total.toStringAsFixed(1)}% - Supera el 100%'),
              ),
            ],
          ),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  double _calcularTotalExceptoActividad(int actividadId) {
    double total = 0.0;
    for (final actividad in _actividades) {
      if (actividad.id != actividadId) {
        final controller = _controllers[actividad.id];
        if (controller != null) {
          final text = controller.text.trim();
          if (text.isNotEmpty) {
            final porcentaje = double.tryParse(text.replaceAll(',', '.'));
            if (porcentaje != null && porcentaje >= 0 && porcentaje <= 100) {
              total += porcentaje;
            }
          }
        }
      }
    }
    return total;
  }

  void _distribuirUniformemente() {
    if (_actividades.isEmpty) return;
    
    final porcentajePorActividad = 100.0 / _actividades.length;
    
    for (final actividad in _actividades) {
      final controller = _controllers[actividad.id];
      if (controller != null) {
        controller.text = porcentajePorActividad.toStringAsFixed(1);
      }
    }
    
    _calcularTotalActual();
  }

  void _limpiarPorcentajes() {
    for (final controller in _controllers.values) {
      controller.clear();
    }
    _calcularTotalActual();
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

  @override
  Widget build(BuildContext context) {
    final esValido = _totalPorcentajes >= 99.0 && _totalPorcentajes <= 101.0;
    final superaCien = _totalPorcentajes > 100.0;
    
    // Determinar el color y mensaje según el estado
    Color colorEstado;
    String mensajeEstado;
    IconData iconoEstado;
    
    if (esValido) {
      colorEstado = Colors.green[700]!;
      mensajeEstado = '✓ Distribución válida';
      iconoEstado = Icons.check_circle;
    } else if (superaCien) {
      colorEstado = Colors.red[700]!;
      mensajeEstado = '⚠ Supera el 100% - Reducir porcentajes';
      iconoEstado = Icons.error;
    } else {
      colorEstado = Colors.orange[700]!;
      mensajeEstado = '⚠ El total debe sumar 100%';
      iconoEstado = Icons.warning;
    }
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Porcentajes - ${widget.asignatura.nombre}'),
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
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _guardarPorcentajes,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Header con total de porcentajes
                Container(
                  width: double.infinity,
                  color: esValido ? Colors.green[50] : (superaCien ? Colors.red[50] : Colors.orange[50]),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(
                        iconoEstado,
                        size: 40,
                        color: colorEstado,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Total: ${_totalPorcentajes.toStringAsFixed(1)}%',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: colorEstado,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        mensajeEstado,
                        style: TextStyle(
                          fontSize: 14,
                          color: colorEstado,
                        ),
                      ),
                    ],
                  ),
                ),

                // Botones de acción rápida
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _distribuirUniformemente,
                          icon: const Icon(Icons.balance, size: 16),
                          label: const Text('Distribuir uniformemente'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _limpiarPorcentajes,
                          icon: const Icon(Icons.clear, size: 16),
                          label: const Text('Limpiar todo'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Lista de actividades
                Expanded(
                  child: _actividades.isEmpty
                      ? _buildEstadoVacio()
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: _actividades.length,
                          itemBuilder: (context, index) {
                            final actividad = _actividades[index];
                            return _buildActividadCard(actividad);
                          },
                        ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _guardarPorcentajes,
        backgroundColor: const Color.fromARGB(255, 0, 52, 95),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.save),
        label: const Text('Guardar Porcentajes'),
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
              'Crea actividades primero para asignar porcentajes',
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
    final controller = _controllers[actividad.id];
    
    // Calcular porcentaje disponible para esta actividad
    final totalOtrasActividades = _calcularTotalExceptoActividad(actividad.id);
    final disponible = 100.0 - totalOtrasActividades;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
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
            
            // Información de la actividad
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
                  Row(
                    children: [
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
                      const SizedBox(width: 8),
                      // Indicador de porcentaje disponible
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: disponible > 0 ? Colors.green[100] : Colors.red[100],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: disponible > 0 ? Colors.green[300]! : Colors.red[300]!,
                            width: 1,
                          ),
                        ),
                        child: Text(
                          'Max: ${disponible.toStringAsFixed(1)}%',
                          style: TextStyle(
                            color: disponible > 0 ? Colors.green[700] : Colors.red[700],
                            fontWeight: FontWeight.w500,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Campo de porcentaje
            SizedBox(
              width: 100,
              child: TextFormField(
                controller: controller,
                decoration: InputDecoration(
                  labelText: '%',
                  border: const OutlineInputBorder(),
                  suffixIcon: const Icon(Icons.percent, size: 16),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  errorStyle: const TextStyle(fontSize: 10),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                textAlign: TextAlign.center,
                onChanged: (value) => _calcularTotalActual(),
                validator: (value) {
                  if (value != null && value.trim().isNotEmpty) {
                    final porcentaje = double.tryParse(value.trim().replaceAll(',', '.'));
                    if (porcentaje == null) {
                      return 'Número inválido';
                    }
                    if (porcentaje < 0.0 || porcentaje > 100.0) {
                      return '0-100';
                    }
                    
                    // Validación específica: verificar si supera el total disponible
                    final totalOtrasActividades = _calcularTotalExceptoActividad(actividad.id);
                    final disponible = 100.0 - totalOtrasActividades;
                    
                    if (porcentaje > disponible) {
                      return 'Max: ${disponible.toStringAsFixed(1)}%';
                    }
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
