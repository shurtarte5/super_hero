import 'package:dio/dio.dart';
import '../core/constants/api_constants.dart';
import '../core/network/dio_client.dart';
import '../core/network/api_error.dart';
import 'model/superhero_response.dart';
import 'dart:convert';
import 'repository.dart';

class RepositoryImpl implements Repository {
  final DioClient _dioClient;

  RepositoryImpl({DioClient? dioClient})
      : _dioClient = dioClient ?? DioClient();

  @override
  Future<SuperheroResponse> fetchSuperheroInfo(String name) async {
    try {
      final response = await _dioClient.dio.get(
        ApiConstants.searchEndpoint(name),
      );

      if (response.statusCode == 200) {
        final jsonData = response.data is String
            ? jsonDecode(response.data)
            : response.data;
        return SuperheroResponse.fromJson(jsonData);
      } else {
        throw ApiError(
          message: 'Error al buscar superhéroe',
          statusCode: response.statusCode,
          data: response.data,
        );
      }
    } on DioException catch (dioError) {
      throw ApiError.fromDioError(dioError);
    } catch (e) {
      throw ApiError(message: 'Error inesperado: $e', statusCode: null);
    }
  }
}