import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:gadget_manager/domain/entities/object_entity.dart';

class ObjectForm extends StatefulWidget {
  final ObjectEntity? initialObject;
  final void Function(ObjectEntity object) onSubmit;

  const ObjectForm({super.key, this.initialObject, required this.onSubmit});

  @override
  State<ObjectForm> createState() => _ObjectFormState();
}

class _ObjectFormState extends State<ObjectForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _dataController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialObject?.name ?? '');
    
    String initialData = '';
    if (widget.initialObject?.data != null) {
      initialData = jsonEncode(widget.initialObject!.data);
    }
    _dataController = TextEditingController(text: initialData);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _dataController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Map<String, dynamic>? dataMap;
      if (_dataController.text.trim().isNotEmpty) {
        try {
          dataMap = jsonDecode(_dataController.text) as Map<String, dynamic>;
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Invalid JSON in data field')),
          );
          return;
        }
      }

      final object = ObjectEntity(
        id: widget.initialObject?.id ?? '', // empty for create
        name: _nameController.text,
        data: dataMap,
      );
      widget.onSubmit(object);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter a name';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _dataController,
            decoration: const InputDecoration(
              labelText: 'Data (Valid JSON format)',
              hintText: '{"color": "red", "price": 100}',
              border: OutlineInputBorder(),
            ),
            maxLines: 5,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _submit,
            child: Text(widget.initialObject == null ? 'Create' : 'Update'),
          ),
        ],
      ),
    );
  }
}
