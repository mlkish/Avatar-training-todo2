import 'package:todo/constants/constants/constants.dart';

const String apiPath = "${Constants.apiUrl}/api";

class RequestConstantsEndpoints {
  static const String login = '$apiPath/auth/login';
  static const String register = '$apiPath/auth/register';
}
