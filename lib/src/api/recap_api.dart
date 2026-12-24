import '../core/http/http_client.dart';
import '../core/http/http_types.dart';
import '../models/models.dart';

final class RecapApi {
  const RecapApi(this._http);
  final AnixartHttpClient _http;

  /// Получить персональные итоги года.
  Future<RecapResponse> view(
    int year,
    String key, {
    RequestOptions options = const RequestOptions(),
  }) async {
    final response = await _http.request<RecapResponse>(
      HttpRequest(
        method: HttpMethod.post,
        path: '/recap/$year/view',
        auth: const AnixartAuth(),
        body: JsonBody({'key': key}),
        options: options,
      ),
      decoder: (value) => RecapResponse.fromJson(value as Map<String, dynamic>),
    );
    return response.data;
  }
}
