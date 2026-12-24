import 'dart:convert';

import 'package:anixdart/anixdart.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

import '../support/model_fixtures.dart';

Anixart mockClient(
  Future<http.Response> Function(http.Request) handler, {
  String? token = 'token',
}) =>
    http.runWithClient(() => Anixart(token: token), () => MockClient(handler));

http.Response jsonResponse(Object value, {int status = 200}) =>
    http.Response.bytes(utf8.encode(jsonEncode(value)), status);

Map<String, Object?> page(List<Object> content) => {
  'code': 0,
  'content': content,
  'total_count': content.length,
  'total_page_count': 1,
  'current_page': 0,
};

void main() {
  test(
    'Recap.view: POST, JSON key, опциональный токен и все 19 слайдов',
    () async {
      final recapJson = <String, dynamic>{
        'code': 0,
        'recap': {
          'year': 2026,
          'period_from': '2026-01-01',
          'period_to': '2026-12-31',
          'profile': {'id': 7, 'login': 'user', 'avatar': 'avatar.jpg'},
          'slides': [
            {'type': 'intro'},
            {
              'type': 'episodes',
              'minutes': 1200,
              'active_days': 45,
              'episode_count': 50,
            },
            {
              'type': 'top_releases',
              'releases': [
                {
                  'id': 101,
                  'title_ru': 'Тайтл',
                  'image': 'poster.jpg',
                  'episode_count': 24,
                },
              ],
            },
            {
              'type': 'genres',
              'genres': [
                {'name': 'Комедия', 'share': 0.5},
              ],
            },
            {
              'type': 'dubs',
              'dubs': [
                {
                  'name': 'AniLibria',
                  'share': 1,
                  'episode_count': 12,
                  'icon': 'icon.png',
                },
                {'name': 'Субтитры', 'share': 0.25, 'episode_count': 3},
              ],
            },
            {
              'type': 'months',
              'counts': [1, 2, 3],
            },
            {
              'type': 'calendar',
              'daily_counts': [0, 1, 2],
            },
            {
              'type': 'hours',
              'utc_counts': [0, 4, 2],
            },
            {
              'type': 'records',
              'lists': {
                'dropped': 1,
                'on_hold': 2,
                'planned': 3,
                'completed': 4,
              },
              'best_day': '2026-05-01',
              'best_day_count': 15,
              'streak_from': '2026-05-01',
              'streak_to': '2026-05-10',
              'streak_days': 10,
              'longest_completed': {
                'id': 202,
                'title_ru': 'Длинный',
                'image': 'long.jpg',
                'episodes_total': 100,
              },
            },
            {
              'type': 'critic',
              'votes': [0, 0, 1, 2, 5],
              'best_rated': [
                {'id': 101, 'title_ru': 'Тайтл', 'image': 'poster.jpg'},
              ],
              'vote_count': 8,
              'vote_average': 4.5,
              'favorite_count': 3,
            },
            {
              'type': 'comments',
              'best': {
                'id': 11,
                'kind': 'release',
                'message': 'Отлично',
                'is_spoiler': false,
                'like_count': 42,
                'timestamp': 1766500000,
                'source': {
                  'id': 101,
                  'title': 'Тайтл',
                  'image': 'poster.jpg',
                  'is_blog': false,
                },
              },
              'like_count': 100,
              'reply_count': 12,
              'comment_count': 30,
            },
            {
              'type': 'author',
              'best': {
                'id': 55,
                'text': 'Пост',
                'image': {'url': 'img.jpg', 'width': 800, 'height': 600},
                'like_count': 20,
                'comment_count': 5,
                'repost_count': 2,
                'timestamp': 1766500000,
                'channel': {
                  'id': 9,
                  'title': 'Канал',
                  'avatar': 'ch.jpg',
                  'is_blog': true,
                },
              },
              'like_count': 50,
              'post_count': 4,
              'daily_counts': [1, 0, 3],
              'repost_count': 6,
              'comment_count': 10,
            },
            {
              'type': 'channels',
              'channels': [
                {
                  'id': 9,
                  'title': 'Мой канал',
                  'avatar': 'ch.jpg',
                  'is_new': false,
                  'is_creator': true,
                  'like_count': 50,
                  'post_count': 4,
                  'comment_count': 10,
                  'cover': 'cover.jpg',
                  'subscriber_count': 120,
                  'is_verified': true,
                },
              ],
            },
            {
              'type': 'fans',
              'fans': [
                {'id': 8, 'login': 'fan', 'avatar': 'f.jpg', 'like_count': 14},
              ],
            },
            {
              'type': 'feed',
              'channels': [
                {
                  'id': 12,
                  'title': 'Лента',
                  'avatar': 'fch.jpg',
                  'is_blog': false,
                  'like_count': 7,
                },
              ],
              'liked_count': 33,
              'has_own_channels': true,
            },
            {
              'type': 'badges',
              'total': 5,
              'badges': [
                {'id': 3, 'name': 'Значок', 'image': 'b.png'},
              ],
            },
            {'type': 'percentile', 'percentile': 95.5},
            {'type': 'summary'},
            {
              'type': 'gifts',
              'badges': [
                {'id': 4, 'name': 'Подарок', 'image': 'g.png', 'owned': true},
              ],
            },
          ],
        },
      };

      var calls = 0;
      final client = mockClient((request) async {
        calls++;
        expect(request.method, 'POST');
        expect(request.url.path, '/recap/2026/view');
        expect(
          request.url.queryParameters['token'],
          calls == 1 ? 'token' : isNull,
        );
        expect(jsonDecode(request.body), {'key': 'recap_key'});
        return jsonResponse(recapJson);
      });
      addTearDown(client.close);

      final response = await client.endpoints.recap.view(2026, 'recap_key');
      expect(response.recap.year, 2026);
      expect(response.recap.slides, hasLength(19));

      final slideTypes = <RecapSlideType>[
        for (final slide in response.recap.slides)
          switch (slide) {
            RecapIntroSlide(:final type) => type,
            RecapEpisodesSlide(:final type) => type,
            RecapTopReleasesSlide(:final type) => type,
            RecapGenresSlide(:final type) => type,
            RecapDubsSlide(:final type) => type,
            RecapMonthsSlide(:final type) => type,
            RecapCalendarSlide(:final type) => type,
            RecapHoursSlide(:final type) => type,
            RecapRecordsSlide(:final type) => type,
            RecapCriticSlide(:final type) => type,
            RecapCommentsSlide(:final type) => type,
            RecapAuthorSlide(:final type) => type,
            RecapChannelsSlide(:final type) => type,
            RecapFansSlide(:final type) => type,
            RecapFeedSlide(:final type) => type,
            RecapBadgesSlide(:final type) => type,
            RecapPercentileSlide(:final type) => type,
            RecapSummarySlide(:final type) => type,
            RecapGiftsSlide(:final type) => type,
          },
      ];
      expect(slideTypes, RecapSlideType.values);
      expect(
        response.toJson(),
        RecapResponse.fromJson(response.toJson()).toJson(),
      );

      client.setToken(null);
      await client.endpoints.recap.view(2026, 'recap_key');
      expect(calls, 2);

      expect(
        () => RecapSlide.fromJson({'type': 'unknown'}),
        throwsFormatException,
      );
      expect(const RecapViewRequest(key: 'recap_key').toJson(), {
        'key': 'recap_key',
      });
      expect(
        RecapArticle.fromJson({
          'id': 1,
          'text': 'text',
          'image': null,
          'like_count': 0,
          'comment_count': 0,
          'repost_count': 0,
          'timestamp': 0,
          'channel': {'id': 1, 'title': 't', 'avatar': 'a', 'is_blog': false},
        }).toJson().containsKey('image'),
        isFalse,
      );
    },
  );

  test('Channel: уведомления канала и список отключённых подписок', () async {
    final channelJson = {
      ...modelFixture('Channel'),
      'is_notifications_enabled': false,
    };
    var calls = 0;
    final client = mockClient((request) async {
      calls++;
      expect(request.url.queryParameters['token'], 'token');
      switch ((request.method, request.url.path)) {
        case ('POST', '/channel/notifications/enable/123'):
          return jsonResponse({
            'code': 0,
            'is_article_notifications_enabled': true,
            'is_notifications_enabled': true,
          });
        case ('POST', '/channel/notifications/disable/123'):
          return jsonResponse({
            'code': 0,
            'is_article_notifications_enabled': true,
            'is_notifications_enabled': false,
          });
        case ('GET', '/channel/notifications/disabled'):
          if (calls == 3) {
            expect(request.url.queryParameters, {'token': 'token'});
          } else {
            expect(request.url.queryParameters, {
              'after_title': 'Alpha',
              'after_id': '10',
              'token': 'token',
            });
          }
          return jsonResponse(page([channelJson]));
        default:
          fail('Неожиданный запрос ${request.method} ${request.url.path}');
      }
    });
    addTearDown(client.close);

    final enabled = await client.endpoints.channel.enableNotifications(123);
    expect(enabled.isArticleNotificationsEnabled, isTrue);
    expect(enabled.isNotificationsEnabled, isTrue);

    final disabled = await client.endpoints.channel.disableNotifications(123);
    expect(disabled.isNotificationsEnabled, isFalse);

    final first = await client.endpoints.channel.notificationsDisabled();
    expect(first.content.single.isNotificationsEnabled, isFalse);
    final next = await client.endpoints.channel.notificationsDisabled(
      afterTitle: 'Alpha',
      afterId: 10,
    );
    expect(next.content, hasLength(1));
    expect(calls, 4);

    for (final result in [
      ChannelNotificationsResult.channelNotFound,
      ChannelNotificationsResult.subscriptionNotExists,
    ]) {
      final errClient = mockClient(
        (_) async => jsonResponse({'code': result.value}),
      );
      addTearDown(errClient.close);
      await expectLater(
        errClient.endpoints.channel.enableNotifications(123),
        throwsA(
          isA<AnixartError>()
              .having((e) => e.code, 'code', result.value)
              .having((e) => e.codeName, 'codeName', result.codeName),
        ),
      );
    }
    expect(ChannelNotificationsResult.success.value, 0);
  });

  test('Config: bulletins, ToggleResponse и wire-формат snake_case', () async {
    final bulletinJson = <String, dynamic>{
      'id': 42,
      'title': 'Важно',
      'text': 'Текст',
      'icon': {
        'url': 'https://example.test/icon.png',
        'tint': false,
        'badge': true,
      },
      'accent_light': '#111111',
      'accent_dark': '#222222',
      'title_color_light': '#333333',
      'title_color_dark': '#444444',
      'text_color_light': '#555555',
      'text_color_dark': '#666666',
      'surface': 'solid',
      'surface_dark': 'outline',
      'theme': {
        'theme_enabled': true,
        'theme_gradient_start_color': '#000000',
        'theme_gradient_end_color': null,
        'theme_gradient_angle': null,
        'theme_icon_res_name': null,
        'theme_icon_url': null,
        'theme_icon_color': null,
        'theme_icon_alpha': 0.5,
        'theme_icon_density': null,
        'theme_icon_size': null,
        'theme_animation_enabled': false,
        'theme_animation_speed': null,
        'theme_background_url': null,
        'theme_background_mode': null,
        'theme_background_alpha': null,
      },
      'theme_dark': null,
      'stroke': {
        'width': 2.0,
        'color': '#ffffff',
        'color_end': '#000000',
        'angle': 'left_to_right',
        'style': 'dashed',
        'dash': 10.0,
        'gap': 5.0,
      },
      'stroke_dark': null,
      'action': {'type': 3, 'value': '101'},
      'buttons': [
        {
          'text': 'Открыть',
          'style': 'tonal',
          'action': {'type': 5, 'value': 'https://example.test'},
          'color_light': '#aaaaaa',
          'color_dark': '#bbbbbb',
          'text_color_light': '#cccccc',
          'text_color_dark': '#dddddd',
        },
      ],
      'dismissible': false,
      'dismiss_hours': 24,
      'ends_at': 1800000000,
    };

    var calls = 0;
    final client = mockClient((request) async {
      calls++;
      if (request.url.path == '/config/bulletins') {
        expect(request.method, 'GET');
        expect(request.url.queryParameters, {
          'version_code': '26122006',
          'is_beta': calls == 1 ? 'false' : 'true',
          'token': 'token',
        });
        return jsonResponse({
          'code': 0,
          'bulletins': [bulletinJson],
          'refresh_seconds': 3600,
        });
      }
      expect(request.url.path, '/config/toggles');
      return jsonResponse({
        'adBannerDelay': 1,
        'adBannerSizeType': 2,
        'adInterstitialDelay': 3,
        'codecProfile': 'main',
        'inAppUpdates': true,
        'inAppUpdatesFlexibleDelay': 1,
        'inAppUpdatesImmediate': false,
        'kodikIframeAd': false,
        'lastGPVersionCode': 1,
        'lastVersionCode': 2,
        'minBlogCreateRatingScore': 0,
        'minGPVersionCode': 1,
        'minVersionCode': 1,
        'overrideGPVersion': false,
        'sibnetRandUserAgent': false,
        'snowfall': true,
        'sponsorshipAvailable': true,
        'sponsorshipPromotion': false,
        'whatsNew': 'new',
        'downloadLink': 'dl',
        'gpWhatsNew': 'gp',
        'gpDownloadLink': 'gpdl',
        'adBannerBlockId': 'b',
        'adInterstitialBlockId': 'i',
        'kodikVideoLinksUrl': 'k',
        'sibnetUserAgent': 'ua',
        'torlookUrl': 't',
        'baseUrl': 'base',
        'iframeEmbedUrl': 'iframe',
        'kodikAdIframeUrl': 'kad',
        'editorUrl': 'ed',
        'staticDomain': 'st',
        'sponsorshipText': 'sp',
        'pageNoConnectionUrl': 'nc',
        'searchBarIconUrl': 'icon',
        'searchBarIconTint': true,
        'searchBarIconAction': 'act',
        'searchBarIconValue': 'val',
        'googleAuthAvailable': true,
        'telegramAuthAvailable': true,
        'vkAuthAvailable': true,
        'consentRequired': false,
        'yandexAuthAvailable': true,
        'bulletins': [bulletinJson],
      });
    });
    addTearDown(client.close);

    final bulletinsResp = await client.endpoints.config.bulletins(26122006);
    expect(bulletinsResp.refreshSeconds, 3600);
    final b = bulletinsResp.bulletins!.single;
    expect(b.dismissible, isFalse);
    expect(b.isDismissible, isFalse);
    expect(b.accentLight, '#111111');
    expect(b.theme!.themeEnabled, isTrue);
    expect(b.stroke!.style, 'dashed');
    expect(b.action!.type, BulletinActions.actionRelease.value);
    expect(b.buttons.single.colorLight, '#aaaaaa');
    expect(b.toJson(), bulletinJson);

    await client.endpoints.config.bulletins(26122006, beta: true);

    final minimal = Bulletin.fromJson({'id': 1});
    expect(minimal.surface, 'tonal');
    expect(minimal.dismissible, isTrue);
    expect(minimal.buttons, isEmpty);

    expect(
      BulletinsResponse.fromJson({'code': 0, 'bulletins': null}).bulletins,
      isNull,
    );

    final toggles = await client.endpoints.config.toggles(26122006);
    expect(toggles.searchBarIconTint, isTrue);
    expect(toggles.yandexAuthAvailable, isTrue);
    expect(toggles.impMessageEnabled, isNull);
    expect(toggles.bulletins!.single.id, 42);
    expect(toggles.toJson().containsKey('impMessageEnabled'), isFalse);

    for (final (expected, wire) in [
      (BulletinActions.actionDialog, 1),
      (BulletinActions.actionToast, 2),
      (BulletinActions.actionRelease, 3),
      (BulletinActions.actionCollection, 4),
      (BulletinActions.actionLink, 5),
      (BulletinActions.actionDismiss, 6),
      (BulletinActions.actionAppIcon, 7),
    ]) {
      expect(expected.value, wire);
    }
  });

  test('Telemetry и ReleaseVideoAppeal.last', () async {
    final videoJson = {
      'id': 1,
      'release': 101,
      'profile': modelFixture('Profile'),
      'category': {'id': 1, 'name': 'Трейлер'},
      'hosting': {'id': 1, 'name': 'YouTube', 'icon': 'yt.png'},
      'title': 'Видео',
      'image': 'img.jpg',
      'url': 'https://example.test/v',
      'timestamp': 1766500000,
      'player_url': 'https://example.test/p',
      'is_favorite': false,
      'favorites_count': 0,
    };

    var calls = 0;
    final client = mockClient((request) async {
      calls++;
      expect(request.url.queryParameters['token'], 'token');
      if (request.url.path == '/episode/telemetry') {
        expect(request.method, 'POST');
        final decoded = jsonDecode(request.body) as Map<String, dynamic>;
        final events = decoded['events'] as List<dynamic>;
        expect(events, hasLength(1));
        expect(
          (events.single as Map<String, dynamic>)['after_refresh'],
          isFalse,
        );
        return jsonResponse({'code': 0});
      }
      expect(request.method, 'GET');
      expect(request.url.path, '/video/appeal/profile/last');
      return jsonResponse(page([videoJson]));
    });
    addTearDown(client.close);

    const batch = EpisodeTelemetryBatchRequest(
      events: [
        EpisodeTelemetryEventRequest(
          releaseId: 101,
          sourceId: 2,
          position: 1,
          stage: 'player',
          outcome: 'ok',
          host: 'example.com',
          streamHost: null,
          httpStatus: 200,
          errorClass: 'ok',
          clientTs: 1766500000,
        ),
      ],
    );

    expect((await client.endpoints.release.telemetry(batch)).code, 0);
    expect((await client.endpoints.episode.telemetry(batch)).code, 0);
    final last = await client.endpoints.releaseVideoAppeal.last();
    expect(last.content.single.id, 1);
    expect(calls, 3);
  });

  test(
    'Новые поля моделей, DeleteNotificationType.article, 402 Banned, apiVersion и пустой ответ',
    () async {
      final profile = Profile.fromJson({
        ...modelFixture('Profile'),
        'badge_id': 5,
        'badge_name': 'Значок',
        'badge_type': 1,
        'badge_url': 'https://example.test/b',
        'added_date': 1700000000,
        'is_social': true,
      });
      expect(profile.badgeId, 5);
      expect(profile.addedDate, 1700000000);
      expect(profile.isSocial, isTrue);
      expect(profile.toJson()['badge_name'], 'Значок');

      final prefJson = Map<String, dynamic>.of(
        modelFixture('ProfilePreferenceResponse'),
      )..remove('is_login_changed');
      expect(
        ProfilePreferenceResponse.fromJson(prefJson).isLoginChanged,
        isNull,
      );

      final release = Release.fromJson({
        ...modelFixture('Release'),
        'last_view_episode_name': 'Серия 1',
        'last_view_episode_type_name': 'Субтитры',
      });
      expect(release.lastViewEpisodeName, 'Серия 1');
      expect(release.lastViewEpisodeTypeName, 'Субтитры');

      final videoResp = ReleaseVideoResponse.fromJson({
        'code': 0,
        'blocks': [],
        'can_appeal': true,
        'last_videos': [],
        'release': modelFixture('Release'),
        'streaming_platforms': [
          {
            'id': 1,
            'release': modelFixture('Release'),
            'name': 'Wakanim',
            'icon': 'icon.png',
            'url': 'https://example.test',
          },
        ],
      });
      expect(videoResp.streamingPlatforms.single.name, 'Wakanim');

      final oauth = OAuthSignInResponse.fromJson({
        'code': 0,
        'profile': modelFixture('Profile'),
        'profileToken': {'id': 1, 'token': 't'},
        'codeTimestampExpires': 100,
        'suggested_logins': ['u1'],
        'hash': 'h',
        'code_length': 5,
        'code_time_left': 60,
      });
      expect(oauth.codeLength, 5);
      expect(oauth.codeTimeLeft, 60);

      final client = mockClient((request) async {
        switch (request.url.path) {
          case '/notification/article/delete/9':
            return jsonResponse({'code': 0});
          case '/related/10/0':
            expect(request.headers['api-version'], 'v2');
            return jsonResponse(page([]));
          case '/profile/preference/email/change':
            expect(request.headers['api-version'], 'v2');
            return jsonResponse(modelFixture('ChangeEmailResponse'));
          case '/banned':
            return jsonResponse({'code': 402});
          case '/empty':
            return http.Response('', 200);
          default:
            fail('Неожиданный путь ${request.url.path}');
        }
      });
      addTearDown(client.close);

      await client.endpoints.notification.delete(
        9,
        DeleteNotificationType.article,
      );
      expect(DeleteNotificationType.article.value, 'article');

      await client.endpoints.related.get(
        10,
        options: const RequestOptions(timeout: Duration(seconds: 5)),
      );
      await client.endpoints.profilePreference.changeEmail(
        const ChangeEmailRequest(
          newEmail: 'new@example.test',
          currentEmail: 'old@example.test',
          currentPassword: 'secret',
        ),
        options: const RequestOptions(timeout: Duration(seconds: 5)),
      );

      await expectLater(
        client.http.request<Object?>(
          const HttpRequest(method: HttpMethod.get, path: '/banned'),
        ),
        throwsA(
          isA<AnixartError>()
              .having((e) => e.code, 'code', 402)
              .having((e) => e.codeName, 'codeName', 'Banned'),
        ),
      );
      expect(CommonResult.banned.value, 402);

      await expectLater(
        client.http.request<Object?>(
          const HttpRequest(method: HttpMethod.get, path: '/empty'),
        ),
        throwsA(
          isA<HttpError>().having(
            (e) => e.message,
            'message',
            'Endpoint not found or returned an empty response',
          ),
        ),
      );
    },
  );
}
