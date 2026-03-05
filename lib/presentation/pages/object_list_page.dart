import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gadget_manager/core/di/injection.dart';
import 'package:gadget_manager/presentation/bloc/object_bloc.dart';
import 'package:gadget_manager/presentation/bloc/object_event.dart';
import 'package:gadget_manager/presentation/bloc/object_state.dart';
import 'package:gadget_manager/presentation/widgets/object_card.dart';

class ObjectListPage extends StatefulWidget {
  const ObjectListPage({super.key});

  @override
  State<ObjectListPage> createState() => _ObjectListPageState();
}

class _ObjectListPageState extends State<ObjectListPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<ObjectBloc>(),
      child: Builder(
        builder: (context) {
          if (context.read<ObjectBloc>().state is ObjectInitial) {
            context.read<ObjectBloc>().add(LoadObjects());
          }

          return Scaffold(
            appBar: AppBar(
              title: const Text('Gadgets'),
              actions: [
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => context.push('/objects/create'),
                ),
              ],
            ),
            body: BlocBuilder<ObjectBloc, ObjectState>(
              builder: (context, state) {
                if (state is ObjectLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ObjectError) {
                  return Center(child: Text(state.message));
                } else if (state is ObjectsLoaded) {
                  if (state.objects.isEmpty) {
                    return const Center(child: Text('No objects found'));
                  }
                  return ListView.builder(
                    itemCount: state.objects.length,
                    itemBuilder: (context, index) {
                      final object = state.objects[index];
                      return ObjectCard(
                        object: object,
                        onTap: () => context.push('/objects/${object.id}'),
                      );
                    },
                  );
                }
                return const Center(child: Text('Press + to add gadgets'));
              },
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => context.read<ObjectBloc>().add(LoadObjects()),
              child: const Icon(Icons.refresh),
            ),
          );
        }
      ),
    );
  }
}
