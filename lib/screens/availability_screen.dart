import 'package:flutter/material.dart';
import '../core/theme.dart';

class AvailabilityScreen extends StatelessWidget {
  const AvailabilityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Disponibilidad de Servicios',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 28),
          ),
          const SizedBox(height: 24),
          _buildServiceRow('Portal Ciudadano', 'Operacional', Colors.green),
          _buildServiceRow('Base de Datos Oracle', 'Degradado', AppTheme.accentYellow),
          _buildServiceRow('API de Consultas', 'Operacional', Colors.green),
          _buildServiceRow('Servicio de Autenticación', 'Inactivo', Colors.red),
          _buildServiceRow('Pasarela de Pagos', 'Operacional', Colors.green),
        ],
      ),
    );
  }

  Widget _buildServiceRow(String name, String status, Color statusColor) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          status == 'Operacional' ? Icons.check_circle : (status == 'Degradado' ? Icons.warning : Icons.error),
          color: statusColor,
          size: 32,
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status,
            style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
