import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smart_upgrader/src/update_model.dart';

class UpdateApiService {
  static const int _retryCount = 3;
  static const Duration _timeout = Duration(seconds: 5);

  Future<UpdateModel?> fetchUpdate(String url) async {
    for (int i = 0; i < _retryCount; i++) {
      try {
        final response =
        await http.get(Uri.parse(url)).timeout(_timeout);

        if (response.statusCode == 200) {
          return UpdateModel.fromJson(
            jsonDecode(response.body),
          );
        }
      } catch (_) {
        // retry silently
      }
      await Future.delayed(const Duration(seconds: 1));
    }
    return null;
  }
}
