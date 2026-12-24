// СГЕНЕРИРОВАННЫЙ КОД — НЕ РЕДАКТИРОВАТЬ ВРУЧНУЮ

part of 'types.dart';

// **************************************************************************
// Генератор: JsonSerializableGenerator
// **************************************************************************

RecapViewRequest _$RecapViewRequestFromJson(Map<String, dynamic> json) =>
    RecapViewRequest(key: json['key'] as String);

Map<String, dynamic> _$RecapViewRequestToJson(RecapViewRequest instance) =>
    <String, dynamic>{'key': instance.key};

RecapResponse _$RecapResponseFromJson(Map<String, dynamic> json) =>
    RecapResponse(
      code: (json['code'] as num).toInt(),
      recap: Recap.fromJson(json['recap'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecapResponseToJson(RecapResponse instance) =>
    <String, dynamic>{'code': instance.code, 'recap': instance.recap.toJson()};

Recap _$RecapFromJson(Map<String, dynamic> json) => Recap(
  year: (json['year'] as num).toInt(),
  periodFrom: json['period_from'] as String,
  periodTo: json['period_to'] as String,
  profile: RecapProfile.fromJson(json['profile'] as Map<String, dynamic>),
  slides: (json['slides'] as List<dynamic>)
      .map((e) => RecapSlide.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$RecapToJson(Recap instance) => <String, dynamic>{
  'year': instance.year,
  'period_from': instance.periodFrom,
  'period_to': instance.periodTo,
  'profile': instance.profile.toJson(),
  'slides': instance.slides.map((e) => e.toJson()).toList(),
};

RecapProfile _$RecapProfileFromJson(Map<String, dynamic> json) => RecapProfile(
  id: (json['id'] as num).toInt(),
  login: json['login'] as String,
  avatar: json['avatar'] as String,
);

Map<String, dynamic> _$RecapProfileToJson(RecapProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'login': instance.login,
      'avatar': instance.avatar,
    };

RecapRelease _$RecapReleaseFromJson(Map<String, dynamic> json) => RecapRelease(
  id: (json['id'] as num).toInt(),
  titleRu: json['title_ru'] as String,
  image: json['image'] as String,
);

Map<String, dynamic> _$RecapReleaseToJson(RecapRelease instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title_ru': instance.titleRu,
      'image': instance.image,
    };

RecapTopRelease _$RecapTopReleaseFromJson(Map<String, dynamic> json) =>
    RecapTopRelease(
      id: (json['id'] as num).toInt(),
      titleRu: json['title_ru'] as String,
      image: json['image'] as String,
      episodeCount: (json['episode_count'] as num).toInt(),
    );

Map<String, dynamic> _$RecapTopReleaseToJson(RecapTopRelease instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title_ru': instance.titleRu,
      'image': instance.image,
      'episode_count': instance.episodeCount,
    };

RecapCompletedRelease _$RecapCompletedReleaseFromJson(
  Map<String, dynamic> json,
) => RecapCompletedRelease(
  id: (json['id'] as num).toInt(),
  titleRu: json['title_ru'] as String,
  image: json['image'] as String,
  episodesTotal: (json['episodes_total'] as num).toInt(),
);

Map<String, dynamic> _$RecapCompletedReleaseToJson(
  RecapCompletedRelease instance,
) => <String, dynamic>{
  'id': instance.id,
  'title_ru': instance.titleRu,
  'image': instance.image,
  'episodes_total': instance.episodesTotal,
};

RecapGenre _$RecapGenreFromJson(Map<String, dynamic> json) => RecapGenre(
  name: json['name'] as String,
  share: (json['share'] as num).toDouble(),
);

Map<String, dynamic> _$RecapGenreToJson(RecapGenre instance) =>
    <String, dynamic>{'name': instance.name, 'share': instance.share};

RecapDub _$RecapDubFromJson(Map<String, dynamic> json) => RecapDub(
  name: json['name'] as String,
  share: (json['share'] as num).toDouble(),
  episodeCount: (json['episode_count'] as num).toInt(),
  icon: json['icon'] as String?,
);

Map<String, dynamic> _$RecapDubToJson(RecapDub instance) => <String, dynamic>{
  'name': instance.name,
  'share': instance.share,
  'episode_count': instance.episodeCount,
  'icon': ?instance.icon,
};

RecapLists _$RecapListsFromJson(Map<String, dynamic> json) => RecapLists(
  dropped: (json['dropped'] as num).toInt(),
  onHold: (json['on_hold'] as num).toInt(),
  planned: (json['planned'] as num).toInt(),
  completed: (json['completed'] as num).toInt(),
);

Map<String, dynamic> _$RecapListsToJson(RecapLists instance) =>
    <String, dynamic>{
      'dropped': instance.dropped,
      'on_hold': instance.onHold,
      'planned': instance.planned,
      'completed': instance.completed,
    };

RecapChannel _$RecapChannelFromJson(Map<String, dynamic> json) => RecapChannel(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  avatar: json['avatar'] as String,
  isBlog: json['is_blog'] as bool,
);

Map<String, dynamic> _$RecapChannelToJson(RecapChannel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'avatar': instance.avatar,
      'is_blog': instance.isBlog,
    };

RecapOwnChannel _$RecapOwnChannelFromJson(Map<String, dynamic> json) =>
    RecapOwnChannel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      avatar: json['avatar'] as String,
      isNew: json['is_new'] as bool,
      isCreator: json['is_creator'] as bool,
      likeCount: (json['like_count'] as num).toInt(),
      postCount: (json['post_count'] as num).toInt(),
      commentCount: (json['comment_count'] as num).toInt(),
      cover: json['cover'] as String,
      subscriberCount: (json['subscriber_count'] as num).toInt(),
      isVerified: json['is_verified'] as bool,
    );

Map<String, dynamic> _$RecapOwnChannelToJson(RecapOwnChannel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'avatar': instance.avatar,
      'is_new': instance.isNew,
      'is_creator': instance.isCreator,
      'like_count': instance.likeCount,
      'post_count': instance.postCount,
      'comment_count': instance.commentCount,
      'cover': instance.cover,
      'subscriber_count': instance.subscriberCount,
      'is_verified': instance.isVerified,
    };

RecapFeedChannel _$RecapFeedChannelFromJson(Map<String, dynamic> json) =>
    RecapFeedChannel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      avatar: json['avatar'] as String,
      isBlog: json['is_blog'] as bool,
      likeCount: (json['like_count'] as num).toInt(),
    );

Map<String, dynamic> _$RecapFeedChannelToJson(RecapFeedChannel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'avatar': instance.avatar,
      'is_blog': instance.isBlog,
      'like_count': instance.likeCount,
    };

RecapCommentSource _$RecapCommentSourceFromJson(Map<String, dynamic> json) =>
    RecapCommentSource(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      image: json['image'] as String,
      isBlog: json['is_blog'] as bool,
    );

Map<String, dynamic> _$RecapCommentSourceToJson(RecapCommentSource instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'image': instance.image,
      'is_blog': instance.isBlog,
    };

RecapComment _$RecapCommentFromJson(Map<String, dynamic> json) => RecapComment(
  id: (json['id'] as num).toInt(),
  kind: json['kind'] as String,
  message: json['message'] as String,
  isSpoiler: json['is_spoiler'] as bool,
  likeCount: (json['like_count'] as num).toInt(),
  timestamp: (json['timestamp'] as num).toInt(),
  source: RecapCommentSource.fromJson(json['source'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RecapCommentToJson(RecapComment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'message': instance.message,
      'is_spoiler': instance.isSpoiler,
      'like_count': instance.likeCount,
      'timestamp': instance.timestamp,
      'source': instance.source.toJson(),
    };

RecapArticleImage _$RecapArticleImageFromJson(Map<String, dynamic> json) =>
    RecapArticleImage(
      url: json['url'] as String,
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
    );

Map<String, dynamic> _$RecapArticleImageToJson(RecapArticleImage instance) =>
    <String, dynamic>{
      'url': instance.url,
      'width': instance.width,
      'height': instance.height,
    };

RecapArticle _$RecapArticleFromJson(Map<String, dynamic> json) => RecapArticle(
  id: (json['id'] as num).toInt(),
  text: json['text'] as String,
  image: json['image'] == null
      ? null
      : RecapArticleImage.fromJson(json['image'] as Map<String, dynamic>),
  likeCount: (json['like_count'] as num).toInt(),
  commentCount: (json['comment_count'] as num).toInt(),
  repostCount: (json['repost_count'] as num).toInt(),
  timestamp: (json['timestamp'] as num).toInt(),
  channel: RecapChannel.fromJson(json['channel'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RecapArticleToJson(RecapArticle instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'image': ?instance.image?.toJson(),
      'like_count': instance.likeCount,
      'comment_count': instance.commentCount,
      'repost_count': instance.repostCount,
      'timestamp': instance.timestamp,
      'channel': instance.channel.toJson(),
    };

RecapFan _$RecapFanFromJson(Map<String, dynamic> json) => RecapFan(
  id: (json['id'] as num).toInt(),
  login: json['login'] as String,
  avatar: json['avatar'] as String,
  likeCount: (json['like_count'] as num).toInt(),
);

Map<String, dynamic> _$RecapFanToJson(RecapFan instance) => <String, dynamic>{
  'id': instance.id,
  'login': instance.login,
  'avatar': instance.avatar,
  'like_count': instance.likeCount,
};

RecapBadge _$RecapBadgeFromJson(Map<String, dynamic> json) => RecapBadge(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  image: json['image'] as String,
);

Map<String, dynamic> _$RecapBadgeToJson(RecapBadge instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
    };

RecapGift _$RecapGiftFromJson(Map<String, dynamic> json) => RecapGift(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  image: json['image'] as String,
  owned: json['owned'] as bool,
);

Map<String, dynamic> _$RecapGiftToJson(RecapGift instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'image': instance.image,
  'owned': instance.owned,
};

RecapIntroSlide _$RecapIntroSlideFromJson(Map<String, dynamic> json) =>
    RecapIntroSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.intro,
    );

Map<String, dynamic> _$RecapIntroSlideToJson(RecapIntroSlide instance) =>
    <String, dynamic>{'type': _$RecapSlideTypeEnumMap[instance.type]!};

const _$RecapSlideTypeEnumMap = {
  RecapSlideType.intro: 'intro',
  RecapSlideType.episodes: 'episodes',
  RecapSlideType.topReleases: 'top_releases',
  RecapSlideType.genres: 'genres',
  RecapSlideType.dubs: 'dubs',
  RecapSlideType.months: 'months',
  RecapSlideType.calendar: 'calendar',
  RecapSlideType.hours: 'hours',
  RecapSlideType.records: 'records',
  RecapSlideType.critic: 'critic',
  RecapSlideType.comments: 'comments',
  RecapSlideType.author: 'author',
  RecapSlideType.channels: 'channels',
  RecapSlideType.fans: 'fans',
  RecapSlideType.feed: 'feed',
  RecapSlideType.badges: 'badges',
  RecapSlideType.percentile: 'percentile',
  RecapSlideType.summary: 'summary',
  RecapSlideType.gifts: 'gifts',
};

RecapEpisodesSlide _$RecapEpisodesSlideFromJson(Map<String, dynamic> json) =>
    RecapEpisodesSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.episodes,
      minutes: (json['minutes'] as num).toInt(),
      activeDays: (json['active_days'] as num).toInt(),
      episodeCount: (json['episode_count'] as num).toInt(),
    );

Map<String, dynamic> _$RecapEpisodesSlideToJson(RecapEpisodesSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'minutes': instance.minutes,
      'active_days': instance.activeDays,
      'episode_count': instance.episodeCount,
    };

RecapTopReleasesSlide _$RecapTopReleasesSlideFromJson(
  Map<String, dynamic> json,
) => RecapTopReleasesSlide(
  type:
      $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
      RecapSlideType.topReleases,
  releases: (json['releases'] as List<dynamic>)
      .map((e) => RecapTopRelease.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$RecapTopReleasesSlideToJson(
  RecapTopReleasesSlide instance,
) => <String, dynamic>{
  'type': _$RecapSlideTypeEnumMap[instance.type]!,
  'releases': instance.releases.map((e) => e.toJson()).toList(),
};

RecapGenresSlide _$RecapGenresSlideFromJson(Map<String, dynamic> json) =>
    RecapGenresSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.genres,
      genres: (json['genres'] as List<dynamic>)
          .map((e) => RecapGenre.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RecapGenresSlideToJson(RecapGenresSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'genres': instance.genres.map((e) => e.toJson()).toList(),
    };

RecapDubsSlide _$RecapDubsSlideFromJson(Map<String, dynamic> json) =>
    RecapDubsSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.dubs,
      dubs: (json['dubs'] as List<dynamic>)
          .map((e) => RecapDub.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RecapDubsSlideToJson(RecapDubsSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'dubs': instance.dubs.map((e) => e.toJson()).toList(),
    };

RecapMonthsSlide _$RecapMonthsSlideFromJson(Map<String, dynamic> json) =>
    RecapMonthsSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.months,
      counts: (json['counts'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$RecapMonthsSlideToJson(RecapMonthsSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'counts': instance.counts,
    };

RecapCalendarSlide _$RecapCalendarSlideFromJson(Map<String, dynamic> json) =>
    RecapCalendarSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.calendar,
      dailyCounts: (json['daily_counts'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$RecapCalendarSlideToJson(RecapCalendarSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'daily_counts': instance.dailyCounts,
    };

RecapHoursSlide _$RecapHoursSlideFromJson(Map<String, dynamic> json) =>
    RecapHoursSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.hours,
      utcCounts: (json['utc_counts'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$RecapHoursSlideToJson(RecapHoursSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'utc_counts': instance.utcCounts,
    };

RecapRecordsSlide _$RecapRecordsSlideFromJson(Map<String, dynamic> json) =>
    RecapRecordsSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.records,
      lists: RecapLists.fromJson(json['lists'] as Map<String, dynamic>),
      bestDay: json['best_day'] as String,
      bestDayCount: (json['best_day_count'] as num).toInt(),
      streakFrom: json['streak_from'] as String,
      streakTo: json['streak_to'] as String,
      streakDays: (json['streak_days'] as num).toInt(),
      longestCompleted: RecapCompletedRelease.fromJson(
        json['longest_completed'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$RecapRecordsSlideToJson(RecapRecordsSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'lists': instance.lists.toJson(),
      'best_day': instance.bestDay,
      'best_day_count': instance.bestDayCount,
      'streak_from': instance.streakFrom,
      'streak_to': instance.streakTo,
      'streak_days': instance.streakDays,
      'longest_completed': instance.longestCompleted.toJson(),
    };

RecapCriticSlide _$RecapCriticSlideFromJson(Map<String, dynamic> json) =>
    RecapCriticSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.critic,
      votes: (json['votes'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      bestRated: (json['best_rated'] as List<dynamic>)
          .map((e) => RecapRelease.fromJson(e as Map<String, dynamic>))
          .toList(),
      voteCount: (json['vote_count'] as num).toInt(),
      voteAverage: (json['vote_average'] as num).toDouble(),
      favoriteCount: (json['favorite_count'] as num).toInt(),
    );

Map<String, dynamic> _$RecapCriticSlideToJson(RecapCriticSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'votes': instance.votes,
      'best_rated': instance.bestRated.map((e) => e.toJson()).toList(),
      'vote_count': instance.voteCount,
      'vote_average': instance.voteAverage,
      'favorite_count': instance.favoriteCount,
    };

RecapCommentsSlide _$RecapCommentsSlideFromJson(Map<String, dynamic> json) =>
    RecapCommentsSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.comments,
      best: RecapComment.fromJson(json['best'] as Map<String, dynamic>),
      likeCount: (json['like_count'] as num).toInt(),
      replyCount: (json['reply_count'] as num).toInt(),
      commentCount: (json['comment_count'] as num).toInt(),
    );

Map<String, dynamic> _$RecapCommentsSlideToJson(RecapCommentsSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'best': instance.best.toJson(),
      'like_count': instance.likeCount,
      'reply_count': instance.replyCount,
      'comment_count': instance.commentCount,
    };

RecapAuthorSlide _$RecapAuthorSlideFromJson(Map<String, dynamic> json) =>
    RecapAuthorSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.author,
      best: RecapArticle.fromJson(json['best'] as Map<String, dynamic>),
      likeCount: (json['like_count'] as num).toInt(),
      postCount: (json['post_count'] as num).toInt(),
      dailyCounts: (json['daily_counts'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      repostCount: (json['repost_count'] as num).toInt(),
      commentCount: (json['comment_count'] as num).toInt(),
    );

Map<String, dynamic> _$RecapAuthorSlideToJson(RecapAuthorSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'best': instance.best.toJson(),
      'like_count': instance.likeCount,
      'post_count': instance.postCount,
      'daily_counts': instance.dailyCounts,
      'repost_count': instance.repostCount,
      'comment_count': instance.commentCount,
    };

RecapChannelsSlide _$RecapChannelsSlideFromJson(Map<String, dynamic> json) =>
    RecapChannelsSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.channels,
      channels: (json['channels'] as List<dynamic>)
          .map((e) => RecapOwnChannel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RecapChannelsSlideToJson(RecapChannelsSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'channels': instance.channels.map((e) => e.toJson()).toList(),
    };

RecapFansSlide _$RecapFansSlideFromJson(Map<String, dynamic> json) =>
    RecapFansSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.fans,
      fans: (json['fans'] as List<dynamic>)
          .map((e) => RecapFan.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RecapFansSlideToJson(RecapFansSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'fans': instance.fans.map((e) => e.toJson()).toList(),
    };

RecapFeedSlide _$RecapFeedSlideFromJson(Map<String, dynamic> json) =>
    RecapFeedSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.feed,
      channels: (json['channels'] as List<dynamic>)
          .map((e) => RecapFeedChannel.fromJson(e as Map<String, dynamic>))
          .toList(),
      likedCount: (json['liked_count'] as num).toInt(),
      hasOwnChannels: json['has_own_channels'] as bool,
    );

Map<String, dynamic> _$RecapFeedSlideToJson(RecapFeedSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'channels': instance.channels.map((e) => e.toJson()).toList(),
      'liked_count': instance.likedCount,
      'has_own_channels': instance.hasOwnChannels,
    };

RecapBadgesSlide _$RecapBadgesSlideFromJson(Map<String, dynamic> json) =>
    RecapBadgesSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.badges,
      total: (json['total'] as num).toInt(),
      badges: (json['badges'] as List<dynamic>)
          .map((e) => RecapBadge.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RecapBadgesSlideToJson(RecapBadgesSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'total': instance.total,
      'badges': instance.badges.map((e) => e.toJson()).toList(),
    };

RecapPercentileSlide _$RecapPercentileSlideFromJson(
  Map<String, dynamic> json,
) => RecapPercentileSlide(
  type:
      $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
      RecapSlideType.percentile,
  percentile: (json['percentile'] as num).toDouble(),
);

Map<String, dynamic> _$RecapPercentileSlideToJson(
  RecapPercentileSlide instance,
) => <String, dynamic>{
  'type': _$RecapSlideTypeEnumMap[instance.type]!,
  'percentile': instance.percentile,
};

RecapSummarySlide _$RecapSummarySlideFromJson(Map<String, dynamic> json) =>
    RecapSummarySlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.summary,
    );

Map<String, dynamic> _$RecapSummarySlideToJson(RecapSummarySlide instance) =>
    <String, dynamic>{'type': _$RecapSlideTypeEnumMap[instance.type]!};

RecapGiftsSlide _$RecapGiftsSlideFromJson(Map<String, dynamic> json) =>
    RecapGiftsSlide(
      type:
          $enumDecodeNullable(_$RecapSlideTypeEnumMap, json['type']) ??
          RecapSlideType.gifts,
      badges: (json['badges'] as List<dynamic>)
          .map((e) => RecapGift.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RecapGiftsSlideToJson(RecapGiftsSlide instance) =>
    <String, dynamic>{
      'type': _$RecapSlideTypeEnumMap[instance.type]!,
      'badges': instance.badges.map((e) => e.toJson()).toList(),
    };
