import 'package:dartz/dartz.dart';
import 'package:gadget_manager/core/error/failures.dart';
import 'package:gadget_manager/core/usecase/usecase.dart';
import 'package:gadget_manager/domain/entities/object_entity.dart';
import 'package:gadget_manager/domain/repositories/object_repository.dart';

class GetAllObjects implements UseCase<List<ObjectEntity>, NoParams> {
  final ObjectRepository repository;

  GetAllObjects(this.repository);

  @override
  Future<Either<Failure, List<ObjectEntity>>> call(NoParams params) {
    return repository.getAllObjects();
  }
}
