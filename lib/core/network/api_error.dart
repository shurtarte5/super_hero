import 'package:dio/dio.dart';

class ApiError implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  ApiError({
    required this.message,
    this.statusCode,
    this.data,
  });

  @override
  String toString() => 'ApiError: $message (Status: $statusCode)';

  // Factory constructors para diferentes tipos de errores

  factory ApiError.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiError(
          message: 'Tiempo de conexión agotado. Verifica tu internet.',
          statusCode: null,
        );

      case DioExceptionType.sendTimeout:
        return ApiError(
          message: 'Tiempo de envío agotado. Intenta de nuevo.',
          statusCode: null,
        );

      case DioExceptionType.receiveTimeout:
        return ApiError(
          message: 'Tiempo de respuesta agotado. El servidor no responde.',
          statusCode: null,
        );

      case DioExceptionType.badResponse:
        // Error del servidor (4xx, 5xx)
        final statusCode = error.response?.statusCode;
        final data = error.response?.data;

        if (statusCode == 404) {
          return ApiError(
            message: 'Superhéroe no encontrado',
            statusCode: statusCode,
            data: data,
          );
        } else if (statusCode == 401) {
          return ApiError(
            message: 'No autorizado. API key inválida.',
            statusCode: statusCode,
            data: data,
          );
        } else if (statusCode != null && statusCode >= 500) {
          return ApiError(
            message: 'Error del servidor. Intenta más tarde.',
            statusCode: statusCode,
            data: data,
          );
        }

        return ApiError(
          message: 'Error del servidor: ${error.response?.statusMessage}',
          statusCode: statusCode,
          data: data,
        );

      case DioExceptionType.cancel:
        return ApiError(
          message: 'Petición cancelada',
          statusCode: null,
        );

      case DioExceptionType.badCertificate:
        return ApiError(
          message: 'Error de certificado SSL',
          statusCode: null,
        );

      case DioExceptionType.connectionError:
        return ApiError(
          message: 'Sin conexión a internet',
          statusCode: null,
        );

      default:
        return ApiError(
          message: 'Error desconocido: ${error.message}',
          statusCode: null,
        );
    }
  }
}