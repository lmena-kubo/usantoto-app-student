
import 'package:internet_connection_checker/internet_connection_checker.dart';

abstract class NetWorkInfo {
  Future<bool> get isConnected;
}

class NetWorkInfoImpl implements NetWorkInfo {

  InternetConnectionChecker connectionChecker;

  NetWorkInfoImpl({
    required this.connectionChecker
  });

  @override
  Future<bool> get isConnected async {
    final customChecker = InternetConnectionChecker.createInstance(
      addresses: [
        AddressCheckOption(uri: Uri.parse('https://api.github.com/users/octocat')),
        AddressCheckOption(
          uri: Uri.parse('https://api.agify.io/?name=michael'),
        ),
      ],
    );
    bool isConnected = await customChecker.hasConnection;
    return isConnected;
  }

}
