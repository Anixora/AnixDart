import 'dart:convert';
import 'dart:io';

import 'package:anixdart/anixdart.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

import '../support/model_fixtures.dart';

Anixart clientWith(http.Client transport, {String? token = 'token'}) =>
    http.runWithClient(() => Anixart(token: token), () => transport);

http.Response jsonResponse(Object value) =>
    http.Response.bytes(utf8.encode(jsonEncode(value)), 200);

void main() {
  test('QR: формы, токен, PIN и сессия после подтверждения', () async {
    final steps = <(String, Map<String, String>, Map<String, Object?>)>[
      (
        'create',
        {'device': 'Dart desktop'},
        {
          'key': 'key',
          'secret': 'secret',
          'pin': '00123',
          'expires_in': 60,
          'poll_interval': 2,
        },
      ),
      (
        'open',
        {'key': 'key'},
        {
          'device': 'Dart desktop',
          'country_code': 'RU',
          'attempts_left': 3,
          'expires_in': 60,
        },
      ),
      ('confirm', {'key': 'key', 'pin': '00123'}, {}),
      (
        'status',
        {'key': 'key', 'secret': 'secret'},
        {
          'status': 2,
          'profile': modelFixture('Profile'),
          'profileToken': {'id': 1, 'token': 'new-session'},
        },
      ),
      ('decline', {'key': 'key'}, {}),
    ];
    var calls = 0;
    final client = clientWith(
      MockClient((request) async {
        final (step, form, response) = steps[calls++];
        expect(request.method, 'POST');
        expect(request.url.path, '/auth/qr/$step');
        expect(Uri.splitQueryString(request.body), form);
        expect(
          request.headers['content-type'],
          contains('application/x-www-form-urlencoded'),
        );
        expect(request.headers['api-version'], 'v2');
        expect(
          request.url.queryParameters['token'],
          ['create', 'status'].contains(step) ? isNull : 'token',
        );
        return jsonResponse({'code': 0, ...response});
      }),
    );
    addTearDown(client.close);
    const options = RequestOptions(apiVersion: 2);
    final auth = client.endpoints.auth;
    expect(
      (await auth.createQrAuth('Dart desktop', options: options)).pin,
      '00123',
    );
    expect((await auth.openQrAuth('key', options: options)).attemptsLeft, 3);
    await auth.confirmQrAuth('key', '00123', options: options);
    final session = await auth.statusQrAuth('key', 'secret', options: options);
    expect(session.status, QrAuthStatus.confirmed);
    expect(session.profileToken!.token, 'new-session');
    expect(session.toJson()['profileToken'], {'id': 1, 'token': 'new-session'});
    await auth.declineQrAuth('key', options: options);
    expect(calls, steps.length);
  });

  test('QR: ожидание и сканирование допускают null профиля и сессии', () {
    for (final status in [0, 1]) {
      final response = QrAuthStatusResponse.fromJson({
        'code': 0,
        'status': status,
        'profile': null,
        'profileToken': null,
      });
      expect(response.status!.value, status);
      expect(response.profileToken, isNull);
    }
    expect(QrAuthResponse.fromJson({'code': 0}).status, isNull);
  });

  test('QR: коды ошибок и обязательная авторизация', () async {
    for (final result in QrAuthResult.values) {
      final client = clientWith(
        MockClient((_) async => jsonResponse({'code': result.value})),
      );
      addTearDown(client.close);
      await expectLater(
        client.endpoints.auth.createQrAuth('Dart'),
        throwsA(
          isA<AnixartError>().having(
            (e) => e.codeName,
            'codeName',
            result.codeName,
          ),
        ),
      );
      final response = await client.endpoints.auth.createQrAuth(
        'Dart',
        options: const RequestOptions(throwOnAnixartError: false),
      );
      expect(response.code, result.value);
      expect(response.key, isNull);
    }
    final anonymous = clientWith(
      MockClient((_) async {
        fail('Запрос без обязательного токена не должен отправляться');
      }),
      token: null,
    );
    addTearDown(anonymous.close);
    for (final call in <Future<Object> Function()>[
      () => anonymous.endpoints.auth.openQrAuth('key'),
      () => anonymous.endpoints.auth.confirmQrAuth('key', '00123'),
      () => anonymous.endpoints.auth.declineQrAuth('key'),
    ]) {
      await expectLater(
        call(),
        throwsA(isA<AnixartError>().having((e) => e.code, 'code', 401)),
      );
    }
  });

  test(
    'X-Long-Code: регистрация, повторная отправка и восстановление',
    () async {
      final fixtures =
          jsonDecode(
                File('test/fixtures/contracts/auth.json').readAsStringSync(),
              )
              as Map;
      const signup = SignUpRequest(
        login: 'login',
        email: 'mail',
        password: 'password',
      );
      const oauth = OAuthSignUpRequest(login: 'login', email: 'mail');
      const resend = ResendRequest(
        login: 'login',
        email: 'mail',
        password: 'password',
        vkAccessToken: '',
        googleIdToken: '',
        telegramIdToken: '',
        yandexAccessToken: '',
        hash: 'hash',
      );
      const restore = RestoreResendRequest(
        data: 'mail',
        password: 'password',
        hash: 'hash',
      );
      final calls = <String, Future<Object> Function(AuthApi, bool)>{
        'resend': (a, long) => a.resend(resend, isLongCode: long),
        'restore': (a, long) => a.restore('mail', isLongCode: long),
        'restoreResend': (a, long) =>
            a.restoreResend(restore, isLongCode: long),
        'signUp': (a, long) => a.signUp(signup, isLongCode: long),
        'signUpWithGoogle': (a, long) =>
            a.signUpWithGoogle(oauth, 'oauth', isLongCode: long),
        'signUpWithTelegram': (a, long) =>
            a.signUpWithTelegram(oauth, 'oauth', isLongCode: long),
        'signUpWithVk': (a, long) =>
            a.signUpWithVk(oauth, 'oauth', isLongCode: long),
        'signUpWithYandex': (a, long) =>
            a.signUpWithYandex(oauth, 'oauth', isLongCode: long),
      };
      for (final entry in calls.entries) {
        for (final long in [true, false]) {
          final fixture = fixtures['Auth.${entry.key}.defaults'] as Map;
          final client = clientWith(
            MockClient((request) async {
              expect(request.headers['x-long-code'], long ? '1' : '0');
              expect(request.url.path, fixture['expected']['path']);
              return jsonResponse({
                ...fixture['response'] as Map,
                'code_length': long ? 5 : 4,
                'code_time_left': 60,
              });
            }),
          );
          addTearDown(client.close);
          await entry.value(client.endpoints.auth, long);
        }
      }
      final client = clientWith(
        MockClient((request) async {
          expect(request.headers['x-long-code'], '1');
          return jsonResponse(fixtures['Auth.restore.defaults']['response']);
        }),
      );
      addTearDown(client.close);
      await client.endpoints.auth.restore('mail');
    },
  );

  test('продолжение просмотра, поиск друзей и удаление уведомления', () async {
    final client = clientWith(
      MockClient((request) async {
        expect(request.url.queryParameters['token'], 'token');
        switch (request.url.path) {
          case '/release/101/continue':
            expect(request.method, 'GET');
            return jsonResponse({
              'code': 0,
              'release': modelFixture('Release'),
            });
          case '/search/profile/friends/7/2':
            expect(request.method, 'POST');
            expect(jsonDecode(request.body)['query'], 'login');
            return jsonResponse({
              'code': 0,
              'content': [modelFixture('Profile')],
              'total_count': 1,
              'total_page_count': 1,
              'current_page': 2,
            });
          case '/notification/articleComment/delete/9':
            expect(request.method, 'GET');
            return jsonResponse({'code': 0});
          default:
            fail('Неожиданный путь ${request.url.path}');
        }
      }),
    );
    addTearDown(client.close);
    expect(
      (await client.endpoints.release.continueWatching(101)).release.id,
      isA<int>(),
    );
    expect(
      (await client.endpoints.search.profileFriends(
        7,
        const SearchRequest(query: 'login'),
        page: 2,
      )).content,
      hasLength(1),
    );
    await client.endpoints.notification.delete(
      9,
      DeleteNotificationType.articleComment,
    );
  });

  test('числовые и логические заголовки преобразуются в строки', () async {
    final client = clientWith(
      MockClient((request) async {
        expect(request.headers['x-number'], '1');
        expect(request.headers['x-flag'], 'true');
        expect(request.headers['user-agent'], 'custom');
        return jsonResponse({'code': 0});
      }),
    );
    addTearDown(client.close);
    await client.http.request(
      const HttpRequest(
        method: HttpMethod.get,
        path: '/test',
        headers: {'X-Number': 1, 'X-Flag': true, 'user-agent': 'custom'},
      ),
      decoder: (value) => ApiResponse.fromJson(value as Map<String, dynamic>),
    );
  });

  test('новые поля моделей и метаданные ввода кода', () {
    final release = Release.fromJson({
      ...modelFixture('Release'),
      'poster_animation': 'poster',
      'screenshot_animations': ['screen'],
    });
    expect(release.toJson()['poster_animation'], 'poster');
    expect(release.screenshotAnimations, ['screen']);
    final channel = Channel.fromJson({
      ...modelFixture('Channel'),
      'channel_badge_id': 12,
      'channel_badge_name': 'badge',
      'channel_badge_type': 1,
      'channel_badge_url': 'url',
      'cover_animation': 'cover',
      'avatar_animation': 'avatar',
    });
    expect(channel.channelBadgeId, 12);
    expect(channel.toJson()['channel_badge_url'], 'url');
    expect(channel.toJson().containsKey('badge_id'), isFalse);
    expect(channel.avatarAnimation, 'avatar');
    expect(
      Profile.fromJson({
        ...modelFixture('Profile'),
        'avatar_animation': 'avatar',
      }).avatarAnimation,
      'avatar',
    );
    expect(
      Collection.fromJson({
        ...modelFixture('Collection'),
        'cover_animation': 'cover',
      }).coverAnimation,
      'cover',
    );
    expect(
      Related.fromJson({
        ...modelFixture('Related'),
        'cover_animation': 'cover',
      }).coverAnimation,
      'cover',
    );
    expect(
      TypeResponse.fromJson({
        'code': 0,
        'types': [],
        'popular_type_ids': [1, 2],
      }).popularTypeIds,
      [1, 2],
    );
    final input = ResendResponse.fromJson({
      'code': 0,
      'timestampExpires': 60,
      'code_length': 5,
      'code_time_left': 30,
    });
    expect(input.codeLength, 5);
    expect(input.toJson()['code_time_left'], 30);
    expect(
      ResendResponse.fromJson({'code': 0, 'timestampExpires': 60}).codeLength,
      isNull,
    );
  });
}
