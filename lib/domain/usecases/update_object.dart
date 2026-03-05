import 'package:dartz/dartz.dart';
import 'package:gadget_manager/core/error/failures.dart';
import 'package:gadget_manager/core/usecase/usecase.dart';
import 'package:gadget_manager/domain/entities/object_entity.dart';
import 'package:gadget_manager/domain/repositories/object_repository.dart';

class UpdateObject implements UseCase<ObjectEntity, ObjectEntity> {
  final ObjectRepository repository;

  UpdateObject(this.repository);

  @override
  Future<Either<Failure, ObjectEntity>> call(ObjectEntity object) {
    return repository.updateObject(object);
  }
}
