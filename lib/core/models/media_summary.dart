import 'package:path/path.dart' as p;

class MediaSummary {
  const MediaSummary({
    required this.id,
    required this.filename,
    required this.originalFilename,
    required this.mediaType,
    required this.uploadedAt,
    required this.originalDate,
    required this.sizeBytes,
    required this.isFavorite,
    this.width,
    this.height,
  });

  final String id;
  final String filename;
  final String originalFilename;
  final String mediaType;
  final DateTime uploadedAt;
  final DateTime originalDate;
  final int sizeBytes;
  final bool isFavorite;
  final int? width;
  final int? height;

  bool get isImage => mediaType == 'image';
  bool get isVideo => mediaType == 'video';
  String get displayName =>
      originalFilename.isEmpty ? p.basename(filename) : originalFilename;
  String get thumbnailPath => '${p.withoutExtension(filename)}.jpg';

  MediaSummary copyWith({bool? isFavorite, String? originalFilename}) {
    return MediaSummary(
      id: id,
      filename: filename,
      originalFilename: originalFilename ?? this.originalFilename,
      mediaType: mediaType,
      uploadedAt: uploadedAt,
      originalDate: originalDate,
      sizeBytes: sizeBytes,
      isFavorite: isFavorite ?? this.isFavorite,
      width: width,
      height: height,
    );
  }

  factory MediaSummary.fromJson(Map<String, dynamic> json) {
    return MediaSummary(
      id: json['id'] as String,
      filename: json['filename'] as String,
      originalFilename: json['original_filename'] as String? ?? '',
      mediaType: json['media_type'] as String? ?? 'image',
      uploadedAt:
          DateTime.tryParse(json['uploaded_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      originalDate:
          DateTime.tryParse(json['original_date'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      sizeBytes: (json['size_bytes'] as num?)?.toInt() ?? 0,
      isFavorite: json['is_favorite'] as bool? ?? false,
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
    );
  }
}
