import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:gadget_manager/core/error/failures.dart';
import 'package:gadget_manager/core/usecase/usecase.dart';
import 'package:gadget_manager/domain/entities/object_entity.dart';
import 'package:gadget_manager/domain/repositories/object_repository.dart';

class PatchObjectParams extends Equatable {
  final String id;
  final Map<String, dynamic> data;

  const PatchObjectParams({required this.id, required this.data});

  @override
  List<Object> get props => [id, data];
}

class PatchObject implements UseCase<ObjectEntity, PatchObjectParams> {
  final ObjectRepository repository;

  PatchObject(this.repository);

  @override
  Future<Either<Failure, ObjectEntity>> call(PatchObjectParams params) {
    return repository.patchObject(params.id, params.data);
  }
}
