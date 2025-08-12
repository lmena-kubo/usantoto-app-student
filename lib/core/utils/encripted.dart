import 'package:encrypt/encrypt.dart' as cript;

import '../../config/api/api.dart';


class EncryptionUtil{

  static Map<String,String> encryptPwdIv(String value) {
    var key = cript.Key.fromUtf8(Environment.secretKeyHash);
    var iv = cript.IV.fromSecureRandom(16);
    var encrypter = cript.Encrypter(cript.AES(key,mode: cript.AESMode.cbc));

    var iv16 = iv.base16;
    var encrypted = encrypter.encrypt(value,iv:iv);
    var encrypted16 = encrypted.base16;
    var encrypted64 = encrypted.base64;

    return {
      'iv':iv16,
      'encrypted':encrypted64
    } ;
  }
}