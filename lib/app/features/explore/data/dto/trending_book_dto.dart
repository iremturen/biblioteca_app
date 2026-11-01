import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/utils/json_values.dart';
import '../../../../common/utils/open_library_ids.dart';
import '../../../../common/utils/open_library_cover_url.dart';

part 'trending_book_dto.freezed.dart';
part 'trending_book_dto.g.dart';

String _trendingTitle(Object? value) {
  if (value is String && value.isNotEmpty) return value;
  return AppStrings.exploreUntitledBook;
}

/// Keşif verisinin dış kaynaktaki biçimini temsil eder.
@freezed
abstract class TrendingBookDto with _$TrendingBookDto {
  const TrendingBookDto._();

  const factory TrendingBookDto({
    @JsonKey(fromJson: stringOrEmpty) @Default('') String key,
    @JsonKey(fromJson: _trendingTitle)
    @Default(AppStrings.exploreUntitledBook)
    String title,
    @JsonKey(name: 'author_name', fromJson: stringList)
    @Default([])
    List<String> authorNames,
    @JsonKey(name: 'author_key', fromJson: stringList)
    @Default([])
    List<String> authorKeys,
    @JsonKey(name: 'cover_i', fromJson: intOrNull) int? coverId,
    @JsonKey(name: 'first_publish_year', fromJson: intOrNull)
    int? firstPublishYear,
  }) = _TrendingBookDto;

  factory TrendingBookDto.fromJson(Map<String, dynamic> json) =>
      _$TrendingBookDtoFromJson(json);

  BookSummary toEntity() {
    final id = OpenLibraryIds.withoutPrefix(key, OpenLibraryIds.workPrefix);
    return BookSummary(
      workId: id,
      title: title,
      authorNames: authorNames,
      authorKeys: authorKeys,
      coverUrl: OpenLibraryCoverUrl.fromCoverId(coverId),
      firstPublishYear: firstPublishYear,
    );
  }
}
