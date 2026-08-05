import 'media_summary.dart';

class FaceEntry {
  const FaceEntry({
    required this.id,
    required this.mediaId,
    required this.boxX1,
    required this.boxY1,
    required this.boxX2,
    required this.boxY2,
    this.clusterId,
    this.personId,
    this.exemplarSource,
  });

  final String id;
  final String mediaId;
  final int boxX1;
  final int boxY1;
  final int boxX2;
  final int boxY2;
  final int? clusterId;
  final String? personId;
  final String? exemplarSource;

  factory FaceEntry.fromJson(Map<String, dynamic> json) {
    return FaceEntry(
      id: json['id'] as String? ?? '',
      mediaId: json['media_id'] as String? ?? '',
      boxX1: (json['box_x1'] as num?)?.toInt() ?? 0,
      boxY1: (json['box_y1'] as num?)?.toInt() ?? 0,
      boxX2: (json['box_x2'] as num?)?.toInt() ?? 0,
      boxY2: (json['box_y2'] as num?)?.toInt() ?? 0,
      clusterId: (json['cluster_id'] as num?)?.toInt(),
      personId: json['person_id'] as String?,
      exemplarSource: json['exemplar_source'] as String?,
    );
  }
}

class PersonEntry {
  const PersonEntry({
    required this.id,
    required this.name,
    required this.isHidden,
    required this.faceCount,
    required this.confirmedFaceCount,
    this.representativeFaceId,
  });

  final String id;
  final String name;
  final bool isHidden;
  final int faceCount;
  final int confirmedFaceCount;
  final String? representativeFaceId;

  String get displayName => name.trim().isEmpty ? 'Unnamed Person' : name;

  factory PersonEntry.fromJson(Map<String, dynamic> json) {
    return PersonEntry(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      isHidden: json['is_hidden'] as bool? ?? false,
      faceCount: (json['face_count'] as num?)?.toInt() ?? 0,
      confirmedFaceCount: (json['confirmed_face_count'] as num?)?.toInt() ?? 0,
      representativeFaceId: json['representative_face_id'] as String?,
    );
  }
}

class PersonWithFace {
  const PersonWithFace({required this.person, this.face, this.media});

  final PersonEntry person;
  final FaceEntry? face;
  final MediaSummary? media;

  factory PersonWithFace.fromJson(Object? raw) {
    if (raw is List) {
      return PersonWithFace(
        person: PersonEntry.fromJson(_mapAt(raw, 0)),
        face: raw.length > 1 && raw[1] is Map
            ? FaceEntry.fromJson(_castMap(raw[1]))
            : null,
        media: raw.length > 2 && raw[2] is Map
            ? MediaSummary.fromJson(_castMap(raw[2]))
            : null,
      );
    }
    return PersonWithFace(person: PersonEntry.fromJson(_castMap(raw)));
  }
}

class FaceWithMedia {
  const FaceWithMedia({required this.face, required this.media});

  final FaceEntry face;
  final MediaSummary media;

  factory FaceWithMedia.fromJson(Object? raw) {
    if (raw is List) {
      return FaceWithMedia(
        face: FaceEntry.fromJson(_mapAt(raw, 0)),
        media: MediaSummary.fromJson(_mapAt(raw, 1)),
      );
    }
    final map = _castMap(raw);
    return FaceWithMedia(
      face: FaceEntry.fromJson(_castMap(map['face'])),
      media: MediaSummary.fromJson(_castMap(map['media'])),
    );
  }
}

class FaceStats {
  const FaceStats({
    required this.totalFaces,
    required this.totalPeople,
    required this.namedPeople,
    required this.hiddenPeople,
    required this.unassignedFaces,
    required this.ungroupedFaces,
    required this.totalMedia,
    required this.scannedMedia,
    required this.phase,
  });

  final int totalFaces;
  final int totalPeople;
  final int namedPeople;
  final int hiddenPeople;
  final int unassignedFaces;
  final int ungroupedFaces;
  final int totalMedia;
  final int scannedMedia;
  final String phase;

  double get scanFraction =>
      totalMedia <= 0 ? 0 : (scannedMedia / totalMedia).clamp(0, 1);

  factory FaceStats.fromJson(Map<String, dynamic> json) {
    return FaceStats(
      totalFaces: (json['total_faces'] as num?)?.toInt() ?? 0,
      totalPeople: (json['total_people'] as num?)?.toInt() ?? 0,
      namedPeople: (json['named_people'] as num?)?.toInt() ?? 0,
      hiddenPeople: (json['hidden_people'] as num?)?.toInt() ?? 0,
      unassignedFaces: (json['unassigned_faces'] as num?)?.toInt() ?? 0,
      ungroupedFaces: (json['ungrouped_faces'] as num?)?.toInt() ?? 0,
      totalMedia: (json['total_media'] as num?)?.toInt() ?? 0,
      scannedMedia: (json['scanned_media'] as num?)?.toInt() ?? 0,
      phase: json['phase'] as String? ?? 'idle',
    );
  }
}

class MergeSuggestion {
  const MergeSuggestion({
    required this.personAId,
    required this.personAName,
    required this.personBId,
    required this.personBName,
    required this.similarity,
    this.personAFaceId,
    this.personBFaceId,
  });

  final String personAId;
  final String personAName;
  final String personBId;
  final String personBName;
  final double similarity;
  final String? personAFaceId;
  final String? personBFaceId;

  factory MergeSuggestion.fromJson(Map<String, dynamic> json) {
    return MergeSuggestion(
      personAId: json['person_a_id'] as String? ?? '',
      personAName: json['person_a_name'] as String? ?? '',
      personBId: json['person_b_id'] as String? ?? '',
      personBName: json['person_b_name'] as String? ?? '',
      similarity: (json['similarity'] as num?)?.toDouble() ?? 0,
      personAFaceId: json['person_a_face_id'] as String?,
      personBFaceId: json['person_b_face_id'] as String?,
    );
  }
}

class FaceMergeSuggestion {
  const FaceMergeSuggestion({
    required this.id,
    required this.faceIdA,
    required this.faceIdB,
    this.personIdA,
    this.personIdB,
    required this.score,
    required this.reason,
    required this.createdAt,
  });

  final String id;
  final String faceIdA;
  final String faceIdB;
  final String? personIdA;
  final String? personIdB;
  final double score;
  final String reason;
  final String createdAt;

  factory FaceMergeSuggestion.fromJson(Map<String, dynamic> json) {
    return FaceMergeSuggestion(
      id: json['id'] as String? ?? '',
      faceIdA: json['face_id_a'] as String? ?? '',
      faceIdB: json['face_id_b'] as String? ?? '',
      personIdA: json['person_id_a'] as String?,
      personIdB: json['person_id_b'] as String?,
      score: (json['score'] as num?)?.toDouble() ?? 0,
      reason: json['reason'] as String? ?? '',
      createdAt: json['created_at'] as String? ?? '',
    );
  }
}

Map<String, dynamic> _mapAt(List<dynamic> list, int index) {
  if (index >= list.length) {
    return const {};
  }
  return _castMap(list[index]);
}

Map<String, dynamic> _castMap(Object? raw) {
  if (raw is Map<String, dynamic>) {
    return raw;
  }
  if (raw is Map) {
    return raw.map((key, value) => MapEntry(key.toString(), value));
  }
  return const {};
}
