import 'package:json_annotation/json_annotation.dart';
part 'types.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class AnixPlayerConfigResponse {
  const AnixPlayerConfigResponse({
    required this.downloadLinks,
    required this.lastVersionCode,
    required this.whatsNew,
  });

  @JsonKey(name: 'download_links')
  final Map<String, String> downloadLinks;

  @JsonKey(name: 'last_version_code')
  final int lastVersionCode;

  @JsonKey(name: 'whats_new')
  final String whatsNew;

  factory AnixPlayerConfigResponse.fromJson(Map<String, dynamic> json) =>
      _$AnixPlayerConfigResponseFromJson(json);
  Map<String, dynamic> toJson() => _$AnixPlayerConfigResponseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class ToggleResponse {
  const ToggleResponse({
    required this.adBannerDelay,
    required this.adBannerSizeType,
    required this.adInterstitialDelay,
    required this.codecProfile,
    this.impMessageEnabled,
    required this.inAppUpdates,
    required this.inAppUpdatesFlexibleDelay,
    required this.inAppUpdatesImmediate,
    required this.kodikIframeAd,
    required this.lastGPVersionCode,
    required this.lastVersionCode,
    required this.minBlogCreateRatingScore,
    required this.minGPVersionCode,
    required this.minVersionCode,
    required this.overrideGPVersion,
    required this.sibnetRandUserAgent,
    required this.snowfall,
    required this.sponsorshipAvailable,
    required this.sponsorshipPromotion,
    required this.whatsNew,
    required this.downloadLink,
    required this.gpWhatsNew,
    required this.gpDownloadLink,
    this.impMessageText,
    this.impMessageBackgroundColor,
    this.impMessageTextColor,
    this.impMessageLink,
    required this.adBannerBlockId,
    required this.adInterstitialBlockId,
    required this.kodikVideoLinksUrl,
    required this.sibnetUserAgent,
    required this.torlookUrl,
    required this.baseUrl,
    required this.iframeEmbedUrl,
    required this.kodikAdIframeUrl,
    required this.editorUrl,
    required this.staticDomain,
    required this.sponsorshipText,
    required this.pageNoConnectionUrl,
    required this.searchBarIconUrl,
    required this.searchBarIconTint,
    required this.searchBarIconAction,
    required this.searchBarIconValue,
    required this.googleAuthAvailable,
    required this.telegramAuthAvailable,
    required this.vkAuthAvailable,
    required this.consentRequired,
    this.yandexAuthAvailable,
    this.bulletins,
  });

  @JsonKey(name: 'adBannerDelay')
  final int adBannerDelay;

  @JsonKey(name: 'adBannerSizeType')
  final int adBannerSizeType;

  @JsonKey(name: 'adInterstitialDelay')
  final int adInterstitialDelay;

  @JsonKey(name: 'codecProfile')
  final String codecProfile;

  @JsonKey(name: 'impMessageEnabled', includeIfNull: false)
  final bool? impMessageEnabled;

  @JsonKey(name: 'inAppUpdates')
  final bool inAppUpdates;

  @JsonKey(name: 'inAppUpdatesFlexibleDelay')
  final int inAppUpdatesFlexibleDelay;

  @JsonKey(name: 'inAppUpdatesImmediate')
  final bool inAppUpdatesImmediate;

  @JsonKey(name: 'kodikIframeAd')
  final bool kodikIframeAd;

  @JsonKey(name: 'lastGPVersionCode')
  final int lastGPVersionCode;

  @JsonKey(name: 'lastVersionCode')
  final int lastVersionCode;

  @JsonKey(name: 'minBlogCreateRatingScore')
  final int minBlogCreateRatingScore;

  @JsonKey(name: 'minGPVersionCode')
  final int minGPVersionCode;

  @JsonKey(name: 'minVersionCode')
  final int minVersionCode;

  @JsonKey(name: 'overrideGPVersion')
  final bool overrideGPVersion;

  @JsonKey(name: 'sibnetRandUserAgent')
  final bool sibnetRandUserAgent;

  @JsonKey(name: 'snowfall')
  final bool snowfall;

  @JsonKey(name: 'sponsorshipAvailable')
  final bool sponsorshipAvailable;

  @JsonKey(name: 'sponsorshipPromotion')
  final bool sponsorshipPromotion;

  @JsonKey(name: 'whatsNew')
  final String whatsNew;

  @JsonKey(name: 'downloadLink')
  final String downloadLink;

  @JsonKey(name: 'gpWhatsNew')
  final String gpWhatsNew;

  @JsonKey(name: 'gpDownloadLink')
  final String gpDownloadLink;

  @JsonKey(name: 'impMessageText', includeIfNull: false)
  final String? impMessageText;

  @JsonKey(name: 'impMessageBackgroundColor', includeIfNull: false)
  final String? impMessageBackgroundColor;

  @JsonKey(name: 'impMessageTextColor', includeIfNull: false)
  final String? impMessageTextColor;

  @JsonKey(name: 'impMessageLink', includeIfNull: false)
  final String? impMessageLink;

  @JsonKey(name: 'adBannerBlockId')
  final String adBannerBlockId;

  @JsonKey(name: 'adInterstitialBlockId')
  final String adInterstitialBlockId;

  @JsonKey(name: 'kodikVideoLinksUrl')
  final String kodikVideoLinksUrl;

  @JsonKey(name: 'sibnetUserAgent')
  final String sibnetUserAgent;

  @JsonKey(name: 'torlookUrl')
  final String torlookUrl;

  @JsonKey(name: 'baseUrl')
  final String baseUrl;

  @JsonKey(name: 'iframeEmbedUrl')
  final String iframeEmbedUrl;

  @JsonKey(name: 'kodikAdIframeUrl')
  final String kodikAdIframeUrl;

  @JsonKey(name: 'editorUrl')
  final String editorUrl;

  @JsonKey(name: 'staticDomain')
  final String staticDomain;

  @JsonKey(name: 'sponsorshipText')
  final String sponsorshipText;

  @JsonKey(name: 'pageNoConnectionUrl')
  final String pageNoConnectionUrl;

  @JsonKey(name: 'searchBarIconUrl')
  final String searchBarIconUrl;

  @JsonKey(name: 'searchBarIconTint')
  final bool searchBarIconTint;

  @JsonKey(name: 'searchBarIconAction')
  final String searchBarIconAction;

  @JsonKey(name: 'searchBarIconValue')
  final String searchBarIconValue;

  @JsonKey(name: 'googleAuthAvailable')
  final bool googleAuthAvailable;

  @JsonKey(name: 'telegramAuthAvailable')
  final bool telegramAuthAvailable;

  @JsonKey(name: 'vkAuthAvailable')
  final bool vkAuthAvailable;

  @JsonKey(name: 'consentRequired')
  final bool consentRequired;

  @JsonKey(name: 'yandexAuthAvailable', includeIfNull: false)
  final bool? yandexAuthAvailable;

  @JsonKey(name: 'bulletins', includeIfNull: false)
  final List<Bulletin>? bulletins;

  factory ToggleResponse.fromJson(Map<String, dynamic> json) =>
      _$ToggleResponseFromJson(json);
  Map<String, dynamic> toJson() => _$ToggleResponseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class ConfigUrlsResponse {
  const ConfigUrlsResponse({
    required this.apiUrls,
    this.editorUrl,
    this.staticDomain,
    required this.shouldUseMirrorUrls,
    required this.googleAuthAvailable,
    required this.telegramAuthAvailable,
    required this.vkAuthAvailable,
    required this.yandexAuthAvailable,
    required this.consentRequired,
  });

  @JsonKey(name: 'api_urls')
  final List<String> apiUrls;

  @JsonKey(name: 'editor_url')
  final String? editorUrl;

  @JsonKey(name: 'static_domain')
  final String? staticDomain;

  @JsonKey(name: 'should_use_mirror_urls')
  final bool shouldUseMirrorUrls;

  @JsonKey(name: 'google_auth_available')
  final bool googleAuthAvailable;

  @JsonKey(name: 'telegram_auth_available')
  final bool telegramAuthAvailable;

  @JsonKey(name: 'vk_auth_available')
  final bool vkAuthAvailable;

  @JsonKey(name: 'yandex_auth_available')
  final bool yandexAuthAvailable;

  @JsonKey(name: 'consent_required')
  final bool consentRequired;

  factory ConfigUrlsResponse.fromJson(Map<String, dynamic> json) =>
      _$ConfigUrlsResponseFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigUrlsResponseToJson(this);
}

/// Оформление системного объявления без обязательных `id` и `name`.
@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class BulletinTheme {
  const BulletinTheme({
    this.themeEnabled,
    this.themeGradientStartColor,
    this.themeGradientEndColor,
    this.themeGradientAngle,
    this.themeIconResName,
    this.themeIconUrl,
    this.themeIconColor,
    this.themeIconAlpha,
    this.themeIconDensity,
    this.themeIconSize,
    this.themeAnimationEnabled,
    this.themeAnimationSpeed,
    this.themeBackgroundUrl,
    this.themeBackgroundMode,
    this.themeBackgroundAlpha,
  });

  final bool? themeEnabled;
  final String? themeGradientStartColor;
  final String? themeGradientEndColor;
  final String? themeGradientAngle;
  final String? themeIconResName;
  final String? themeIconUrl;
  final String? themeIconColor;
  final double? themeIconAlpha;
  final String? themeIconDensity;
  final String? themeIconSize;
  final bool? themeAnimationEnabled;
  final String? themeAnimationSpeed;
  final String? themeBackgroundUrl;
  final String? themeBackgroundMode;
  final double? themeBackgroundAlpha;

  factory BulletinTheme.fromJson(Map<String, dynamic> json) =>
      _$BulletinThemeFromJson(json);
  Map<String, dynamic> toJson() => _$BulletinThemeToJson(this);
}

/// Иконка системного объявления.
@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class BulletinIcon {
  const BulletinIcon({required this.url, this.tint = true, this.badge = true});

  final String url;

  @JsonKey(defaultValue: true)
  final bool tint;

  @JsonKey(defaultValue: true)
  final bool badge;

  factory BulletinIcon.fromJson(Map<String, dynamic> json) =>
      _$BulletinIconFromJson(json);
  Map<String, dynamic> toJson() => _$BulletinIconToJson(this);
}

/// Действие при нажатии на объявление или кнопку.
@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class BulletinAction {
  const BulletinAction({required this.type, this.value = ''});

  final int type;

  @JsonKey(defaultValue: '')
  final String value;

  factory BulletinAction.fromJson(Map<String, dynamic> json) =>
      _$BulletinActionFromJson(json);
  Map<String, dynamic> toJson() => _$BulletinActionToJson(this);
}

/// Кнопка внутри системного объявления.
@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class BulletinButton {
  const BulletinButton({
    required this.text,
    this.style = 'filled',
    required this.action,
    this.colorLight,
    this.colorDark,
    this.textColorLight,
    this.textColorDark,
  });

  final String text;

  @JsonKey(defaultValue: 'filled')
  final String style;

  final BulletinAction action;
  final String? colorLight;
  final String? colorDark;
  final String? textColorLight;
  final String? textColorDark;

  factory BulletinButton.fromJson(Map<String, dynamic> json) =>
      _$BulletinButtonFromJson(json);
  Map<String, dynamic> toJson() => _$BulletinButtonToJson(this);
}

/// Обводка карточки системного объявления.
@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class BulletinStroke {
  const BulletinStroke({
    this.width = 0,
    this.color,
    this.colorEnd,
    this.angle,
    this.style = 'solid',
    this.dash = 8.0,
    this.gap = 4.0,
  });

  @JsonKey(defaultValue: 0)
  final double width;

  final String? color;
  final String? colorEnd;
  final String? angle;

  @JsonKey(defaultValue: 'solid')
  final String style;

  @JsonKey(defaultValue: 8.0)
  final double dash;

  @JsonKey(defaultValue: 4.0)
  final double gap;

  factory BulletinStroke.fromJson(Map<String, dynamic> json) =>
      _$BulletinStrokeFromJson(json);
  Map<String, dynamic> toJson() => _$BulletinStrokeToJson(this);
}

/// Системное объявление (баннер) приложения.
@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class Bulletin {
  const Bulletin({
    required this.id,
    this.title,
    this.text,
    this.icon,
    this.accentLight,
    this.accentDark,
    this.titleColorLight,
    this.titleColorDark,
    this.textColorLight,
    this.textColorDark,
    this.surface = 'tonal',
    this.surfaceDark,
    this.theme,
    this.themeDark,
    this.stroke,
    this.strokeDark,
    this.action,
    this.buttons = const [],
    this.dismissible = true,
    this.dismissHours,
    this.endsAt,
  });

  final int id;
  final String? title;
  final String? text;
  final BulletinIcon? icon;

  final String? accentLight;
  final String? accentDark;
  final String? titleColorLight;
  final String? titleColorDark;
  final String? textColorLight;
  final String? textColorDark;

  @JsonKey(defaultValue: 'tonal')
  final String surface;

  final String? surfaceDark;
  final BulletinTheme? theme;
  final BulletinTheme? themeDark;
  final BulletinStroke? stroke;
  final BulletinStroke? strokeDark;
  final BulletinAction? action;

  @JsonKey(defaultValue: <BulletinButton>[])
  final List<BulletinButton> buttons;

  @JsonKey(defaultValue: true)
  final bool dismissible;

  bool get isDismissible => dismissible;

  final int? dismissHours;
  final int? endsAt;

  factory Bulletin.fromJson(Map<String, dynamic> json) =>
      _$BulletinFromJson(json);
  Map<String, dynamic> toJson() => _$BulletinToJson(this);
}

/// Список активных объявлений и интервал обновления.
@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class BulletinsResponse {
  const BulletinsResponse({
    required this.code,
    this.bulletins,
    this.refreshSeconds,
  });

  final int code;
  final List<Bulletin>? bulletins;

  @JsonKey(includeIfNull: false)
  final int? refreshSeconds;

  factory BulletinsResponse.fromJson(Map<String, dynamic> json) =>
      _$BulletinsResponseFromJson(json);
  Map<String, dynamic> toJson() => _$BulletinsResponseToJson(this);
}
