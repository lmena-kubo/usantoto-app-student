import '../../core/core.dart';
import '../log/kubo_logger.dart';

String? _previousRoute;

class RouterHandle {
  static const _logger = KuboLogger('RouterHandle');

  static String? onNavigate(String currentRoute, AuthStates authState) {
    _logger.debug('previousRoute: $_previousRoute');
    _logger.debug('currentRoute: $currentRoute');
    _logger.debug('authState: ${authState.runtimeType}');

    if(authState == AuthStates.expireToken){
      return "/auth-options";
    }

    return null;
  }
}