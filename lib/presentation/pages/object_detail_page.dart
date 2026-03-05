import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gadget_manager/presentation/bloc/object_bloc.dart';
import 'package:gadget_manager/presentation/bloc/object_event.dart';
import 'package:gadget_manager/presentation/bloc/object_state.dart';
import 'package:gadget_manager/presentation/widgets/object_data_tile.dart';

class ObjectDetailPage extends StatefulWidget {
  final String id;
  const ObjectDetailPage({super.key, required this.id});

  @override
  State<ObjectDetailPage> createState() => _ObjectDetailPageState();
}

class _ObjectDetailPageState extends State<ObjectDetailPage> {
  @override
  void initState() {
    super.initState();
    context.read<ObjectBloc>().add(LoadObject(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Object Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => context.push('/objects/${widget.id}/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              context.read<ObjectBloc>().add(DeleteObject(widget.id));
            },
          ),
        ],
      ),
      body: BlocConsumer<ObjectBloc, ObjectState>(
        listener: (context, state) {
          if (state is ObjectDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Object deleted successfully')),
            );
            context.pop(); // go back
            context.read<ObjectBloc>().add(LoadObjects()); // refresh list
          } else if (state is ObjectError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          if (state is ObjectLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ObjectLoaded && state.object.id == widget.id) {
            final object = state.object;
            return ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                ObjectDataTile(label: 'ID', value: object.id),
                ObjectDataTile(label: 'Name', value: object.name),
                const SizedBox(height: 16),
                const Text('Data:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 8),
                if (object.data != null && object.data!.isNotEmpty)
                  ...object.data!.entries.map(
                    (e) => ObjectDataTile(label: e.key, value: e.value.toString()),
                  )
                else
                  const Text('No additional data'),
              ],
            );
          } else if (state is ObjectError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text('Loading or not found...'));
        },
      ),
    );
  }
}
