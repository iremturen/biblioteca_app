// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'explore_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExploreState {

 ExploreStatus get status; TrendingPeriod get trendingPeriod; String? get errorMessage; List<BookSummary> get trendingBooks; String get searchQuery; bool get searchHasFocus; bool get searchHasText; ExploreSearchStatus get searchStatus; String? get searchErrorMessage; List<BookSummary> get searchBooks; int get searchPage; int get totalSearchResults; bool get isLoadingMore; bool get hasReachedSearchEnd; bool get loadMoreError; ExploreCategoryBooksStatus get categoryBooksStatus; List<BookSummary> get categoryBooks; String? get categoryBooksErrorMessage; int get categoryNextOffset; bool get isLoadingMoreCategoryBooks; bool get hasReachedCategoryBooksEnd; bool get categoryBooksLoadMoreError; String get categorySearchQuery;
/// Create a copy of ExploreState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExploreStateCopyWith<ExploreState> get copyWith => _$ExploreStateCopyWithImpl<ExploreState>(this as ExploreState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExploreState&&(identical(other.status, status) || other.status == status)&&(identical(other.trendingPeriod, trendingPeriod) || other.trendingPeriod == trendingPeriod)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other.trendingBooks, trendingBooks)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.searchHasFocus, searchHasFocus) || other.searchHasFocus == searchHasFocus)&&(identical(other.searchHasText, searchHasText) || other.searchHasText == searchHasText)&&(identical(other.searchStatus, searchStatus) || other.searchStatus == searchStatus)&&(identical(other.searchErrorMessage, searchErrorMessage) || other.searchErrorMessage == searchErrorMessage)&&const DeepCollectionEquality().equals(other.searchBooks, searchBooks)&&(identical(other.searchPage, searchPage) || other.searchPage == searchPage)&&(identical(other.totalSearchResults, totalSearchResults) || other.totalSearchResults == totalSearchResults)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.hasReachedSearchEnd, hasReachedSearchEnd) || other.hasReachedSearchEnd == hasReachedSearchEnd)&&(identical(other.loadMoreError, loadMoreError) || other.loadMoreError == loadMoreError)&&(identical(other.categoryBooksStatus, categoryBooksStatus) || other.categoryBooksStatus == categoryBooksStatus)&&const DeepCollectionEquality().equals(other.categoryBooks, categoryBooks)&&(identical(other.categoryBooksErrorMessage, categoryBooksErrorMessage) || other.categoryBooksErrorMessage == categoryBooksErrorMessage)&&(identical(other.categoryNextOffset, categoryNextOffset) || other.categoryNextOffset == categoryNextOffset)&&(identical(other.isLoadingMoreCategoryBooks, isLoadingMoreCategoryBooks) || other.isLoadingMoreCategoryBooks == isLoadingMoreCategoryBooks)&&(identical(other.hasReachedCategoryBooksEnd, hasReachedCategoryBooksEnd) || other.hasReachedCategoryBooksEnd == hasReachedCategoryBooksEnd)&&(identical(other.categoryBooksLoadMoreError, categoryBooksLoadMoreError) || other.categoryBooksLoadMoreError == categoryBooksLoadMoreError)&&(identical(other.categorySearchQuery, categorySearchQuery) || other.categorySearchQuery == categorySearchQuery));
}


@override
int get hashCode => Object.hashAll([runtimeType,status,trendingPeriod,errorMessage,const DeepCollectionEquality().hash(trendingBooks),searchQuery,searchHasFocus,searchHasText,searchStatus,searchErrorMessage,const DeepCollectionEquality().hash(searchBooks),searchPage,totalSearchResults,isLoadingMore,hasReachedSearchEnd,loadMoreError,categoryBooksStatus,const DeepCollectionEquality().hash(categoryBooks),categoryBooksErrorMessage,categoryNextOffset,isLoadingMoreCategoryBooks,hasReachedCategoryBooksEnd,categoryBooksLoadMoreError,categorySearchQuery]);

@override
String toString() {
  return 'ExploreState(status: $status, trendingPeriod: $trendingPeriod, errorMessage: $errorMessage, trendingBooks: $trendingBooks, searchQuery: $searchQuery, searchHasFocus: $searchHasFocus, searchHasText: $searchHasText, searchStatus: $searchStatus, searchErrorMessage: $searchErrorMessage, searchBooks: $searchBooks, searchPage: $searchPage, totalSearchResults: $totalSearchResults, isLoadingMore: $isLoadingMore, hasReachedSearchEnd: $hasReachedSearchEnd, loadMoreError: $loadMoreError, categoryBooksStatus: $categoryBooksStatus, categoryBooks: $categoryBooks, categoryBooksErrorMessage: $categoryBooksErrorMessage, categoryNextOffset: $categoryNextOffset, isLoadingMoreCategoryBooks: $isLoadingMoreCategoryBooks, hasReachedCategoryBooksEnd: $hasReachedCategoryBooksEnd, categoryBooksLoadMoreError: $categoryBooksLoadMoreError, categorySearchQuery: $categorySearchQuery)';
}


}

/// @nodoc
abstract mixin class $ExploreStateCopyWith<$Res>  {
  factory $ExploreStateCopyWith(ExploreState value, $Res Function(ExploreState) _then) = _$ExploreStateCopyWithImpl;
@useResult
$Res call({
 ExploreStatus status, TrendingPeriod trendingPeriod, String? errorMessage, List<BookSummary> trendingBooks, String searchQuery, bool searchHasFocus, bool searchHasText, ExploreSearchStatus searchStatus, String? searchErrorMessage, List<BookSummary> searchBooks, int searchPage, int totalSearchResults, bool isLoadingMore, bool hasReachedSearchEnd, bool loadMoreError, ExploreCategoryBooksStatus categoryBooksStatus, List<BookSummary> categoryBooks, String? categoryBooksErrorMessage, int categoryNextOffset, bool isLoadingMoreCategoryBooks, bool hasReachedCategoryBooksEnd, bool categoryBooksLoadMoreError, String categorySearchQuery
});




}
/// @nodoc
class _$ExploreStateCopyWithImpl<$Res>
    implements $ExploreStateCopyWith<$Res> {
  _$ExploreStateCopyWithImpl(this._self, this._then);

  final ExploreState _self;
  final $Res Function(ExploreState) _then;

/// Create a copy of ExploreState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? trendingPeriod = null,Object? errorMessage = freezed,Object? trendingBooks = null,Object? searchQuery = null,Object? searchHasFocus = null,Object? searchHasText = null,Object? searchStatus = null,Object? searchErrorMessage = freezed,Object? searchBooks = null,Object? searchPage = null,Object? totalSearchResults = null,Object? isLoadingMore = null,Object? hasReachedSearchEnd = null,Object? loadMoreError = null,Object? categoryBooksStatus = null,Object? categoryBooks = null,Object? categoryBooksErrorMessage = freezed,Object? categoryNextOffset = null,Object? isLoadingMoreCategoryBooks = null,Object? hasReachedCategoryBooksEnd = null,Object? categoryBooksLoadMoreError = null,Object? categorySearchQuery = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExploreStatus,trendingPeriod: null == trendingPeriod ? _self.trendingPeriod : trendingPeriod // ignore: cast_nullable_to_non_nullable
as TrendingPeriod,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,trendingBooks: null == trendingBooks ? _self.trendingBooks : trendingBooks // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,searchHasFocus: null == searchHasFocus ? _self.searchHasFocus : searchHasFocus // ignore: cast_nullable_to_non_nullable
as bool,searchHasText: null == searchHasText ? _self.searchHasText : searchHasText // ignore: cast_nullable_to_non_nullable
as bool,searchStatus: null == searchStatus ? _self.searchStatus : searchStatus // ignore: cast_nullable_to_non_nullable
as ExploreSearchStatus,searchErrorMessage: freezed == searchErrorMessage ? _self.searchErrorMessage : searchErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,searchBooks: null == searchBooks ? _self.searchBooks : searchBooks // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,searchPage: null == searchPage ? _self.searchPage : searchPage // ignore: cast_nullable_to_non_nullable
as int,totalSearchResults: null == totalSearchResults ? _self.totalSearchResults : totalSearchResults // ignore: cast_nullable_to_non_nullable
as int,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,hasReachedSearchEnd: null == hasReachedSearchEnd ? _self.hasReachedSearchEnd : hasReachedSearchEnd // ignore: cast_nullable_to_non_nullable
as bool,loadMoreError: null == loadMoreError ? _self.loadMoreError : loadMoreError // ignore: cast_nullable_to_non_nullable
as bool,categoryBooksStatus: null == categoryBooksStatus ? _self.categoryBooksStatus : categoryBooksStatus // ignore: cast_nullable_to_non_nullable
as ExploreCategoryBooksStatus,categoryBooks: null == categoryBooks ? _self.categoryBooks : categoryBooks // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,categoryBooksErrorMessage: freezed == categoryBooksErrorMessage ? _self.categoryBooksErrorMessage : categoryBooksErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,categoryNextOffset: null == categoryNextOffset ? _self.categoryNextOffset : categoryNextOffset // ignore: cast_nullable_to_non_nullable
as int,isLoadingMoreCategoryBooks: null == isLoadingMoreCategoryBooks ? _self.isLoadingMoreCategoryBooks : isLoadingMoreCategoryBooks // ignore: cast_nullable_to_non_nullable
as bool,hasReachedCategoryBooksEnd: null == hasReachedCategoryBooksEnd ? _self.hasReachedCategoryBooksEnd : hasReachedCategoryBooksEnd // ignore: cast_nullable_to_non_nullable
as bool,categoryBooksLoadMoreError: null == categoryBooksLoadMoreError ? _self.categoryBooksLoadMoreError : categoryBooksLoadMoreError // ignore: cast_nullable_to_non_nullable
as bool,categorySearchQuery: null == categorySearchQuery ? _self.categorySearchQuery : categorySearchQuery // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ExploreState].
extension ExploreStatePatterns on ExploreState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExploreState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExploreState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExploreState value)  $default,){
final _that = this;
switch (_that) {
case _ExploreState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExploreState value)?  $default,){
final _that = this;
switch (_that) {
case _ExploreState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ExploreStatus status,  TrendingPeriod trendingPeriod,  String? errorMessage,  List<BookSummary> trendingBooks,  String searchQuery,  bool searchHasFocus,  bool searchHasText,  ExploreSearchStatus searchStatus,  String? searchErrorMessage,  List<BookSummary> searchBooks,  int searchPage,  int totalSearchResults,  bool isLoadingMore,  bool hasReachedSearchEnd,  bool loadMoreError,  ExploreCategoryBooksStatus categoryBooksStatus,  List<BookSummary> categoryBooks,  String? categoryBooksErrorMessage,  int categoryNextOffset,  bool isLoadingMoreCategoryBooks,  bool hasReachedCategoryBooksEnd,  bool categoryBooksLoadMoreError,  String categorySearchQuery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExploreState() when $default != null:
return $default(_that.status,_that.trendingPeriod,_that.errorMessage,_that.trendingBooks,_that.searchQuery,_that.searchHasFocus,_that.searchHasText,_that.searchStatus,_that.searchErrorMessage,_that.searchBooks,_that.searchPage,_that.totalSearchResults,_that.isLoadingMore,_that.hasReachedSearchEnd,_that.loadMoreError,_that.categoryBooksStatus,_that.categoryBooks,_that.categoryBooksErrorMessage,_that.categoryNextOffset,_that.isLoadingMoreCategoryBooks,_that.hasReachedCategoryBooksEnd,_that.categoryBooksLoadMoreError,_that.categorySearchQuery);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ExploreStatus status,  TrendingPeriod trendingPeriod,  String? errorMessage,  List<BookSummary> trendingBooks,  String searchQuery,  bool searchHasFocus,  bool searchHasText,  ExploreSearchStatus searchStatus,  String? searchErrorMessage,  List<BookSummary> searchBooks,  int searchPage,  int totalSearchResults,  bool isLoadingMore,  bool hasReachedSearchEnd,  bool loadMoreError,  ExploreCategoryBooksStatus categoryBooksStatus,  List<BookSummary> categoryBooks,  String? categoryBooksErrorMessage,  int categoryNextOffset,  bool isLoadingMoreCategoryBooks,  bool hasReachedCategoryBooksEnd,  bool categoryBooksLoadMoreError,  String categorySearchQuery)  $default,) {final _that = this;
switch (_that) {
case _ExploreState():
return $default(_that.status,_that.trendingPeriod,_that.errorMessage,_that.trendingBooks,_that.searchQuery,_that.searchHasFocus,_that.searchHasText,_that.searchStatus,_that.searchErrorMessage,_that.searchBooks,_that.searchPage,_that.totalSearchResults,_that.isLoadingMore,_that.hasReachedSearchEnd,_that.loadMoreError,_that.categoryBooksStatus,_that.categoryBooks,_that.categoryBooksErrorMessage,_that.categoryNextOffset,_that.isLoadingMoreCategoryBooks,_that.hasReachedCategoryBooksEnd,_that.categoryBooksLoadMoreError,_that.categorySearchQuery);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ExploreStatus status,  TrendingPeriod trendingPeriod,  String? errorMessage,  List<BookSummary> trendingBooks,  String searchQuery,  bool searchHasFocus,  bool searchHasText,  ExploreSearchStatus searchStatus,  String? searchErrorMessage,  List<BookSummary> searchBooks,  int searchPage,  int totalSearchResults,  bool isLoadingMore,  bool hasReachedSearchEnd,  bool loadMoreError,  ExploreCategoryBooksStatus categoryBooksStatus,  List<BookSummary> categoryBooks,  String? categoryBooksErrorMessage,  int categoryNextOffset,  bool isLoadingMoreCategoryBooks,  bool hasReachedCategoryBooksEnd,  bool categoryBooksLoadMoreError,  String categorySearchQuery)?  $default,) {final _that = this;
switch (_that) {
case _ExploreState() when $default != null:
return $default(_that.status,_that.trendingPeriod,_that.errorMessage,_that.trendingBooks,_that.searchQuery,_that.searchHasFocus,_that.searchHasText,_that.searchStatus,_that.searchErrorMessage,_that.searchBooks,_that.searchPage,_that.totalSearchResults,_that.isLoadingMore,_that.hasReachedSearchEnd,_that.loadMoreError,_that.categoryBooksStatus,_that.categoryBooks,_that.categoryBooksErrorMessage,_that.categoryNextOffset,_that.isLoadingMoreCategoryBooks,_that.hasReachedCategoryBooksEnd,_that.categoryBooksLoadMoreError,_that.categorySearchQuery);case _:
  return null;

}
}

}

/// @nodoc


class _ExploreState implements ExploreState {
  const _ExploreState({this.status = ExploreStatus.initial, this.trendingPeriod = TrendingPeriod.trend, this.errorMessage, final  List<BookSummary> trendingBooks = const [], this.searchQuery = '', this.searchHasFocus = false, this.searchHasText = false, this.searchStatus = ExploreSearchStatus.idle, this.searchErrorMessage, final  List<BookSummary> searchBooks = const [], this.searchPage = ExploreSearchConfig.initialPage, this.totalSearchResults = ExploreSearchConfig.emptyTotalCount, this.isLoadingMore = false, this.hasReachedSearchEnd = false, this.loadMoreError = false, this.categoryBooksStatus = ExploreCategoryBooksStatus.initial, final  List<BookSummary> categoryBooks = const [], this.categoryBooksErrorMessage, this.categoryNextOffset = 0, this.isLoadingMoreCategoryBooks = false, this.hasReachedCategoryBooksEnd = false, this.categoryBooksLoadMoreError = false, this.categorySearchQuery = ''}): _trendingBooks = trendingBooks,_searchBooks = searchBooks,_categoryBooks = categoryBooks;
  

@override@JsonKey() final  ExploreStatus status;
@override@JsonKey() final  TrendingPeriod trendingPeriod;
@override final  String? errorMessage;
 final  List<BookSummary> _trendingBooks;
@override@JsonKey() List<BookSummary> get trendingBooks {
  if (_trendingBooks is EqualUnmodifiableListView) return _trendingBooks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trendingBooks);
}

@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  bool searchHasFocus;
@override@JsonKey() final  bool searchHasText;
@override@JsonKey() final  ExploreSearchStatus searchStatus;
@override final  String? searchErrorMessage;
 final  List<BookSummary> _searchBooks;
@override@JsonKey() List<BookSummary> get searchBooks {
  if (_searchBooks is EqualUnmodifiableListView) return _searchBooks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchBooks);
}

@override@JsonKey() final  int searchPage;
@override@JsonKey() final  int totalSearchResults;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool hasReachedSearchEnd;
@override@JsonKey() final  bool loadMoreError;
@override@JsonKey() final  ExploreCategoryBooksStatus categoryBooksStatus;
 final  List<BookSummary> _categoryBooks;
@override@JsonKey() List<BookSummary> get categoryBooks {
  if (_categoryBooks is EqualUnmodifiableListView) return _categoryBooks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categoryBooks);
}

@override final  String? categoryBooksErrorMessage;
@override@JsonKey() final  int categoryNextOffset;
@override@JsonKey() final  bool isLoadingMoreCategoryBooks;
@override@JsonKey() final  bool hasReachedCategoryBooksEnd;
@override@JsonKey() final  bool categoryBooksLoadMoreError;
@override@JsonKey() final  String categorySearchQuery;

/// Create a copy of ExploreState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExploreStateCopyWith<_ExploreState> get copyWith => __$ExploreStateCopyWithImpl<_ExploreState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExploreState&&(identical(other.status, status) || other.status == status)&&(identical(other.trendingPeriod, trendingPeriod) || other.trendingPeriod == trendingPeriod)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other._trendingBooks, _trendingBooks)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.searchHasFocus, searchHasFocus) || other.searchHasFocus == searchHasFocus)&&(identical(other.searchHasText, searchHasText) || other.searchHasText == searchHasText)&&(identical(other.searchStatus, searchStatus) || other.searchStatus == searchStatus)&&(identical(other.searchErrorMessage, searchErrorMessage) || other.searchErrorMessage == searchErrorMessage)&&const DeepCollectionEquality().equals(other._searchBooks, _searchBooks)&&(identical(other.searchPage, searchPage) || other.searchPage == searchPage)&&(identical(other.totalSearchResults, totalSearchResults) || other.totalSearchResults == totalSearchResults)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.hasReachedSearchEnd, hasReachedSearchEnd) || other.hasReachedSearchEnd == hasReachedSearchEnd)&&(identical(other.loadMoreError, loadMoreError) || other.loadMoreError == loadMoreError)&&(identical(other.categoryBooksStatus, categoryBooksStatus) || other.categoryBooksStatus == categoryBooksStatus)&&const DeepCollectionEquality().equals(other._categoryBooks, _categoryBooks)&&(identical(other.categoryBooksErrorMessage, categoryBooksErrorMessage) || other.categoryBooksErrorMessage == categoryBooksErrorMessage)&&(identical(other.categoryNextOffset, categoryNextOffset) || other.categoryNextOffset == categoryNextOffset)&&(identical(other.isLoadingMoreCategoryBooks, isLoadingMoreCategoryBooks) || other.isLoadingMoreCategoryBooks == isLoadingMoreCategoryBooks)&&(identical(other.hasReachedCategoryBooksEnd, hasReachedCategoryBooksEnd) || other.hasReachedCategoryBooksEnd == hasReachedCategoryBooksEnd)&&(identical(other.categoryBooksLoadMoreError, categoryBooksLoadMoreError) || other.categoryBooksLoadMoreError == categoryBooksLoadMoreError)&&(identical(other.categorySearchQuery, categorySearchQuery) || other.categorySearchQuery == categorySearchQuery));
}


@override
int get hashCode => Object.hashAll([runtimeType,status,trendingPeriod,errorMessage,const DeepCollectionEquality().hash(_trendingBooks),searchQuery,searchHasFocus,searchHasText,searchStatus,searchErrorMessage,const DeepCollectionEquality().hash(_searchBooks),searchPage,totalSearchResults,isLoadingMore,hasReachedSearchEnd,loadMoreError,categoryBooksStatus,const DeepCollectionEquality().hash(_categoryBooks),categoryBooksErrorMessage,categoryNextOffset,isLoadingMoreCategoryBooks,hasReachedCategoryBooksEnd,categoryBooksLoadMoreError,categorySearchQuery]);

@override
String toString() {
  return 'ExploreState(status: $status, trendingPeriod: $trendingPeriod, errorMessage: $errorMessage, trendingBooks: $trendingBooks, searchQuery: $searchQuery, searchHasFocus: $searchHasFocus, searchHasText: $searchHasText, searchStatus: $searchStatus, searchErrorMessage: $searchErrorMessage, searchBooks: $searchBooks, searchPage: $searchPage, totalSearchResults: $totalSearchResults, isLoadingMore: $isLoadingMore, hasReachedSearchEnd: $hasReachedSearchEnd, loadMoreError: $loadMoreError, categoryBooksStatus: $categoryBooksStatus, categoryBooks: $categoryBooks, categoryBooksErrorMessage: $categoryBooksErrorMessage, categoryNextOffset: $categoryNextOffset, isLoadingMoreCategoryBooks: $isLoadingMoreCategoryBooks, hasReachedCategoryBooksEnd: $hasReachedCategoryBooksEnd, categoryBooksLoadMoreError: $categoryBooksLoadMoreError, categorySearchQuery: $categorySearchQuery)';
}


}

/// @nodoc
abstract mixin class _$ExploreStateCopyWith<$Res> implements $ExploreStateCopyWith<$Res> {
  factory _$ExploreStateCopyWith(_ExploreState value, $Res Function(_ExploreState) _then) = __$ExploreStateCopyWithImpl;
@override @useResult
$Res call({
 ExploreStatus status, TrendingPeriod trendingPeriod, String? errorMessage, List<BookSummary> trendingBooks, String searchQuery, bool searchHasFocus, bool searchHasText, ExploreSearchStatus searchStatus, String? searchErrorMessage, List<BookSummary> searchBooks, int searchPage, int totalSearchResults, bool isLoadingMore, bool hasReachedSearchEnd, bool loadMoreError, ExploreCategoryBooksStatus categoryBooksStatus, List<BookSummary> categoryBooks, String? categoryBooksErrorMessage, int categoryNextOffset, bool isLoadingMoreCategoryBooks, bool hasReachedCategoryBooksEnd, bool categoryBooksLoadMoreError, String categorySearchQuery
});




}
/// @nodoc
class __$ExploreStateCopyWithImpl<$Res>
    implements _$ExploreStateCopyWith<$Res> {
  __$ExploreStateCopyWithImpl(this._self, this._then);

  final _ExploreState _self;
  final $Res Function(_ExploreState) _then;

/// Create a copy of ExploreState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? trendingPeriod = null,Object? errorMessage = freezed,Object? trendingBooks = null,Object? searchQuery = null,Object? searchHasFocus = null,Object? searchHasText = null,Object? searchStatus = null,Object? searchErrorMessage = freezed,Object? searchBooks = null,Object? searchPage = null,Object? totalSearchResults = null,Object? isLoadingMore = null,Object? hasReachedSearchEnd = null,Object? loadMoreError = null,Object? categoryBooksStatus = null,Object? categoryBooks = null,Object? categoryBooksErrorMessage = freezed,Object? categoryNextOffset = null,Object? isLoadingMoreCategoryBooks = null,Object? hasReachedCategoryBooksEnd = null,Object? categoryBooksLoadMoreError = null,Object? categorySearchQuery = null,}) {
  return _then(_ExploreState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExploreStatus,trendingPeriod: null == trendingPeriod ? _self.trendingPeriod : trendingPeriod // ignore: cast_nullable_to_non_nullable
as TrendingPeriod,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,trendingBooks: null == trendingBooks ? _self._trendingBooks : trendingBooks // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,searchHasFocus: null == searchHasFocus ? _self.searchHasFocus : searchHasFocus // ignore: cast_nullable_to_non_nullable
as bool,searchHasText: null == searchHasText ? _self.searchHasText : searchHasText // ignore: cast_nullable_to_non_nullable
as bool,searchStatus: null == searchStatus ? _self.searchStatus : searchStatus // ignore: cast_nullable_to_non_nullable
as ExploreSearchStatus,searchErrorMessage: freezed == searchErrorMessage ? _self.searchErrorMessage : searchErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,searchBooks: null == searchBooks ? _self._searchBooks : searchBooks // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,searchPage: null == searchPage ? _self.searchPage : searchPage // ignore: cast_nullable_to_non_nullable
as int,totalSearchResults: null == totalSearchResults ? _self.totalSearchResults : totalSearchResults // ignore: cast_nullable_to_non_nullable
as int,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,hasReachedSearchEnd: null == hasReachedSearchEnd ? _self.hasReachedSearchEnd : hasReachedSearchEnd // ignore: cast_nullable_to_non_nullable
as bool,loadMoreError: null == loadMoreError ? _self.loadMoreError : loadMoreError // ignore: cast_nullable_to_non_nullable
as bool,categoryBooksStatus: null == categoryBooksStatus ? _self.categoryBooksStatus : categoryBooksStatus // ignore: cast_nullable_to_non_nullable
as ExploreCategoryBooksStatus,categoryBooks: null == categoryBooks ? _self._categoryBooks : categoryBooks // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,categoryBooksErrorMessage: freezed == categoryBooksErrorMessage ? _self.categoryBooksErrorMessage : categoryBooksErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,categoryNextOffset: null == categoryNextOffset ? _self.categoryNextOffset : categoryNextOffset // ignore: cast_nullable_to_non_nullable
as int,isLoadingMoreCategoryBooks: null == isLoadingMoreCategoryBooks ? _self.isLoadingMoreCategoryBooks : isLoadingMoreCategoryBooks // ignore: cast_nullable_to_non_nullable
as bool,hasReachedCategoryBooksEnd: null == hasReachedCategoryBooksEnd ? _self.hasReachedCategoryBooksEnd : hasReachedCategoryBooksEnd // ignore: cast_nullable_to_non_nullable
as bool,categoryBooksLoadMoreError: null == categoryBooksLoadMoreError ? _self.categoryBooksLoadMoreError : categoryBooksLoadMoreError // ignore: cast_nullable_to_non_nullable
as bool,categorySearchQuery: null == categorySearchQuery ? _self.categorySearchQuery : categorySearchQuery // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
