part of 'types.dart';

/// Один из 19 слайдов персональных итогов года.
sealed class RecapSlide {
  const RecapSlide();

  RecapSlideType get type;

  factory RecapSlide.fromJson(Map<String, dynamic> json) =>
      switch (json['type']) {
        'intro' => RecapIntroSlide.fromJson(json),
        'episodes' => RecapEpisodesSlide.fromJson(json),
        'top_releases' => RecapTopReleasesSlide.fromJson(json),
        'genres' => RecapGenresSlide.fromJson(json),
        'dubs' => RecapDubsSlide.fromJson(json),
        'months' => RecapMonthsSlide.fromJson(json),
        'calendar' => RecapCalendarSlide.fromJson(json),
        'hours' => RecapHoursSlide.fromJson(json),
        'records' => RecapRecordsSlide.fromJson(json),
        'critic' => RecapCriticSlide.fromJson(json),
        'comments' => RecapCommentsSlide.fromJson(json),
        'author' => RecapAuthorSlide.fromJson(json),
        'channels' => RecapChannelsSlide.fromJson(json),
        'fans' => RecapFansSlide.fromJson(json),
        'feed' => RecapFeedSlide.fromJson(json),
        'badges' => RecapBadgesSlide.fromJson(json),
        'percentile' => RecapPercentileSlide.fromJson(json),
        'summary' => RecapSummarySlide.fromJson(json),
        'gifts' => RecapGiftsSlide.fromJson(json),
        final value => throw FormatException(
          'Unknown recap slide type: $value',
        ),
      };

  Map<String, dynamic> toJson();
}
