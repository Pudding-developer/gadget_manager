import 'package:equatable/equatable.dart';
import 'package:gadget_manager/domain/entities/object_entity.dart';

abstract class ObjectState extends Equatable {
  const ObjectState();
  
  @override
  List<Object?> get props => [];
}

class ObjectInitial extends ObjectState {}

class ObjectLoading extends ObjectState {}

class ObjectsLoaded extends ObjectState {
  final List<ObjectEntity> objects;
  const ObjectsLoaded(this.objects);
  @override
  List<Object?> get props => [objects];
}

class ObjectLoaded extends ObjectState {
  final ObjectEntity object;
  const ObjectLoaded(this.object);
  @override
  List<Object?> get props => [object];
}

class ObjectCreated extends ObjectState {
  final ObjectEntity object;
  const ObjectCreated(this.object);
  @override
  List<Object?> get props => [object];
}

class ObjectUpdated extends ObjectState {
  final ObjectEntity object;
  const ObjectUpdated(this.object);
  @override
  List<Object?> get props => [object];
}

class ObjectDeleted extends ObjectState {
  final String id;
  const ObjectDeleted(this.id);
  @override
  List<Object?> get props => [id];
}

class ObjectError extends ObjectState {
  final String message;
  const ObjectError(this.message);
  @override
  List<Object?> get props => [message];
}
