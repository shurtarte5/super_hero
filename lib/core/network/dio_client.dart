import 'package:dio/dio.dart';
import 'package:super_hero/core/constants/api_constants.dart';

class DioClient {
  late final Dio _dio;
  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',

        },
        validateStatus: (status){
          return status != null && status < 500;
        }
      ),
    );

    _dio.interceptors.add(_createLoggingInterceptor());
  }
  Dio get dio => _dio;

   // ANSI color codes
  static const _cyan   = '\x1B[36m';
  static const _green  = '\x1B[32m';
  static const _red    = '\x1B[31m';
  static const _bold   = '\x1B[1m';
  static const _reset  = '\x1B[0m';

  Interceptor _createLoggingInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        print('$_bold$_cyan----- REQUEST [${options.method}] -----$_reset');
        print('$_cyan PATH   : ${options.uri}$_reset');
        print('$_cyan HEADERS: ${options.headers}$_reset');
        print('$_cyan DATA   : ${options.data}$_reset');
        print('$_cyan-------------------------------$_reset');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        print('$_bold$_green----- RESPONSE [${response.statusCode}] -----$_reset');
        print('$_green PATH: ${response.requestOptions.uri}$_reset');
        print('$_green DATA: ${response.data}$_reset');
        print('$_green-----------------------------------$_reset');
        return handler.next(response);
      },
      onError: (error, handler) {
        print('$_bold$_red----- ERROR [${error.response?.statusCode}] -----$_reset');
        print('$_red PATH : ${error.requestOptions.uri}$_reset');
        print('$_red ERROR: ${error.message}$_reset');
        print('$_red----------------------------------$_reset');
        return handler.next(error);
      },
    );
  }

}
