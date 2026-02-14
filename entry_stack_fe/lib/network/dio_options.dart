import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

BaseOptions apiOptions = BaseOptions(baseUrl: dotenv.get('API_BASE_URL'));
Dio api = Dio(apiOptions);

BaseOptions authOptions = BaseOptions(
  baseUrl: "${dotenv.get('API_BASE_URL')}auth/",
);
Dio authApi = Dio(authOptions);
