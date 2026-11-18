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

http.Response jsonResponse(Object value) =>
    http.Response.bytes(utf8.encode(jsonEncode(value)), 200);

Map<String, Object?> page(List<Object> content) => {
  'code': 0,
  'content': content,
  'total_count': content.length,
  'total_page_count': 1,
  'current_page': 0,
};

void main() {
  final collection = {
    ...modelFixture('Collection'),
    'has_release': true,
    'release_count': 3,
    'watched_count': 1,
    'releases_preview': [
      {'id': 101, 'image': 'preview'},
    ],
  };

  test('Discover.hub: GET, обе страницы и массивы без пагинации', () async {
    var calls = 0;
    final client = mockClient((request) async {
      expect(request.method, 'GET');
      expect(request.url.path, '/discover/hub');
      expect(request.url.queryParameters, {
        'recommendations_previous_page': calls == 0 ? '-1' : '2',
        'collections_previous_page': calls == 0 ? '-1' : '3',
        'token': 'token',
      });
      expect(request.headers['api-version'], 'v2');
      calls++;
      return jsonResponse({
        'code': 0,
        'collections': [collection],
        'collections_page': 4,
        'collections_page_count': 5,
        'comments': [],
        'discussing': [modelFixture('Release')],
        'interesting': [],
        'recommendations': [],
        'recommendations_page': 3,
        'watching': null,
      });
    });
    addTearDown(client.close);
    const options = RequestOptions(apiVersion: 2);
    final first = await client.endpoints.discover.hub(options: options);
    expect(first.collections!.single.releasesPreview!.single.id, 101);
    expect(first.collectionsPageCount, 5);
    expect(first.discussing, hasLength(1));
    expect(first.comments, isEmpty);
    expect(first.watching, isNull);
    await client.endpoints.discover.hub(
      recommendationsPreviousPage: 2,
      collectionsPreviousPage: 3,
      options: options,
    );
    expect(calls, 2);
    final empty = DiscoverHubResponse.fromJson({
      'code': 0,
      'collections_page': 0,
      'collections_page_count': 0,
      'recommendations_page': 0,
    });
    expect(empty.collections, isNull);
    expect(empty.toJson()['comments'], isNull);
  });

  test(
    'коллекции: главная, фильтры и обновлённая коллекция после изменения',
    () async {
      final cases = <(String, Map<String, String>, Map<String, Object?>)>[
        (
          '/collection/hub',
          {},
          {
            'code': 0,
            'my': [collection],
            'my_count': 1,
            'recommended': null,
            'weekly': [],
          },
        ),
        (
          '/collection/all/profile/7/2',
          {'sort': '1', 'release_id': '101'},
          page([collection]),
        ),
        ('/collection/all/profile/7/0', {}, page([])),
        (
          '/collection/all/release/101/0',
          {'sort': '2', 'friends': 'false'},
          page([collection]),
        ),
        ('/collection/all/release/101/0', {'sort': '2'}, page([])),
        ('/collectionMy/all/release/101/2', {}, page([collection])),
        (
          '/collectionMy/release/add/8',
          {'release_id': '101'},
          {'code': 0, 'collection': collection},
        ),
        (
          '/collectionMy/release/remove/8',
          {'release_id': '101'},
          {'code': 0, 'collection': collection},
        ),
      ];
      var calls = 0;
      final client = mockClient((request) async {
        final (path, query, response) = cases[calls++];
        expect(request.method, 'GET');
        expect(request.url.path, path);
        expect(request.url.queryParameters, {...query, 'token': 'token'});
        return jsonResponse(response);
      });
      addTearDown(client.close);
      final endpoints = client.endpoints;
      final hub = await endpoints.collection.hub();
      expect(hub.myCount, 1);
      expect(hub.my!.single.hasRelease, isTrue);
      expect(hub.recommended, isNull);
      expect(hub.weekly, isEmpty);
      await endpoints.collection.profileCollections(
        7,
        page: 2,
        sort: 1,
        releaseId: 101,
      );
      await endpoints.collection.profileCollections(7);
      await endpoints.collection.releaseCollections(101, 2, friends: false);
      await endpoints.collection.releaseCollections(101, 2);
      expect(
        (await endpoints.collectionMy.releaseCollections(101, page: 2)).content,
        hasLength(1),
      );
      expect(
        (await endpoints.collectionMy.releaseAdd(
          8,
          101,
        )).collection!.releaseCount,
        3,
      );
      expect(
        (await endpoints.collectionMy.releaseRemove(
          8,
          101,
        )).collection!.watchedCount,
        1,
      );
      expect(calls, cases.length);
      expect(
        ReleaseAddCollectionResponse.fromJson({'code': 0}).collection,
        isNull,
      );
      expect(
        ReleaseRemoveCollectionResponse.fromJson({
          'code': 0,
          'collection': null,
        }).collection,
        isNull,
      );
    },
  );

  test(
    'эпизоды: режим загрузки, лимит скорости и пакетные отметки просмотра',
    () async {
      var calls = 0;
      final client = mockClient((request) async {
        expect(request.method, 'GET');
        if (calls < 2) {
          expect(request.url.path, '/episode/target/101/2/0');
          expect(request.url.queryParameters, {
            'download': calls == 0 ? 'false' : 'true',
          });
          calls++;
          return jsonResponse({
            'code': 0,
            'episode': modelFixture('Episode'),
            'download_speed_limit': 1024,
          });
        }
        expect(request.url.path, '/episode/watched');
        expect(request.url.queryParameters, {
          'release_ids': '101,202',
          'token': 'token',
        });
        calls++;
        return jsonResponse({
          'code': 0,
          'sources': [
            {
              'release_id': 101,
              'source_id': 2,
              'positions': [0, 1, 3],
            },
            {'release_id': 202, 'source_id': 4, 'positions': []},
          ],
        });
      });
      addTearDown(client.close);
      expect(
        (await client.endpoints.episode.target(101, 2, 0)).downloadSpeedLimit,
        1024,
      );
      await client.endpoints.episode.target(101, 2, 0, download: true);
      final watched = await client.endpoints.episode.watched([101, 202]);
      expect(watched.sources!.first.positions, [0, 1, 3]);
      expect(watched.sources!.last.releaseId, 202);
      expect(watched.sources!.last.positions, isEmpty);
      expect(
        EpisodeWatchedResponse.fromJson({'code': 0, 'sources': null}).sources,
        isNull,
      );
      expect(calls, 3);
    },
  );

  test('новые коды ошибок загрузки и удаления релиза', () async {
    for (final result in ReleaseRemoveCollectionResult.values) {
      final client = mockClient(
        (_) async => jsonResponse({'code': result.value}),
      );
      addTearDown(client.close);
      await expectLater(
        client.endpoints.collectionMy.releaseRemove(8, 101),
        throwsA(
          isA<AnixartError>().having(
            (e) => e.codeName,
            'codeName',
            result.codeName,
          ),
        ),
      );
      final response = await client.endpoints.collectionMy.releaseRemove(
        8,
        101,
        options: const RequestOptions(throwOnAnixartError: false),
      );
      expect(response.code, result.value);
      expect(response.collection, isNull);
    }
    for (final result in EpisodeDownloadTargetResult.values) {
      final client = mockClient(
        (_) async => jsonResponse({'code': result.value}),
      );
      addTearDown(client.close);
      await expectLater(
        client.endpoints.episode.target(101, 2, 0, download: true),
        throwsA(
          isA<AnixartError>().having(
            (e) => e.codeName,
            'codeName',
            result.codeName,
          ),
        ),
      );
    }
    expect(ReleaseRemoveCollectionResult.lastRelease.value, 7);
    expect(EpisodeDownloadTargetResult.downloadSourceRestricted.value, 3);
  });

  test('детализация релиза по умолчанию и явное отключение', () async {
    var calls = 0;
    final client = mockClient((request) async {
      expect(request.url.path, '/release/101');
      expect(request.url.queryParameters, {
        'details': calls == 0 ? 'true' : 'false',
        'extended_mode': calls == 0 ? 'true' : 'false',
      });
      calls++;
      return jsonResponse({
        'code': 0,
        'release': {
          ...modelFixture('Release'),
          'restriction_note': 'Restricted',
        },
      });
    }, token: null);
    addTearDown(client.close);
    expect(
      (await client.endpoints.release.get(101)).release.restrictionNote,
      'Restricted',
    );
    await client.endpoints.release.get(
      101,
      details: false,
      extendedMode: false,
    );
    expect(calls, 2);
  });

  test(
    'лимиты редактора, свойства источника и совместимость прежних моделей',
    () {
      final limits = <String, dynamic>{
        'max_block_count': 20,
        'max_header_text_length': 100,
        'max_list_item_count': 10,
        'max_list_item_text_length': null,
        'max_media_item_count': 5,
        'max_paragraph_text_length': 1000,
        'max_quote_caption_length': null,
        'max_quote_line_break_count': 5,
        'max_quote_serialized_text_length': 500,
        'max_quote_text_length': 300,
        'max_quote_total_href_length': null,
        'max_tag_count': 10,
      };
      final editor = EditorAvailableResponse.fromJson({
        'code': 0,
        'media_upload_token': 'editor-token',
        'limits': limits,
      });
      expect(editor.limits!.maxBlockCount, 20);
      expect(editor.toJson()['limits'], limits);
      expect(EditorAvailableResponse.fromJson({'code': 0}).limits, isNull);
      final sourceJson = <String, dynamic>{
        'episodes_count': 1,
        'id': 2,
        'name': 'source',
        'quality': 1080,
        'type': {
          'id': 3,
          'name': 'dub',
          'icon': '',
          'workers': '',
          'is_sub': false,
          'pinned': false,
          'episodes_count': 1,
          'quality': 1080,
          'view_count': 0,
        },
      };
      final source = Source.fromJson({
        ...sourceJson,
        'download_speed_limit': 0,
        'is_download_disabled': false,
      });
      expect(source.downloadSpeedLimit, 0);
      expect(source.toJson()['is_download_disabled'], isFalse);
      expect(Source.fromJson(sourceJson).downloadSpeedLimit, isNull);
      expect(
        Collection.fromJson(modelFixture('Collection')).releasesPreview,
        isNull,
      );
    },
  );
}
