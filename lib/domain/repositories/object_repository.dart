import 'package:dartz/dartz.dart';
import 'package:gadget_manager/core/error/failures.dart';
import 'package:gadget_manager/domain/entities/object_entity.dart';

abstract class ObjectRepository {
  Future<Either<Failure, List<ObjectEntity>>> getAllObjects();
  Future<Either<Failure, ObjectEntity>> getObject(String id);
  Future<Either<Failure, ObjectEntity>> createObject(ObjectEntity object);
  Future<Either<Failure, ObjectEntity>> updateObject(ObjectEntity object);
  Future<Either<Failure, ObjectEntity>> patchObject(String id, Map<String, dynamic> data);
  Future<Either<Failure, void>> deleteObject(String id);
}
