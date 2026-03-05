import 'package:dartz/dartz.dart';
import 'package:gadget_manager/core/error/failures.dart';
import 'package:gadget_manager/core/usecase/usecase.dart';
import 'package:gadget_manager/domain/repositories/object_repository.dart';

class DeleteObject implements UseCase<void, String> {
  final ObjectRepository repository;

  DeleteObject(this.repository);

  @override
  Future<Either<Failure, void>> call(String id) {
    return repository.deleteObject(id);
  }
}
