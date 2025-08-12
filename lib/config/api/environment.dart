import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {

  static initEnvironment() async {
    await dotenv.load(fileName: ".env");
  }

  static  String apiUrl        = dotenv.env['API_URL'] ?? 'not found';
  static  String secretKeyHash = dotenv.env["SECRET_KEY_HASH"] ?? "";
  static  String lengthSecureRandom = dotenv.env["LENGTH_SECURE_RANDOM"] ?? "0";

}