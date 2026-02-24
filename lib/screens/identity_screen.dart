import 'package:flutter/material.dart';
import '../core/theme.dart';

class IdentityScreen extends StatelessWidget {
  const IdentityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Eventos de Identidad',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 28),
          ),
          const SizedBox(height: 24),
          Card(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingTextStyle: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryBlue),
                columns: const [
                  DataColumn(label: Text('Usuario')),
                  DataColumn(label: Text('Evento')),
                  DataColumn(label: Text('Fecha y Hora')),
                  DataColumn(label: Text('IP Origen')),
                  DataColumn(label: Text('Estado')),
                ],
                rows: const [
                  DataRow(cells: [
                    DataCell(Text('admin@minenergia.gov.co')),
                    DataCell(Text('Inicio de sesión exitoso')),
                    DataCell(Text('2023-10-25 08:30:12')),
                    DataCell(Text('192.168.1.45')),
                    DataCell(Text('Éxito', style: TextStyle(color: Colors.green))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('analista1@minenergia.gov.co')),
                    DataCell(Text('Cambio de contraseña')),
                    DataCell(Text('2023-10-25 09:12:05')),
                    DataCell(Text('172.16.0.4')),
                    DataCell(Text('Éxito', style: TextStyle(color: Colors.green))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('desconocido@gov.co')),
                    DataCell(Text('Intento fallido (Contraseña)')),
                    DataCell(Text('2023-10-25 09:45:00')),
                    DataCell(Text('201.245.x.x')),
                    DataCell(Text('Fallido', style: TextStyle(color: Colors.red))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('operador2@minenergia.gov.co')),
                    DataCell(Text('Cierre de sesión')),
                    DataCell(Text('2023-10-25 10:05:22')),
                    DataCell(Text('192.168.2.11')),
                    DataCell(Text('Éxito', style: TextStyle(color: Colors.green))),
                  ]),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
