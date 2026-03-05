import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gadget_manager/presentation/bloc/object_bloc.dart';
import 'package:gadget_manager/presentation/bloc/object_event.dart';
import 'package:gadget_manager/presentation/bloc/object_state.dart';
import 'package:gadget_manager/presentation/widgets/object_form.dart';

class ObjectCreatePage extends StatelessWidget {
  const ObjectCreatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Object')),
      body: BlocConsumer<ObjectBloc, ObjectState>(
        listener: (context, state) {
          if (state is ObjectCreated) {
             ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Object created! ID: ${state.object.id}')),
            );
            context.pop();
            context.read<ObjectBloc>().add(LoadObjects());
          } else if (state is ObjectError) {
             ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          if (state is ObjectLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return ObjectForm(
            onSubmit: (object) {
              context.read<ObjectBloc>().add(CreateObject(object));
            },
          );
        },
      ),
    );
  }
}
