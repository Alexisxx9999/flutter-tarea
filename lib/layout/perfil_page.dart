import 'package:flutter/material.dart';
import 'config_page.dart';

class PerfilPage extends StatefulWidget {
  const PerfilPage({super.key});

  @override
  State<PerfilPage> createState() => _PerfilPageState();
}

class _PerfilPageState extends State<PerfilPage> {
  final TextEditingController controlController = TextEditingController();
  final TextEditingController nombresController = TextEditingController();
  final TextEditingController apellidoPController = TextEditingController();
  final TextEditingController apellidoMController = TextEditingController();
  final TextEditingController curpController = TextEditingController();
  final TextEditingController usuarioController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String? selectedDay;
  String? selectedMonth;
  String? selectedYear;
  String? selectedEstado;
  String? selectedGenero;

  final List<String> days = List.generate(31, (i) => (i + 1).toString());
  final List<String> months = List.generate(12, (i) => (i + 1).toString());
  final List<String> years = List.generate(100, (i) => (2023 - i).toString());
  final List<String> estados = [
    'Aguascalientes',
    'Baja California',
    'Baja California Sur',
    'Campeche',
    'Chiapas',
    'Chihuahua',
    'Coahuila',
    'Colima',
    'Ciudad de México',
    'Durango',
    'Guanajuato',
    'Guerrero',
    'Hidalgo',
    'Jalisco',
    'México',
    'Michoacán',
    'Morelos',
    'Nayarit',
    'Nuevo León',
    'Oaxaca',
    'Puebla',
    'Querétaro',
    'Quintana Roo',
    'San Luis Potosí',
    'Sinaloa',
    'Sonora',
    'Tabasco',
    'Tamaulipas',
    'Tlaxcala',
    'Veracruz',
    'Yucatán',
    'Zacatecas',
  ];

  @override
  void dispose() {
    controlController.dispose();
    nombresController.dispose();
    apellidoPController.dispose();
    apellidoMController.dispose();
    curpController.dispose();
    usuarioController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _saveData() {
    if (_validateForm()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Datos guardados correctamente')),
      );
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ConfigPage(
            control: controlController.text,
            nombres: nombresController.text,
            apellidoP: apellidoPController.text,
            apellidoM: apellidoMController.text,
            fecha: '${selectedDay ?? ''}/${selectedMonth ?? ''}/${selectedYear ?? ''}',
            estado: selectedEstado ?? '',
            curp: curpController.text,
            usuario: usuarioController.text,
            password: passwordController.text,
            genero: selectedGenero ?? '',
          ),
        ),
      );
    }
  }

  void _showExitDialog() {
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

  bool _validateForm() {
    if (controlController.text.isEmpty ||
        nombresController.text.isEmpty ||
        apellidoPController.text.isEmpty ||
        apellidoMController.text.isEmpty ||
        selectedDay == null ||
        selectedMonth == null ||
        selectedYear == null ||
        selectedEstado == null ||
        curpController.text.isEmpty ||
        usuarioController.text.isEmpty ||
        passwordController.text.isEmpty ||
        selectedGenero == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, completa todos los campos')),
      );
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Datos del Usuario'),
      ),
      body: Container(
        color: const Color(0xFFFFC0CB),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildTextField('N° Control', controlController),
                              _buildTextField('Nombre(s)', nombresController),
                              _buildTextField('Apellido Paterno', apellidoPController),
                              _buildTextField('Apellido Materno', apellidoMController),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildDropdown('Día', days, selectedDay, (value) {
                                      setState(() {
                                        selectedDay = value;
                                      });
                                    }),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _buildDropdown('Mes', months, selectedMonth, (value) {
                                      setState(() {
                                        selectedMonth = value;
                                      });
                                    }),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _buildDropdown('Año', years, selectedYear, (value) {
                                      setState(() {
                                        selectedYear = value;
                                      });
                                    }),
                                  ),
                                ],
                              ),
                              _buildDropdown('Estado', estados, selectedEstado, (value) {
                                setState(() {
                                  selectedEstado = value;
                                });
                              }),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildTextField('CURP', curpController),
                                  ),
                                  const SizedBox(width: 8),
                                  ElevatedButton(
                                    onPressed: () {},
                                    child: const Text('Generar'),
                                  ),
                                ],
                              ),
                              _buildTextField('Usuario', usuarioController),
                              _buildTextField('Password', passwordController, obscureText: true),
                              const Text('Género'),
                              Row(
                                children: [
                                  Radio<String>(
                                    value: 'Femenino',
                                    groupValue: selectedGenero,
                                    onChanged: (value) {
                                      setState(() {
                                        selectedGenero = value;
                                      });
                                    },
                                  ),
                                  const Text('Femenino'),
                                  const SizedBox(width: 16),
                                  Radio<String>(
                                    value: 'Masculino',
                                    groupValue: selectedGenero,
                                    onChanged: (value) {
                                      setState(() {
                                        selectedGenero = value;
                                      });
                                    },
                                  ),
                                  const Text('Masculino'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _saveData,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                            ),
                            child: const Text('Guardar'),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _showExitDialog,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey,
                            ),
                            child: const Text('Salir'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, {bool obscureText = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> items, String? value, ValueChanged<String?> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: DropdownButtonFormField<String>(
        value: value,
        onChanged: onChanged,
        items: items.map((item) => DropdownMenuItem<String>(
          value: item,
          child: Text(item),
        )).toList(),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
