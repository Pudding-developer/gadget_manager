import 'package:flutter/material.dart';
import 'package:gadget_manager/domain/entities/object_entity.dart';

class ObjectCard extends StatelessWidget {
  final ObjectEntity object;
  final VoidCallback onTap;

  const ObjectCard({super.key, required this.object, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(object.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('ID: ${object.id}'),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
