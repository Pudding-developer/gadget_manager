import 'package:dartz/dartz.dart';
import 'package:gadget_manager/core/error/failures.dart';
import 'package:gadget_manager/core/usecase/usecase.dart';
import 'package:gadget_manager/domain/entities/object_entity.dart';
import 'package:gadget_manager/domain/repositories/object_repository.dart';

class GetObject implements UseCase<ObjectEntity, String> {
  final ObjectRepository repository;

  GetObject(this.repository);

  @override
  Future<Either<Failure, ObjectEntity>> call(String id) {
    return repository.getObject(id);
  }
}
