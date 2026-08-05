import '../../../core/models/media_view_preferences.dart';

class MediaFeedRequest {
  const MediaFeedRequest({
    this.folderId,
    this.favoritesOnly = false,
    this.mediaType = MediaTypeFilter.all,
    this.sortBy = MediaSortField.date,
    this.sortAscending = false,
    this.page = 1,
    this.limit = 120,
  });

  final String? folderId;
  final bool favoritesOnly;
  final MediaTypeFilter mediaType;
  final MediaSortField sortBy;
  final bool sortAscending;
  final int page;
  final int limit;

  @override
  bool operator ==(Object other) {
    return other is MediaFeedRequest &&
        other.folderId == folderId &&
        other.favoritesOnly == favoritesOnly &&
        other.mediaType == mediaType &&
        other.sortBy == sortBy &&
        other.sortAscending == sortAscending &&
        other.page == page &&
        other.limit == limit;
  }

  @override
  int get hashCode => Object.hash(
    folderId,
    favoritesOnly,
    mediaType,
    sortBy,
    sortAscending,
    page,
    limit,
  );
}
