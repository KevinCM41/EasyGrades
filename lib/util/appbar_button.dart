import 'package:flutter/material.dart';
import 'package:popover/popover.dart';

class AppbarButton extends StatelessWidget {
  final VoidCallback? onNombrePressed;
  
  const AppbarButton({
    super.key,
    this.onNombrePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return IconButton(
        padding: const EdgeInsets.only(right: 12),
        icon: const Icon(Icons.more_vert, size: 30,),
        onPressed: () {
          showPopover(
            context: context,
            bodyBuilder: (context) {
              return ListView(
                padding: const EdgeInsets.all(8),
                shrinkWrap: true,
                children: [
                  ListTile(
                    leading: Icon(Icons.person, color: Colors.blue,),
                    title: Text('Nombre'),
                    onTap: () {
                      Navigator.of(context).pop(); // Cerrar el popover
                      onNombrePressed?.call();
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.delete_sweep, color: Colors.red,),
                    title: Text('Limpiar'),
                  ),
                ],
              );
            },
            width: 170,
            height: 130,
            arrowDxOffset: -6,
          );
        },
      );
    });
  }
}