
import 'package:assets_audio_player_plus/assets_audio_player.dart';

import '../log/kubo_logger.dart';

class StreamingService {
  static const KuboLogger _logger = KuboLogger('Streaming_Service');
  AssetsAudioPlayerPlus assetsAudioPlayer = AssetsAudioPlayerPlus();

  static StreamingService? _instance;
  static StreamingService get instance {
    _instance ??= StreamingService._();
    return _instance!;
  }

  StreamingService._();

  play({
    required String urlStreaming,
    String title ="Santoto Stereo",
    String artist = "Al aire",
    String album = "Santoto Stereo",
    String image =  "img_logo_splash.png",
    required Function(AssetsAudioPlayerPlus player) customPlayPause,
    required Function(String error) showError,
    required Function whenComplete
  }
  ) async {
    try {
      await assetsAudioPlayer.open(Audio.network(urlStreaming,
        metas: Metas(
          title: title,
          artist: artist,
          album:  album,
          image: MetasImage.asset("assets/png/$image")),
          ),
          showNotification: true,
          notificationSettings: NotificationSettings(
              customPlayPauseAction: (player) => customPlayPause(player)
          )
      ).whenComplete(() => whenComplete(),).onError((error,_)=>showError(error.toString()));
    } catch (error) {
      _logger.debug(error.toString());
      showError(error.toString());
    }
  }

  pause() async {
    try {
      await assetsAudioPlayer.pause();
    } catch (t) {}
  }

  dispose(){
    assetsAudioPlayer.stop();
   // assetsAudioPlayer.dispose();
  }
}
