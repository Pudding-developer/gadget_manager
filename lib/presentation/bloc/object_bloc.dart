import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gadget_manager/core/usecase/usecase.dart';
import 'package:gadget_manager/domain/usecases/create_object.dart' as uc;
import 'package:gadget_manager/domain/usecases/delete_object.dart' as uc;
import 'package:gadget_manager/domain/usecases/get_all_objects.dart' as uc;
import 'package:gadget_manager/domain/usecases/get_object.dart' as uc;
import 'package:gadget_manager/domain/usecases/patch_object.dart' as uc;
import 'package:gadget_manager/domain/usecases/update_object.dart' as uc;

import 'package:gadget_manager/presentation/bloc/object_event.dart';
import 'package:gadget_manager/presentation/bloc/object_state.dart';

class ObjectBloc extends Bloc<ObjectEvent, ObjectState> {
  final uc.GetAllObjects getAllObjects;
  final uc.GetObject getObject;
  final uc.CreateObject createObject;
  final uc.UpdateObject updateObject;
  final uc.PatchObject patchObject;
  final uc.DeleteObject deleteObject;

  ObjectBloc({
    required this.getAllObjects,
    required this.getObject,
    required this.createObject,
    required this.updateObject,
    required this.patchObject,
    required this.deleteObject,
  }) : super(ObjectInitial()) {
    on<LoadObjects>(_onLoadObjects);
    on<LoadObject>(_onLoadObject);
    on<CreateObject>(_onCreateObject);
    on<UpdateObject>(_onUpdateObject);
    on<PatchObject>(_onPatchObject);
    on<DeleteObject>(_onDeleteObject);
  }

  Future<void> _onLoadObjects(LoadObjects event, Emitter<ObjectState> emit) async {
    emit(ObjectLoading());
    final result = await getAllObjects(NoParams());
    result.fold(
      (failure) => emit(ObjectError(failure.message)),
      (objects) => emit(ObjectsLoaded(objects)),
    );
  }

  Future<void> _onLoadObject(LoadObject event, Emitter<ObjectState> emit) async {
    emit(ObjectLoading());
    final result = await getObject(event.id);
    result.fold(
      (failure) => emit(ObjectError(failure.message)),
      (object) => emit(ObjectLoaded(object)),
    );
  }

  Future<void> _onCreateObject(CreateObject event, Emitter<ObjectState> emit) async {
    emit(ObjectLoading());
    final result = await createObject(event.object);
    result.fold(
      (failure) => emit(ObjectError(failure.message)),
      (object) => emit(ObjectCreated(object)),
    );
  }

  Future<void> _onUpdateObject(UpdateObject event, Emitter<ObjectState> emit) async {
    emit(ObjectLoading());
    final result = await updateObject(event.object);
    result.fold(
      (failure) => emit(ObjectError(failure.message)),
      (object) => emit(ObjectUpdated(object)),
    );
  }

  Future<void> _onPatchObject(PatchObject event, Emitter<ObjectState> emit) async {
    emit(ObjectLoading());
    final result = await patchObject(uc.PatchObjectParams(id: event.id, data: event.data));
    result.fold(
      (failure) => emit(ObjectError(failure.message)),
      (object) => emit(ObjectUpdated(object)),
    );
  }

  Future<void> _onDeleteObject(DeleteObject event, Emitter<ObjectState> emit) async {
    emit(ObjectLoading());
    final result = await deleteObject(event.id);
    result.fold(
      (failure) => emit(ObjectError(failure.message)),
      (_) => emit(ObjectDeleted(event.id)),
    );
  }
}
