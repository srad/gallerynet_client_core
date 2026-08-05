class MediaViewPreferences {
  const MediaViewPreferences({
    this.tileSize = MediaTileSize.medium,
    this.mediaType = MediaTypeFilter.all,
    this.sortBy = MediaSortField.date,
    this.sortAscending = false,
  });

  static const defaults = MediaViewPreferences();

  final MediaTileSize tileSize;
  final MediaTypeFilter mediaType;
  final MediaSortField sortBy;
  final bool sortAscending;

  MediaViewPreferences copyWith({
    MediaTileSize? tileSize,
    MediaTypeFilter? mediaType,
    MediaSortField? sortBy,
    bool? sortAscending,
  }) {
    return MediaViewPreferences(
      tileSize: tileSize ?? this.tileSize,
      mediaType: mediaType ?? this.mediaType,
      sortBy: sortBy ?? this.sortBy,
      sortAscending: sortAscending ?? this.sortAscending,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tile_size': tileSize.storageValue,
      'media_type': mediaType.storageValue,
      'sort_by': sortBy.storageValue,
      'sort_ascending': sortAscending,
    };
  }

  factory MediaViewPreferences.fromJson(Map<String, dynamic> json) {
    return MediaViewPreferences(
      tileSize: MediaTileSizeX.fromStorageValue(json['tile_size'] as String?),
      mediaType: MediaTypeFilterX.fromStorageValue(
        json['media_type'] as String?,
      ),
      sortBy: MediaSortFieldX.fromStorageValue(json['sort_by'] as String?),
      sortAscending: json['sort_ascending'] as bool? ?? false,
    );
  }
}

enum MediaTileSize { small, medium, large }

extension MediaTileSizeX on MediaTileSize {
  String get storageValue => switch (this) {
    MediaTileSize.small => 'small',
    MediaTileSize.medium => 'medium',
    MediaTileSize.large => 'large',
  };

  static MediaTileSize fromStorageValue(String? value) {
    return switch (value) {
      'small' => MediaTileSize.small,
      'large' => MediaTileSize.large,
      _ => MediaTileSize.medium,
    };
  }
}

enum MediaTypeFilter { all, photos, videos }

extension MediaTypeFilterX on MediaTypeFilter {
  String get storageValue => switch (this) {
    MediaTypeFilter.all => 'all',
    MediaTypeFilter.photos => 'photos',
    MediaTypeFilter.videos => 'videos',
  };

  String? get apiValue => switch (this) {
    MediaTypeFilter.all => null,
    MediaTypeFilter.photos => 'image',
    MediaTypeFilter.videos => 'video',
  };

  static MediaTypeFilter fromStorageValue(String? value) {
    return switch (value) {
      'photos' => MediaTypeFilter.photos,
      'videos' => MediaTypeFilter.videos,
      _ => MediaTypeFilter.all,
    };
  }
}

enum MediaSortField { date, size }

extension MediaSortFieldX on MediaSortField {
  String get storageValue => switch (this) {
    MediaSortField.date => 'date',
    MediaSortField.size => 'size',
  };

  static MediaSortField fromStorageValue(String? value) {
    return switch (value) {
      'size' => MediaSortField.size,
      _ => MediaSortField.date,
    };
  }
}
