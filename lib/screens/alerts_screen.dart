import 'package:flutter/material.dart';
import '../core/theme.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Informes de Alertas',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 28),
          ),
          const SizedBox(height: 24),
          _buildAlertCard('Alta carga en base de datos', 'CRÍTICO', 'La base de datos principal está al 95% de su capacidad comercial.', '2 mins ago'),
          _buildAlertCard('Latencia en API', 'ADVERTENCIA', 'El tiempo de respuesta del API de consultas ha subido a 2.5s', '15 mins ago'),
          _buildAlertCard('Fallo en sincronización', 'ERROR', 'Job de sincronización con registraduría falló.', '1 hr ago'),
        ],
      ),
    );
  }

  Widget _buildAlertCard(String title, String level, String desc, String time) {
    Color levelColor = level == 'CRÍTICO' ? Colors.red : (level == 'ERROR' ? Colors.orange : AppTheme.accentYellow);
    
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.warning_rounded, color: levelColor),
                    const SizedBox(width: 8),
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                Text(time, style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: levelColor.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
              child: Text(level, style: TextStyle(color: levelColor, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),
            Text(desc, style: const TextStyle(color: AppTheme.textDark)),
          ],
        ),
      ),
    );
  }
}
