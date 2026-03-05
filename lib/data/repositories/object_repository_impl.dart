import 'package:dartz/dartz.dart';
import 'package:gadget_manager/core/error/exceptions.dart';
import 'package:gadget_manager/core/error/failures.dart';
import 'package:gadget_manager/data/datasources/object_remote_datasource.dart';
import 'package:gadget_manager/data/models/object_model.dart';
import 'package:gadget_manager/domain/entities/object_entity.dart';
import 'package:gadget_manager/domain/repositories/object_repository.dart';

class ObjectRepositoryImpl implements ObjectRepository {
  final ObjectRemoteDataSource remoteDataSource;

  ObjectRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ObjectEntity>>> getAllObjects() async {
    try {
      final remoteData = await remoteDataSource.getAllObjects();
      return Right(remoteData);
    } on ServerException {
      return const Left(ServerFailure('Server Error'));
    } on NetworkException {
      return const Left(NetworkFailure('Network Error'));
    } on NotFoundException {
      return const Left(NotFoundFailure('Not Found'));
    }
  }

  @override
  Future<Either<Failure, ObjectEntity>> getObject(String id) async {
    try {
      final remoteData = await remoteDataSource.getObject(id);
      return Right(remoteData);
    } on ServerException {
      return const Left(ServerFailure('Server Error'));
    } on NetworkException {
      return const Left(NetworkFailure('Network Error'));
    } on NotFoundException {
      return const Left(NotFoundFailure('Object Not Found'));
    }
  }

  @override
  Future<Either<Failure, ObjectEntity>> createObject(ObjectEntity object) async {
    try {
      final model = ObjectModel(
        id: object.id,
        name: object.name,
        data: object.data,
      );
      final remoteData = await remoteDataSource.createObject(model);
      return Right(remoteData);
    } on ServerException {
      return const Left(ServerFailure('Server Error'));
    } on NetworkException {
      return const Left(NetworkFailure('Network Error'));
    }
  }

  @override
  Future<Either<Failure, ObjectEntity>> updateObject(ObjectEntity object) async {
    try {
      final model = ObjectModel(
        id: object.id,
        name: object.name,
        data: object.data,
      );
      final remoteData = await remoteDataSource.updateObject(model);
      return Right(remoteData);
    } on ServerException {
      return const Left(ServerFailure('Server Error'));
    } on NetworkException {
      return const Left(NetworkFailure('Network Error'));
    } on NotFoundException {
      return const Left(NotFoundFailure('Object Not Found'));
    }
  }

  @override
  Future<Either<Failure, ObjectEntity>> patchObject(String id, Map<String, dynamic> data) async {
    try {
      final remoteData = await remoteDataSource.patchObject(id, data);
      return Right(remoteData);
    } on ServerException {
      return const Left(ServerFailure('Server Error'));
    } on NetworkException {
      return const Left(NetworkFailure('Network Error'));
    } on NotFoundException {
      return const Left(NotFoundFailure('Object Not Found'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteObject(String id) async {
    try {
      await remoteDataSource.deleteObject(id);
      return const Right(null);
    } on ServerException {
      return const Left(ServerFailure('Server Error'));
    } on NetworkException {
      return const Left(NetworkFailure('Network Error'));
    } on NotFoundException {
      return const Left(NotFoundFailure('Object Not Found'));
    }
  }
}
