import 'package:dio/dio.dart';
import 'package:gadget_manager/core/error/exceptions.dart';
import 'package:gadget_manager/core/network/api_client.dart';
import 'package:gadget_manager/data/models/object_model.dart';

abstract class ObjectRemoteDataSource {
  Future<List<ObjectModel>> getAllObjects();
  Future<ObjectModel> getObject(String id);
  Future<ObjectModel> createObject(ObjectModel object);
  Future<ObjectModel> updateObject(ObjectModel object);
  Future<ObjectModel> patchObject(String id, Map<String, dynamic> data);
  Future<void> deleteObject(String id);
}

class ObjectRemoteDataSourceImpl implements ObjectRemoteDataSource {
  final ApiClient apiClient;

  ObjectRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<ObjectModel>> getAllObjects() async {
    try {
      final response = await apiClient.dio.get('/objects');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => ObjectModel.fromJson(json)).toList();
      } else {
        throw ServerException();
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) throw NotFoundException();
      throw NetworkException();
    }
  }

  @override
  Future<ObjectModel> getObject(String id) async {
    try {
      final response = await apiClient.dio.get('/objects/$id');
      if (response.statusCode == 200) {
        return ObjectModel.fromJson(response.data);
      } else if (response.statusCode == 404) {
        throw NotFoundException();
      } else {
        throw ServerException();
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) throw NotFoundException();
      throw NetworkException();
    }
  }

  @override
  Future<ObjectModel> createObject(ObjectModel object) async {
    try {
      final response = await apiClient.dio.post('/objects', data: object.toJson());
      if (response.statusCode == 200 || response.statusCode == 201) {
        return ObjectModel.fromJson(response.data);
      } else {
        throw ServerException();
      }
    } on DioException {
      throw NetworkException();
    }
  }

  @override
  Future<ObjectModel> updateObject(ObjectModel object) async {
    try {
      final response = await apiClient.dio.put('/objects/${object.id}', data: object.toJson());
      if (response.statusCode == 200) {
        return ObjectModel.fromJson(response.data);
      } else {
        throw ServerException();
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) throw NotFoundException();
      throw NetworkException();
    }
  }

  @override
  Future<ObjectModel> patchObject(String id, Map<String, dynamic> data) async {
    try {
      final response = await apiClient.dio.patch('/objects/$id', data: data);
      if (response.statusCode == 200) {
        return ObjectModel.fromJson(response.data);
      } else {
        throw ServerException();
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) throw NotFoundException();
      throw NetworkException();
    }
  }

  @override
  Future<void> deleteObject(String id) async {
    try {
      final response = await apiClient.dio.delete('/objects/$id');
      if (response.statusCode != 200) {
        // restful-api.dev returns 200 and a generic message for success. 
        if (response.statusCode == 404) throw NotFoundException();
        throw ServerException();
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) throw NotFoundException();
      throw NetworkException();
    }
  }
}
