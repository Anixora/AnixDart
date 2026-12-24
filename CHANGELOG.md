# История изменений

## 1.5.0

- Перенесены изменения AnixartJS 1.4.0–1.4.1 для API Anixart 11.1, сверенные
  с OpenAPI-спецификацией AnixartApiDocs.
- Добавлены `recap.view()` и модели итогов года (`RecapResponse`, `Recap`,
  `RecapSlideType`, запечатанная иерархия `RecapSlide` с 19 типами слайдов
  и `RecapViewRequest`).
- Добавлены методы уведомлений каналов: `channel.enableNotifications()`,
  `disableNotifications()` и `notificationsDisabled()`, перечисление
  `ChannelNotificationsResult`, ответ `ChannelNotificationsResponse` и поле
  `Channel.isNotificationsEnabled`.
- Добавлен `config.bulletins()`, перечисление `BulletinActions` и модели
  объявлений (`BulletinsResponse`, `Bulletin`, `BulletinTheme`, `BulletinIcon`,
  `BulletinAction`, `BulletinButton`, `BulletinStroke`) с корректными
  `snake_case` JSON-ключами. В `ToggleResponse` добавлены `bulletins`
  и `yandexAuthAvailable`, `searchBarIconTint` изменён на `bool`, а поля
  `impMessage*` сделаны необязательными.
- Добавлены `release.telemetry()`, `episode.telemetry()` и модели телеметрии
  `EpisodeTelemetryBatchRequest` и `EpisodeTelemetryEventRequest`, а также
  `releaseVideoAppeal.last()`.
- `ReleaseVideoResponse.streamingPlatforms` изменён на
  `List<ReleaseStreamingPlatform>`.
- В `Profile`, `Release` и `OAuthSignInResponse` добавлены необязательные поля
  (`badgeId`, `badgeName`, `badgeType`, `badgeUrl`, `addedDate`, `isSocial`,
  `lastViewEpisodeName`, `lastViewEpisodeTypeName`, `codeLength`, `codeTimeLeft`),
  а `ProfilePreferenceResponse.isLoginChanged` стал необязательным.
- Исправлен путь `DeleteNotificationType.article` (`article` вместо
  `article/delete`), обновлено сообщение о пустом ответе в HTTP-клиенте,
  `CommonResult.banned` (`402`) заменил `invalidUserAgent` (сохранён
  устаревший алиас), а `related.get()`, `profilePreference.changeEmail()`
  и `changeEmailResend()` сохраняют `API-Version: v2` по умолчанию при передаче
  других параметров `RequestOptions`.

## 1.4.0

- Добавлены `discover.hub()` с независимыми страницами рекомендаций
  и коллекций, а также `collection.hub()` со своими коллекциями,
  рекомендациями и подборкой недели. Подборки в ответах — nullable-массивы.
- Добавлены `collectionMy.releaseRemove()` и `releaseCollections()`.
  `collectionMy.releaseAdd()` теперь возвращает `ReleaseAddCollectionResponse`
  с обновлённой коллекцией. Коллекции содержат `hasRelease`, `releaseCount`,
  `releasesPreview` и `watchedCount`.
- В `collection.profileCollections()` добавлены необязательные `sort`
  и `releaseId`, в `collection.releaseCollections()` — `friends`.
- Добавлен `episode.watched()` для получения отметок просмотра нескольких
  релизов. В `episode.target()` добавлен `download` (по умолчанию `false`)
  и обработка кодов `EpisodeDownloadTargetResult`. Источники и ответ эпизода
  содержат данные об ограничениях загрузки.
- `release.get()` отправляет `details: true` по умолчанию; детализацию
  можно отключить через `details: false`. Добавлен `Release.restrictionNote`.
- Добавлены ограничения редактора `ArticleLimits` в `EditorAvailableResponse.limits`.
  Новые поля существующих моделей необязательны для совместимости со старыми ответами.
- `discover.commentsWeek()`, `discussing()`, `interesting()` и
  `release.continueWatching()` помечены устаревшими. Для подборок используйте
  `discover.hub()`; прежние методы сохранены.
- Ограничена версия зависимости генератора `source_helper` для совместимости
  `json_serializable` с Dart 3.11.

## 1.3.0

- Перенесены изменения AnixartJS 1.2.2 для Anixart 11 BETA (26102910),
  сверенные с исходниками документации AnixartApiDocs.
- Добавлены пять методов QR-авторизации: `auth.createQrAuth`, `openQrAuth`,
  `confirmQrAuth`, `declineQrAuth` и `statusQrAuth`, перечисления `QrAuthResult`
  и `QrAuthStatus`. Общая модель `QrAuthResponse` допускает незаполненные поля
  на разных этапах входа и содержит `profile` и `profileToken` после подтверждения.
  PIN передаётся строкой, сохраняя ведущие нули.
- Регистрация, повторная отправка кода и восстановление поддерживают параметр
  `isLongCode` (по умолчанию `true`) и заголовок `X-Long-Code`. Это касается
  также регистрации через Google, Telegram, VK и Яндекс; OAuth-вход не изменён.
  Добавлены nullable-поля `codeLength`, `codeTimeLeft` и `attemptsLeft`
  в соответствующих ответах авторизации.
- Добавлены `release.continueWatching()` и `search.profileFriends()`.
- Добавлены поля анимаций профиля, канала, коллекции, релиза, группы связанных
  релизов и блока рекомендаций, `TypeResponse.popularTypeIds`, а также
  `ProfileInfoResponse.banExpires` и `isBanned`. Новые поля необязательны
  для совместимости с прежними ответами.
- Исправлены поля значка канала: используйте `channelBadgeId`, `channelBadgeName`,
  `channelBadgeType` и `channelBadgeUrl` вместо `badgeId`, `badgeName`, `badgeType`
  и `badgeUrl`. JSON-ключи теперь соответствуют API: `channel_badge_*`.
- Исправлен путь `DeleteNotificationType.articleComment`: `articleComment`
  вместо `article/comment`.
- `HttpRequest.headers` принимает строковые, числовые и логические значения;
  транспорт преобразует значения в строки и сохраняет замену заголовков
  без учёта регистра.

## 1.2.0

- Перенесены изменения AnixartJS 1.1.0 для API Anixart 10.5: достижения
  (`achievement.get`, `achievement.preview`), разделы значков профиля,
  витрина и изменение порядка значков, значки релиза, удаление канала
  и истории логинов.
- Добавлены модели категорий, условий получения и разделов значков,
  новые коды результата и метаданные значков профиля, релиза и канала.
  Неизвестные триггеры получения сохраняются как строки.
- `profileBadge.edit()` теперь возвращает `ProfileBadgeResponse` со значком.
  `profileBadge.all()` помечен устаревшим: используйте `list()` и `section()`.
- `Badge.imageUrl` стал необязательным: новые ответы используют `badgeUrl`,
  `imageSmallUrl` и `imageMediumUrl`. `ProfileArticleNotification.article`
  теперь имеет тип `ArticleCompact`. Добавлен `DeleteNotificationType.article`.
- Новые поля канала необязательны для совместимости со старыми ответами.
  Исправления nullable-полей `Release.year` и `Release.genres` сохранены.

## 1.0.3

- Исправлена ошибка `Null is not a subtype of String` на следующих страницах
  фильтра, где `genres` может быть `null`: `Release.genres` теперь имеет тип
  `String?` и допускает отсутствие поля в JSON. Параметр конструктора стал
  необязательным, JSON-сериализатор обновлён.
- Добавлены проверки неизвестных жанров и реального ответа API.

## 1.0.2

- Исправлена ошибка `Null is not a subtype of String` при разборе ответа
  фильтра: `Release.year` теперь имеет тип `String?` и допускает неизвестный
  год (`null` или отсутствие поля в JSON). Параметр `year` в конструкторе
  стал необязательным, JSON-сериализатор обновлён.
- Добавлен тест ответа фильтра с `null` и отсутствующим полем `year`.

## 1.0.1

- Исправлены типы моделей по AnixartJS и документации API: обязательные поля
  больше не nullable и требуют значения в конструкторе. `null` оставлен там,
  где он предусмотрен API или встречается в реальных ответах.
- Обновлены JSON-сериализаторы. Отсутствие обязательного поля или `null`
  вместо значения теперь приводит к ошибке декодирования.
- Сокращены повторяющиеся тесты, добавлены проверки обязательных полей.
  Проверки значений enum сохранены.
- Обновлены README и примеры, комментарии переведены на русский.

При обновлении проверьте ручное создание моделей: часть именованных
параметров конструктора теперь обязательна.

## 1.0.0

Первый публичный релиз.

- Перенесены 41 класс и 252 HTTP-метода AnixartJS: релизы, профили,
  авторизация, поиск, коллекции, статьи, уведомления, каналы, лента и остальные
  группы `src/api`.
- Добавлены модели запросов и ответов с `json_serializable`. Значения enum
  соответствуют API, поиск релизов поддерживает текущий и старый форматы ответа.
- Клиент работает на `package:http`, без зависимости от Flutter.
  Поддерживает JSON, формы, multipart, токен Anixart и Bearer-авторизацию.
- Через `RequestOptions` можно задать таймаут, отмену, версию API и обработку
  ошибок. Можно менять адрес сервера и передавать свои заголовки.
- Ошибки API доступны как `AnixartError`, ошибки HTTP и сети — как `HttpError`.
  Выбрасывание `AnixartError` можно отключить для отдельного запроса.
- Публичный импорт: `package:anixdart/anixdart.dart`.

Реализация сверена с AnixartJS и документацией API. Утилиты за пределами
`src/api`, в том числе парсеры видео/HLS, пока не перенесены. Неофициальный
API Anixart может измениться без предупреждения.
