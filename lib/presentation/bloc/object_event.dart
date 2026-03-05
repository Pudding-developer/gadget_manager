import 'package:equatable/equatable.dart';
import 'package:gadget_manager/domain/entities/object_entity.dart';

abstract class ObjectEvent extends Equatable {
  const ObjectEvent();

  @override
  List<Object> get props => [];
}

class LoadObjects extends ObjectEvent {}

class LoadObject extends ObjectEvent {
  final String id;
  const LoadObject(this.id);
  @override
  List<Object> get props => [id];
}

class CreateObject extends ObjectEvent {
  final ObjectEntity object;
  const CreateObject(this.object);
  @override
  List<Object> get props => [object];
}

class UpdateObject extends ObjectEvent {
  final ObjectEntity object;
  const UpdateObject(this.object);
  @override
  List<Object> get props => [object];
}

class PatchObject extends ObjectEvent {
  final String id;
  final Map<String, dynamic> data;
  const PatchObject({required this.id, required this.data});
  @override
  List<Object> get props => [id, data];
}

class DeleteObject extends ObjectEvent {
  final String id;
  const DeleteObject(this.id);
  @override
  List<Object> get props => [id];
}
