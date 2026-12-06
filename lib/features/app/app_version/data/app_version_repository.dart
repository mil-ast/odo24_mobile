import 'package:http/http.dart';
import 'package:odo24_mobile/core/http/response_handler.dart';
import 'package:odo24_mobile/features/app/app_version/data/models/app_new_version_model.dart';

class AppVersionRepository({required final Client _httpClient}) {
  Future<AppNewVersionModel?> checkNewVersion() async {
    final api = _httpClient.get(Uri(path: '/api/app_version'));

    final json = await ResponseHandler.parseJSON(api);
    if (json == null) {
      return null;
    }
    return AppNewVersionModel.fromJson(json);
  }
}
