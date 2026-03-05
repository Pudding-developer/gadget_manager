import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gadget_manager/domain/entities/object_entity.dart';
import 'package:gadget_manager/presentation/bloc/object_bloc.dart';
import 'package:gadget_manager/presentation/bloc/object_event.dart';
import 'package:gadget_manager/presentation/bloc/object_state.dart';
import 'package:gadget_manager/presentation/widgets/object_form.dart';

class ObjectEditPage extends StatefulWidget {
  final String id;
  const ObjectEditPage({super.key, required this.id});

  @override
  State<ObjectEditPage> createState() => _ObjectEditPageState();
}

class _ObjectEditPageState extends State<ObjectEditPage> {
  @override
  void initState() {
    super.initState();
    context.read<ObjectBloc>().add(LoadObject(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Object')),
      body: BlocConsumer<ObjectBloc, ObjectState>(
        listener: (context, state) {
          if (state is ObjectUpdated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Object updated successfully')),
            );
            context.pop(); // Back to detail
            context.read<ObjectBloc>().add(LoadObject(widget.id)); // Reload details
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
            return ObjectForm(
              initialObject: state.object,
              onSubmit: (object) {
                final updateData = ObjectEntity(
                  id: widget.id, 
                  name: object.name, 
                  data: object.data,
                );
                context.read<ObjectBloc>().add(UpdateObject(updateData));
              },
            );
          } else if (state is ObjectError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text('Loading...'));
        },
      ),
    );
  }
}
