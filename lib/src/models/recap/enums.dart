import 'package:json_annotation/json_annotation.dart';

/// Тип слайда персональных итогов года.
enum RecapSlideType {
  @JsonValue('intro')
  intro('intro', 'Intro'),
  @JsonValue('episodes')
  episodes('episodes', 'Episodes'),
  @JsonValue('top_releases')
  topReleases('top_releases', 'TopReleases'),
  @JsonValue('genres')
  genres('genres', 'Genres'),
  @JsonValue('dubs')
  dubs('dubs', 'Dubs'),
  @JsonValue('months')
  months('months', 'Months'),
  @JsonValue('calendar')
  calendar('calendar', 'Calendar'),
  @JsonValue('hours')
  hours('hours', 'Hours'),
  @JsonValue('records')
  records('records', 'Records'),
  @JsonValue('critic')
  critic('critic', 'Critic'),
  @JsonValue('comments')
  comments('comments', 'Comments'),
  @JsonValue('author')
  author('author', 'Author'),
  @JsonValue('channels')
  channels('channels', 'Channels'),
  @JsonValue('fans')
  fans('fans', 'Fans'),
  @JsonValue('feed')
  feed('feed', 'Feed'),
  @JsonValue('badges')
  badges('badges', 'Badges'),
  @JsonValue('percentile')
  percentile('percentile', 'Percentile'),
  @JsonValue('summary')
  summary('summary', 'Summary'),
  @JsonValue('gifts')
  gifts('gifts', 'Gifts');

  const RecapSlideType(this.value, this.codeName);
  final String value;
  final String codeName;
}
