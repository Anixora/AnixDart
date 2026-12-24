import 'package:json_annotation/json_annotation.dart';
import 'enums.dart';

part 'types.g.dart';
part 'recap_slide.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapViewRequest {
  const RecapViewRequest({required this.key});

  final String key;

  factory RecapViewRequest.fromJson(Map<String, dynamic> json) =>
      _$RecapViewRequestFromJson(json);
  Map<String, dynamic> toJson() => _$RecapViewRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapResponse {
  const RecapResponse({required this.code, required this.recap});

  final int code;
  final Recap recap;

  factory RecapResponse.fromJson(Map<String, dynamic> json) =>
      _$RecapResponseFromJson(json);
  Map<String, dynamic> toJson() => _$RecapResponseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class Recap {
  const Recap({
    required this.year,
    required this.periodFrom,
    required this.periodTo,
    required this.profile,
    required this.slides,
  });

  final int year;
  final String periodFrom;
  final String periodTo;
  final RecapProfile profile;
  final List<RecapSlide> slides;

  factory Recap.fromJson(Map<String, dynamic> json) => _$RecapFromJson(json);
  Map<String, dynamic> toJson() => _$RecapToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapProfile {
  const RecapProfile({
    required this.id,
    required this.login,
    required this.avatar,
  });

  final int id;
  final String login;
  final String avatar;

  factory RecapProfile.fromJson(Map<String, dynamic> json) =>
      _$RecapProfileFromJson(json);
  Map<String, dynamic> toJson() => _$RecapProfileToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapRelease {
  const RecapRelease({
    required this.id,
    required this.titleRu,
    required this.image,
  });

  final int id;
  final String titleRu;
  final String image;

  factory RecapRelease.fromJson(Map<String, dynamic> json) =>
      _$RecapReleaseFromJson(json);
  Map<String, dynamic> toJson() => _$RecapReleaseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapTopRelease {
  const RecapTopRelease({
    required this.id,
    required this.titleRu,
    required this.image,
    required this.episodeCount,
  });

  final int id;
  final String titleRu;
  final String image;
  final int episodeCount;

  factory RecapTopRelease.fromJson(Map<String, dynamic> json) =>
      _$RecapTopReleaseFromJson(json);
  Map<String, dynamic> toJson() => _$RecapTopReleaseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapCompletedRelease {
  const RecapCompletedRelease({
    required this.id,
    required this.titleRu,
    required this.image,
    required this.episodesTotal,
  });

  final int id;
  final String titleRu;
  final String image;
  final int episodesTotal;

  factory RecapCompletedRelease.fromJson(Map<String, dynamic> json) =>
      _$RecapCompletedReleaseFromJson(json);
  Map<String, dynamic> toJson() => _$RecapCompletedReleaseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapGenre {
  const RecapGenre({required this.name, required this.share});

  final String name;
  final double share;

  factory RecapGenre.fromJson(Map<String, dynamic> json) =>
      _$RecapGenreFromJson(json);
  Map<String, dynamic> toJson() => _$RecapGenreToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapDub {
  const RecapDub({
    required this.name,
    required this.share,
    required this.episodeCount,
    this.icon,
  });

  final String name;
  final double share;
  final int episodeCount;

  @JsonKey(includeIfNull: false)
  final String? icon;

  factory RecapDub.fromJson(Map<String, dynamic> json) =>
      _$RecapDubFromJson(json);
  Map<String, dynamic> toJson() => _$RecapDubToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapLists {
  const RecapLists({
    required this.dropped,
    required this.onHold,
    required this.planned,
    required this.completed,
  });

  final int dropped;
  final int onHold;
  final int planned;
  final int completed;

  factory RecapLists.fromJson(Map<String, dynamic> json) =>
      _$RecapListsFromJson(json);
  Map<String, dynamic> toJson() => _$RecapListsToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapChannel {
  const RecapChannel({
    required this.id,
    required this.title,
    required this.avatar,
    required this.isBlog,
  });

  final int id;
  final String title;
  final String avatar;
  final bool isBlog;

  factory RecapChannel.fromJson(Map<String, dynamic> json) =>
      _$RecapChannelFromJson(json);
  Map<String, dynamic> toJson() => _$RecapChannelToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapOwnChannel {
  const RecapOwnChannel({
    required this.id,
    required this.title,
    required this.avatar,
    required this.isNew,
    required this.isCreator,
    required this.likeCount,
    required this.postCount,
    required this.commentCount,
    required this.cover,
    required this.subscriberCount,
    required this.isVerified,
  });

  final int id;
  final String title;
  final String avatar;
  final bool isNew;
  final bool isCreator;
  final int likeCount;
  final int postCount;
  final int commentCount;
  final String cover;
  final int subscriberCount;
  final bool isVerified;

  factory RecapOwnChannel.fromJson(Map<String, dynamic> json) =>
      _$RecapOwnChannelFromJson(json);
  Map<String, dynamic> toJson() => _$RecapOwnChannelToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapFeedChannel {
  const RecapFeedChannel({
    required this.id,
    required this.title,
    required this.avatar,
    required this.isBlog,
    required this.likeCount,
  });

  final int id;
  final String title;
  final String avatar;
  final bool isBlog;
  final int likeCount;

  factory RecapFeedChannel.fromJson(Map<String, dynamic> json) =>
      _$RecapFeedChannelFromJson(json);
  Map<String, dynamic> toJson() => _$RecapFeedChannelToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapCommentSource {
  const RecapCommentSource({
    required this.id,
    required this.title,
    required this.image,
    required this.isBlog,
  });

  final int id;
  final String title;
  final String image;
  final bool isBlog;

  factory RecapCommentSource.fromJson(Map<String, dynamic> json) =>
      _$RecapCommentSourceFromJson(json);
  Map<String, dynamic> toJson() => _$RecapCommentSourceToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapComment {
  const RecapComment({
    required this.id,
    required this.kind,
    required this.message,
    required this.isSpoiler,
    required this.likeCount,
    required this.timestamp,
    required this.source,
  });

  final int id;
  final String kind;
  final String message;
  final bool isSpoiler;
  final int likeCount;
  final int timestamp;
  final RecapCommentSource source;

  factory RecapComment.fromJson(Map<String, dynamic> json) =>
      _$RecapCommentFromJson(json);
  Map<String, dynamic> toJson() => _$RecapCommentToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapArticleImage {
  const RecapArticleImage({
    required this.url,
    required this.width,
    required this.height,
  });

  final String url;
  final int width;
  final int height;

  factory RecapArticleImage.fromJson(Map<String, dynamic> json) =>
      _$RecapArticleImageFromJson(json);
  Map<String, dynamic> toJson() => _$RecapArticleImageToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapArticle {
  const RecapArticle({
    required this.id,
    required this.text,
    this.image,
    required this.likeCount,
    required this.commentCount,
    required this.repostCount,
    required this.timestamp,
    required this.channel,
  });

  final int id;
  final String text;

  @JsonKey(includeIfNull: false)
  final RecapArticleImage? image;

  final int likeCount;
  final int commentCount;
  final int repostCount;
  final int timestamp;
  final RecapChannel channel;

  factory RecapArticle.fromJson(Map<String, dynamic> json) =>
      _$RecapArticleFromJson(json);
  Map<String, dynamic> toJson() => _$RecapArticleToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapFan {
  const RecapFan({
    required this.id,
    required this.login,
    required this.avatar,
    required this.likeCount,
  });

  final int id;
  final String login;
  final String avatar;
  final int likeCount;

  factory RecapFan.fromJson(Map<String, dynamic> json) =>
      _$RecapFanFromJson(json);
  Map<String, dynamic> toJson() => _$RecapFanToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapBadge {
  const RecapBadge({required this.id, required this.name, required this.image});

  final int id;
  final String name;
  final String image;

  factory RecapBadge.fromJson(Map<String, dynamic> json) =>
      _$RecapBadgeFromJson(json);
  Map<String, dynamic> toJson() => _$RecapBadgeToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapGift {
  const RecapGift({
    required this.id,
    required this.name,
    required this.image,
    required this.owned,
  });

  final int id;
  final String name;
  final String image;
  final bool owned;

  factory RecapGift.fromJson(Map<String, dynamic> json) =>
      _$RecapGiftFromJson(json);
  Map<String, dynamic> toJson() => _$RecapGiftToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapIntroSlide extends RecapSlide {
  const RecapIntroSlide({this.type = RecapSlideType.intro});

  @override
  final RecapSlideType type;

  factory RecapIntroSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapIntroSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapIntroSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapEpisodesSlide extends RecapSlide {
  const RecapEpisodesSlide({
    this.type = RecapSlideType.episodes,
    required this.minutes,
    required this.activeDays,
    required this.episodeCount,
  });

  @override
  final RecapSlideType type;
  final int minutes;
  final int activeDays;
  final int episodeCount;

  factory RecapEpisodesSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapEpisodesSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapEpisodesSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapTopReleasesSlide extends RecapSlide {
  const RecapTopReleasesSlide({
    this.type = RecapSlideType.topReleases,
    required this.releases,
  });

  @override
  final RecapSlideType type;
  final List<RecapTopRelease> releases;

  factory RecapTopReleasesSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapTopReleasesSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapTopReleasesSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapGenresSlide extends RecapSlide {
  const RecapGenresSlide({
    this.type = RecapSlideType.genres,
    required this.genres,
  });

  @override
  final RecapSlideType type;
  final List<RecapGenre> genres;

  factory RecapGenresSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapGenresSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapGenresSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapDubsSlide extends RecapSlide {
  const RecapDubsSlide({this.type = RecapSlideType.dubs, required this.dubs});

  @override
  final RecapSlideType type;
  final List<RecapDub> dubs;

  factory RecapDubsSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapDubsSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapDubsSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapMonthsSlide extends RecapSlide {
  const RecapMonthsSlide({
    this.type = RecapSlideType.months,
    required this.counts,
  });

  @override
  final RecapSlideType type;
  final List<int> counts;

  factory RecapMonthsSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapMonthsSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapMonthsSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapCalendarSlide extends RecapSlide {
  const RecapCalendarSlide({
    this.type = RecapSlideType.calendar,
    required this.dailyCounts,
  });

  @override
  final RecapSlideType type;
  final List<int> dailyCounts;

  factory RecapCalendarSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapCalendarSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapCalendarSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapHoursSlide extends RecapSlide {
  const RecapHoursSlide({
    this.type = RecapSlideType.hours,
    required this.utcCounts,
  });

  @override
  final RecapSlideType type;
  final List<int> utcCounts;

  factory RecapHoursSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapHoursSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapHoursSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapRecordsSlide extends RecapSlide {
  const RecapRecordsSlide({
    this.type = RecapSlideType.records,
    required this.lists,
    required this.bestDay,
    required this.bestDayCount,
    required this.streakFrom,
    required this.streakTo,
    required this.streakDays,
    required this.longestCompleted,
  });

  @override
  final RecapSlideType type;
  final RecapLists lists;
  final String bestDay;
  final int bestDayCount;
  final String streakFrom;
  final String streakTo;
  final int streakDays;
  final RecapCompletedRelease longestCompleted;

  factory RecapRecordsSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapRecordsSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapRecordsSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapCriticSlide extends RecapSlide {
  const RecapCriticSlide({
    this.type = RecapSlideType.critic,
    required this.votes,
    required this.bestRated,
    required this.voteCount,
    required this.voteAverage,
    required this.favoriteCount,
  });

  @override
  final RecapSlideType type;
  final List<int> votes;
  final List<RecapRelease> bestRated;
  final int voteCount;
  final double voteAverage;
  final int favoriteCount;

  factory RecapCriticSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapCriticSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapCriticSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapCommentsSlide extends RecapSlide {
  const RecapCommentsSlide({
    this.type = RecapSlideType.comments,
    required this.best,
    required this.likeCount,
    required this.replyCount,
    required this.commentCount,
  });

  @override
  final RecapSlideType type;
  final RecapComment best;
  final int likeCount;
  final int replyCount;
  final int commentCount;

  factory RecapCommentsSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapCommentsSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapCommentsSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapAuthorSlide extends RecapSlide {
  const RecapAuthorSlide({
    this.type = RecapSlideType.author,
    required this.best,
    required this.likeCount,
    required this.postCount,
    required this.dailyCounts,
    required this.repostCount,
    required this.commentCount,
  });

  @override
  final RecapSlideType type;
  final RecapArticle best;
  final int likeCount;
  final int postCount;
  final List<int> dailyCounts;
  final int repostCount;
  final int commentCount;

  factory RecapAuthorSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapAuthorSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapAuthorSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapChannelsSlide extends RecapSlide {
  const RecapChannelsSlide({
    this.type = RecapSlideType.channels,
    required this.channels,
  });

  @override
  final RecapSlideType type;
  final List<RecapOwnChannel> channels;

  factory RecapChannelsSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapChannelsSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapChannelsSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapFansSlide extends RecapSlide {
  const RecapFansSlide({this.type = RecapSlideType.fans, required this.fans});

  @override
  final RecapSlideType type;
  final List<RecapFan> fans;

  factory RecapFansSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapFansSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapFansSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapFeedSlide extends RecapSlide {
  const RecapFeedSlide({
    this.type = RecapSlideType.feed,
    required this.channels,
    required this.likedCount,
    required this.hasOwnChannels,
  });

  @override
  final RecapSlideType type;
  final List<RecapFeedChannel> channels;
  final int likedCount;
  final bool hasOwnChannels;

  factory RecapFeedSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapFeedSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapFeedSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapBadgesSlide extends RecapSlide {
  const RecapBadgesSlide({
    this.type = RecapSlideType.badges,
    required this.total,
    required this.badges,
  });

  @override
  final RecapSlideType type;
  final int total;
  final List<RecapBadge> badges;

  factory RecapBadgesSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapBadgesSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapBadgesSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapPercentileSlide extends RecapSlide {
  const RecapPercentileSlide({
    this.type = RecapSlideType.percentile,
    required this.percentile,
  });

  @override
  final RecapSlideType type;
  final double percentile;

  factory RecapPercentileSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapPercentileSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapPercentileSlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapSummarySlide extends RecapSlide {
  const RecapSummarySlide({this.type = RecapSlideType.summary});

  @override
  final RecapSlideType type;

  factory RecapSummarySlide.fromJson(Map<String, dynamic> json) =>
      _$RecapSummarySlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapSummarySlideToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
final class RecapGiftsSlide extends RecapSlide {
  const RecapGiftsSlide({
    this.type = RecapSlideType.gifts,
    required this.badges,
  });

  @override
  final RecapSlideType type;
  final List<RecapGift> badges;

  factory RecapGiftsSlide.fromJson(Map<String, dynamic> json) =>
      _$RecapGiftsSlideFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RecapGiftsSlideToJson(this);
}
