// СГЕНЕРИРОВАННЫЙ КОД — НЕ РЕДАКТИРОВАТЬ ВРУЧНУЮ

part of 'types.dart';

// **************************************************************************
// Генератор: JsonSerializableGenerator
// **************************************************************************

AnixPlayerConfigResponse _$AnixPlayerConfigResponseFromJson(
  Map<String, dynamic> json,
) => AnixPlayerConfigResponse(
  downloadLinks: Map<String, String>.from(json['download_links'] as Map),
  lastVersionCode: (json['last_version_code'] as num).toInt(),
  whatsNew: json['whats_new'] as String,
);

Map<String, dynamic> _$AnixPlayerConfigResponseToJson(
  AnixPlayerConfigResponse instance,
) => <String, dynamic>{
  'download_links': instance.downloadLinks,
  'last_version_code': instance.lastVersionCode,
  'whats_new': instance.whatsNew,
};

ToggleResponse _$ToggleResponseFromJson(
  Map<String, dynamic> json,
) => ToggleResponse(
  adBannerDelay: (json['adBannerDelay'] as num).toInt(),
  adBannerSizeType: (json['adBannerSizeType'] as num).toInt(),
  adInterstitialDelay: (json['adInterstitialDelay'] as num).toInt(),
  codecProfile: json['codecProfile'] as String,
  impMessageEnabled: json['impMessageEnabled'] as bool?,
  inAppUpdates: json['inAppUpdates'] as bool,
  inAppUpdatesFlexibleDelay: (json['inAppUpdatesFlexibleDelay'] as num).toInt(),
  inAppUpdatesImmediate: json['inAppUpdatesImmediate'] as bool,
  kodikIframeAd: json['kodikIframeAd'] as bool,
  lastGPVersionCode: (json['lastGPVersionCode'] as num).toInt(),
  lastVersionCode: (json['lastVersionCode'] as num).toInt(),
  minBlogCreateRatingScore: (json['minBlogCreateRatingScore'] as num).toInt(),
  minGPVersionCode: (json['minGPVersionCode'] as num).toInt(),
  minVersionCode: (json['minVersionCode'] as num).toInt(),
  overrideGPVersion: json['overrideGPVersion'] as bool,
  sibnetRandUserAgent: json['sibnetRandUserAgent'] as bool,
  snowfall: json['snowfall'] as bool,
  sponsorshipAvailable: json['sponsorshipAvailable'] as bool,
  sponsorshipPromotion: json['sponsorshipPromotion'] as bool,
  whatsNew: json['whatsNew'] as String,
  downloadLink: json['downloadLink'] as String,
  gpWhatsNew: json['gpWhatsNew'] as String,
  gpDownloadLink: json['gpDownloadLink'] as String,
  impMessageText: json['impMessageText'] as String?,
  impMessageBackgroundColor: json['impMessageBackgroundColor'] as String?,
  impMessageTextColor: json['impMessageTextColor'] as String?,
  impMessageLink: json['impMessageLink'] as String?,
  adBannerBlockId: json['adBannerBlockId'] as String,
  adInterstitialBlockId: json['adInterstitialBlockId'] as String,
  kodikVideoLinksUrl: json['kodikVideoLinksUrl'] as String,
  sibnetUserAgent: json['sibnetUserAgent'] as String,
  torlookUrl: json['torlookUrl'] as String,
  baseUrl: json['baseUrl'] as String,
  iframeEmbedUrl: json['iframeEmbedUrl'] as String,
  kodikAdIframeUrl: json['kodikAdIframeUrl'] as String,
  editorUrl: json['editorUrl'] as String,
  staticDomain: json['staticDomain'] as String,
  sponsorshipText: json['sponsorshipText'] as String,
  pageNoConnectionUrl: json['pageNoConnectionUrl'] as String,
  searchBarIconUrl: json['searchBarIconUrl'] as String,
  searchBarIconTint: json['searchBarIconTint'] as bool,
  searchBarIconAction: json['searchBarIconAction'] as String,
  searchBarIconValue: json['searchBarIconValue'] as String,
  googleAuthAvailable: json['googleAuthAvailable'] as bool,
  telegramAuthAvailable: json['telegramAuthAvailable'] as bool,
  vkAuthAvailable: json['vkAuthAvailable'] as bool,
  consentRequired: json['consentRequired'] as bool,
  yandexAuthAvailable: json['yandexAuthAvailable'] as bool?,
  bulletins: (json['bulletins'] as List<dynamic>?)
      ?.map((e) => Bulletin.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ToggleResponseToJson(ToggleResponse instance) =>
    <String, dynamic>{
      'adBannerDelay': instance.adBannerDelay,
      'adBannerSizeType': instance.adBannerSizeType,
      'adInterstitialDelay': instance.adInterstitialDelay,
      'codecProfile': instance.codecProfile,
      'impMessageEnabled': ?instance.impMessageEnabled,
      'inAppUpdates': instance.inAppUpdates,
      'inAppUpdatesFlexibleDelay': instance.inAppUpdatesFlexibleDelay,
      'inAppUpdatesImmediate': instance.inAppUpdatesImmediate,
      'kodikIframeAd': instance.kodikIframeAd,
      'lastGPVersionCode': instance.lastGPVersionCode,
      'lastVersionCode': instance.lastVersionCode,
      'minBlogCreateRatingScore': instance.minBlogCreateRatingScore,
      'minGPVersionCode': instance.minGPVersionCode,
      'minVersionCode': instance.minVersionCode,
      'overrideGPVersion': instance.overrideGPVersion,
      'sibnetRandUserAgent': instance.sibnetRandUserAgent,
      'snowfall': instance.snowfall,
      'sponsorshipAvailable': instance.sponsorshipAvailable,
      'sponsorshipPromotion': instance.sponsorshipPromotion,
      'whatsNew': instance.whatsNew,
      'downloadLink': instance.downloadLink,
      'gpWhatsNew': instance.gpWhatsNew,
      'gpDownloadLink': instance.gpDownloadLink,
      'impMessageText': ?instance.impMessageText,
      'impMessageBackgroundColor': ?instance.impMessageBackgroundColor,
      'impMessageTextColor': ?instance.impMessageTextColor,
      'impMessageLink': ?instance.impMessageLink,
      'adBannerBlockId': instance.adBannerBlockId,
      'adInterstitialBlockId': instance.adInterstitialBlockId,
      'kodikVideoLinksUrl': instance.kodikVideoLinksUrl,
      'sibnetUserAgent': instance.sibnetUserAgent,
      'torlookUrl': instance.torlookUrl,
      'baseUrl': instance.baseUrl,
      'iframeEmbedUrl': instance.iframeEmbedUrl,
      'kodikAdIframeUrl': instance.kodikAdIframeUrl,
      'editorUrl': instance.editorUrl,
      'staticDomain': instance.staticDomain,
      'sponsorshipText': instance.sponsorshipText,
      'pageNoConnectionUrl': instance.pageNoConnectionUrl,
      'searchBarIconUrl': instance.searchBarIconUrl,
      'searchBarIconTint': instance.searchBarIconTint,
      'searchBarIconAction': instance.searchBarIconAction,
      'searchBarIconValue': instance.searchBarIconValue,
      'googleAuthAvailable': instance.googleAuthAvailable,
      'telegramAuthAvailable': instance.telegramAuthAvailable,
      'vkAuthAvailable': instance.vkAuthAvailable,
      'consentRequired': instance.consentRequired,
      'yandexAuthAvailable': ?instance.yandexAuthAvailable,
      'bulletins': ?instance.bulletins?.map((e) => e.toJson()).toList(),
    };

ConfigUrlsResponse _$ConfigUrlsResponseFromJson(Map<String, dynamic> json) =>
    ConfigUrlsResponse(
      apiUrls: (json['api_urls'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      editorUrl: json['editor_url'] as String?,
      staticDomain: json['static_domain'] as String?,
      shouldUseMirrorUrls: json['should_use_mirror_urls'] as bool,
      googleAuthAvailable: json['google_auth_available'] as bool,
      telegramAuthAvailable: json['telegram_auth_available'] as bool,
      vkAuthAvailable: json['vk_auth_available'] as bool,
      yandexAuthAvailable: json['yandex_auth_available'] as bool,
      consentRequired: json['consent_required'] as bool,
    );

Map<String, dynamic> _$ConfigUrlsResponseToJson(ConfigUrlsResponse instance) =>
    <String, dynamic>{
      'api_urls': instance.apiUrls,
      'editor_url': instance.editorUrl,
      'static_domain': instance.staticDomain,
      'should_use_mirror_urls': instance.shouldUseMirrorUrls,
      'google_auth_available': instance.googleAuthAvailable,
      'telegram_auth_available': instance.telegramAuthAvailable,
      'vk_auth_available': instance.vkAuthAvailable,
      'yandex_auth_available': instance.yandexAuthAvailable,
      'consent_required': instance.consentRequired,
    };

BulletinTheme _$BulletinThemeFromJson(Map<String, dynamic> json) =>
    BulletinTheme(
      themeEnabled: json['theme_enabled'] as bool?,
      themeGradientStartColor: json['theme_gradient_start_color'] as String?,
      themeGradientEndColor: json['theme_gradient_end_color'] as String?,
      themeGradientAngle: json['theme_gradient_angle'] as String?,
      themeIconResName: json['theme_icon_res_name'] as String?,
      themeIconUrl: json['theme_icon_url'] as String?,
      themeIconColor: json['theme_icon_color'] as String?,
      themeIconAlpha: (json['theme_icon_alpha'] as num?)?.toDouble(),
      themeIconDensity: json['theme_icon_density'] as String?,
      themeIconSize: json['theme_icon_size'] as String?,
      themeAnimationEnabled: json['theme_animation_enabled'] as bool?,
      themeAnimationSpeed: json['theme_animation_speed'] as String?,
      themeBackgroundUrl: json['theme_background_url'] as String?,
      themeBackgroundMode: json['theme_background_mode'] as String?,
      themeBackgroundAlpha: (json['theme_background_alpha'] as num?)
          ?.toDouble(),
    );

Map<String, dynamic> _$BulletinThemeToJson(BulletinTheme instance) =>
    <String, dynamic>{
      'theme_enabled': instance.themeEnabled,
      'theme_gradient_start_color': instance.themeGradientStartColor,
      'theme_gradient_end_color': instance.themeGradientEndColor,
      'theme_gradient_angle': instance.themeGradientAngle,
      'theme_icon_res_name': instance.themeIconResName,
      'theme_icon_url': instance.themeIconUrl,
      'theme_icon_color': instance.themeIconColor,
      'theme_icon_alpha': instance.themeIconAlpha,
      'theme_icon_density': instance.themeIconDensity,
      'theme_icon_size': instance.themeIconSize,
      'theme_animation_enabled': instance.themeAnimationEnabled,
      'theme_animation_speed': instance.themeAnimationSpeed,
      'theme_background_url': instance.themeBackgroundUrl,
      'theme_background_mode': instance.themeBackgroundMode,
      'theme_background_alpha': instance.themeBackgroundAlpha,
    };

BulletinIcon _$BulletinIconFromJson(Map<String, dynamic> json) => BulletinIcon(
  url: json['url'] as String,
  tint: json['tint'] as bool? ?? true,
  badge: json['badge'] as bool? ?? true,
);

Map<String, dynamic> _$BulletinIconToJson(BulletinIcon instance) =>
    <String, dynamic>{
      'url': instance.url,
      'tint': instance.tint,
      'badge': instance.badge,
    };

BulletinAction _$BulletinActionFromJson(Map<String, dynamic> json) =>
    BulletinAction(
      type: (json['type'] as num).toInt(),
      value: json['value'] as String? ?? '',
    );

Map<String, dynamic> _$BulletinActionToJson(BulletinAction instance) =>
    <String, dynamic>{'type': instance.type, 'value': instance.value};

BulletinButton _$BulletinButtonFromJson(Map<String, dynamic> json) =>
    BulletinButton(
      text: json['text'] as String,
      style: json['style'] as String? ?? 'filled',
      action: BulletinAction.fromJson(json['action'] as Map<String, dynamic>),
      colorLight: json['color_light'] as String?,
      colorDark: json['color_dark'] as String?,
      textColorLight: json['text_color_light'] as String?,
      textColorDark: json['text_color_dark'] as String?,
    );

Map<String, dynamic> _$BulletinButtonToJson(BulletinButton instance) =>
    <String, dynamic>{
      'text': instance.text,
      'style': instance.style,
      'action': instance.action.toJson(),
      'color_light': instance.colorLight,
      'color_dark': instance.colorDark,
      'text_color_light': instance.textColorLight,
      'text_color_dark': instance.textColorDark,
    };

BulletinStroke _$BulletinStrokeFromJson(Map<String, dynamic> json) =>
    BulletinStroke(
      width: (json['width'] as num?)?.toDouble() ?? 0,
      color: json['color'] as String?,
      colorEnd: json['color_end'] as String?,
      angle: json['angle'] as String?,
      style: json['style'] as String? ?? 'solid',
      dash: (json['dash'] as num?)?.toDouble() ?? 8.0,
      gap: (json['gap'] as num?)?.toDouble() ?? 4.0,
    );

Map<String, dynamic> _$BulletinStrokeToJson(BulletinStroke instance) =>
    <String, dynamic>{
      'width': instance.width,
      'color': instance.color,
      'color_end': instance.colorEnd,
      'angle': instance.angle,
      'style': instance.style,
      'dash': instance.dash,
      'gap': instance.gap,
    };

Bulletin _$BulletinFromJson(Map<String, dynamic> json) => Bulletin(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String?,
  text: json['text'] as String?,
  icon: json['icon'] == null
      ? null
      : BulletinIcon.fromJson(json['icon'] as Map<String, dynamic>),
  accentLight: json['accent_light'] as String?,
  accentDark: json['accent_dark'] as String?,
  titleColorLight: json['title_color_light'] as String?,
  titleColorDark: json['title_color_dark'] as String?,
  textColorLight: json['text_color_light'] as String?,
  textColorDark: json['text_color_dark'] as String?,
  surface: json['surface'] as String? ?? 'tonal',
  surfaceDark: json['surface_dark'] as String?,
  theme: json['theme'] == null
      ? null
      : BulletinTheme.fromJson(json['theme'] as Map<String, dynamic>),
  themeDark: json['theme_dark'] == null
      ? null
      : BulletinTheme.fromJson(json['theme_dark'] as Map<String, dynamic>),
  stroke: json['stroke'] == null
      ? null
      : BulletinStroke.fromJson(json['stroke'] as Map<String, dynamic>),
  strokeDark: json['stroke_dark'] == null
      ? null
      : BulletinStroke.fromJson(json['stroke_dark'] as Map<String, dynamic>),
  action: json['action'] == null
      ? null
      : BulletinAction.fromJson(json['action'] as Map<String, dynamic>),
  buttons:
      (json['buttons'] as List<dynamic>?)
          ?.map((e) => BulletinButton.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  dismissible: json['dismissible'] as bool? ?? true,
  dismissHours: (json['dismiss_hours'] as num?)?.toInt(),
  endsAt: (json['ends_at'] as num?)?.toInt(),
);

Map<String, dynamic> _$BulletinToJson(Bulletin instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'text': instance.text,
  'icon': instance.icon?.toJson(),
  'accent_light': instance.accentLight,
  'accent_dark': instance.accentDark,
  'title_color_light': instance.titleColorLight,
  'title_color_dark': instance.titleColorDark,
  'text_color_light': instance.textColorLight,
  'text_color_dark': instance.textColorDark,
  'surface': instance.surface,
  'surface_dark': instance.surfaceDark,
  'theme': instance.theme?.toJson(),
  'theme_dark': instance.themeDark?.toJson(),
  'stroke': instance.stroke?.toJson(),
  'stroke_dark': instance.strokeDark?.toJson(),
  'action': instance.action?.toJson(),
  'buttons': instance.buttons.map((e) => e.toJson()).toList(),
  'dismissible': instance.dismissible,
  'dismiss_hours': instance.dismissHours,
  'ends_at': instance.endsAt,
};

BulletinsResponse _$BulletinsResponseFromJson(Map<String, dynamic> json) =>
    BulletinsResponse(
      code: (json['code'] as num).toInt(),
      bulletins: (json['bulletins'] as List<dynamic>?)
          ?.map((e) => Bulletin.fromJson(e as Map<String, dynamic>))
          .toList(),
      refreshSeconds: (json['refresh_seconds'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BulletinsResponseToJson(BulletinsResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'bulletins': instance.bulletins?.map((e) => e.toJson()).toList(),
      'refresh_seconds': ?instance.refreshSeconds,
    };
