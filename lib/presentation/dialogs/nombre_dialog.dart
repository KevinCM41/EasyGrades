import 'package:flutter/material.dart';

class NombreDialog extends StatefulWidget {
  final String? nombreActual;
  final bool esUsuarioNuevo;

  const NombreDialog({
    super.key,
    this.nombreActual,
    this.esUsuarioNuevo = false,
  });

  @override
  State<NombreDialog> createState() => _NombreDialogState();
}

class _NombreDialogState extends State<NombreDialog> {
  final TextEditingController _controller = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _controller.text = widget.nombreActual ?? '';
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.esUsuarioNuevo ? '¡Bienvenido!' : 'Cambiar Nombre',
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(255, 0, 52, 95),
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.esUsuarioNuevo)
            const Padding(
              padding: EdgeInsets.only(bottom: 16.0),
              child: Text(
                'Para comenzar, ingresa tu nombre:',
                style: TextStyle(fontSize: 16),
              ),
            ),
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Nombre',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
            textCapitalization: TextCapitalization.words,
            enabled: !_isLoading,
          ),
        ],
      ),
      actions: [
        if (!widget.esUsuarioNuevo)
          TextButton(
            onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
        ElevatedButton(
          onPressed: _isLoading ? null : _guardarNombre,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 0, 52, 95),
            foregroundColor: Colors.white,
          ),
          child: _isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Text(widget.esUsuarioNuevo ? 'Comenzar' : 'Guardar'),
        ),
      ],
    );
  }

  void _guardarNombre() async {
    final nombre = _controller.text.trim();
    
    if (nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor ingresa tu nombre'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      Navigator.of(context).pop(nombre);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al guardar: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
}
