import 'package:flutter/material.dart';

class ConfigPage extends StatelessWidget {
  final String control;
  final String nombres;
  final String apellidoP;
  final String apellidoM;
  final String fecha;
  final String estado;
  final String curp;
  final String usuario;
  final String password;
  final String genero;

  const ConfigPage({
    super.key,
    required this.control,
    required this.nombres,
    required this.apellidoP,
    required this.apellidoM,
    required this.fecha,
    required this.estado,
    required this.curp,
    required this.usuario,
    required this.password,
    required this.genero,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Configuration'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ListView(
                    children: [
                      _buildDataRow('N° Control', control),
                      _buildDataRow('Nombre(s)', nombres),
                      _buildDataRow('Apellido Paterno', apellidoP),
                      _buildDataRow('Apellido Materno', apellidoM),
                      _buildDataRow('Fecha', fecha),
                      _buildDataRow('Estado', estado),
                      _buildDataRow('CURP', curp),
                      _buildDataRow('Usuario', usuario),
                      _buildDataRow('Password', password),
                      _buildDataRow('Género', genero),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _showExitDialog(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey,
              ),
              child: const Text('Salir'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmar salida'),
          content: const Text('¿Estás seguro de que quieres salir?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Salir'),
            ),
          ],
        );
      },
    ).then((confirmed) {
      if (confirmed == true) {
        Navigator.of(context).pop();
      }
    });
  }
}
