import 'package:flutter/material.dart';
import '../core/theme.dart';

class QueriesScreen extends StatefulWidget {
  const QueriesScreen({super.key});

  @override
  State<QueriesScreen> createState() => _QueriesScreenState();
}

class _QueriesScreenState extends State<QueriesScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> _mockResults = List.generate(10, (index) => {
    'id': 'REQ-${1000 + index}',
    'title': 'Solicitud de información sobre proyecto minero ${index + 1}',
    'status': index % 3 == 0 ? 'Resuelto' : 'En proceso',
    'date': '2023-10-${(index + 1).toString().padLeft(2, "0")}',
  });

  void _showQueryDetailsModal(BuildContext context, Map<String, String> query) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Detalle de Consulta', style: Theme.of(context).textTheme.titleLarge),
                  IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
                ],
              ),
              const Divider(),
              const SizedBox(height: 16),
              _buildDetailRow('ID', query['id']!),
              _buildDetailRow('Asunto', query['title']!),
              _buildDetailRow('Estado', query['status']!),
              _buildDetailRow('Fecha', query['date']!),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cerrar Módulo'),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 80, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textLight))),
          Expanded(child: Text(value, style: const TextStyle(color: AppTheme.textDark))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Frontend de Consultas',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 28),
          ),
          const SizedBox(height: 24),
          // Search Bar
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Buscar consulta por ID o asunto...',
              prefixIcon: const Icon(Icons.search, color: AppTheme.primaryBlue),
              suffixIcon: IconButton(
                icon: const Icon(Icons.filter_list),
                onPressed: () {},
              ),
              filled: true,
              fillColor: AppTheme.pureWhite,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.builder(
              itemCount: _mockResults.length,
              itemBuilder: (context, index) {
                final result = _mockResults[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    title: Text(result['title']!, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('ID: ${result['id']} • Fecha: ${result['date']}'),
                    trailing: Chip(
                      label: Text(result['status']!, style: const TextStyle(fontSize: 12)),
                      backgroundColor: result['status'] == 'Resuelto' 
                          ? Colors.green.withOpacity(0.1) 
                          : AppTheme.accentYellow.withOpacity(0.2),
                      labelStyle: TextStyle(
                        color: result['status'] == 'Resuelto' ? Colors.green[800] : Colors.orange[800],
                      ),
                    ),
                    onTap: () => _showQueryDetailsModal(context, result),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
