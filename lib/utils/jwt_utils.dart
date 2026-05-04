import 'package:jwt_decoder/jwt_decoder.dart';

class JwtUtils {


  Map<String, dynamic>? decodedAccessToken(String accessToken) {
    Map<String, dynamic>? arrItem = JwtDecoder.decode(accessToken);
    return arrItem;
  }


}
