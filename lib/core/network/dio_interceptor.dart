import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:todo/constants/constants/constants.dart';

class DioFactory {

  Future<Dio> getDio() async{
    Dio dio = Dio();

    dio.options = BaseOptions(
      baseUrl: Constants.apiUrl,
      headers: {
        "lang" : "ar"
      }, 
      receiveTimeout: Duration(seconds: 60),
      sendTimeout: Duration(seconds: 60)
    );

    if(!kReleaseMode){
      dio.interceptors.add(PrettyDioLogger(
        request: true,
        responseBody: true,
        responseHeader: true, 
        requestHeader: true,
        requestBody: true
      ));
    }

    return dio;
  }
}