import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/models/person_models.dart';

/// A server row is only ever as trustworthy as its narrowest field, so every
/// factory here defaults rather than throws. These tests pin both halves: the
/// populated shape, and what an absent or wrongly-typed field falls back to.
void main() {
  Map<String, dynamic> mediaJson(String id) => {
    'id': id,
    'filename': 'ab/cd/$id.jpg',
    'original_filename': 'IMG_1.jpg',
    'media_type': 'image',
    'size_bytes': 10,
  };

  group('FaceEntry', () {
    test('reads every field from a populated row', () {
      final face = FaceEntry.fromJson({
        'id': 'f1',
        'media_id': 'm1',
        'box_x1': 1,
        'box_y1': 2,
        'box_x2': 3,
        'box_y2': 4,
        'cluster_id': 7,
        'person_id': 'p1',
        'exemplar_source': 'manual',
      });

      expect(face.id, 'f1');
      expect(face.mediaId, 'm1');
      expect([face.boxX1, face.boxY1, face.boxX2, face.boxY2], [1, 2, 3, 4]);
      expect(face.clusterId, 7);
      expect(face.personId, 'p1');
      expect(face.exemplarSource, 'manual');
    });

    test('defaults ids to empty and box coordinates to zero when absent', () {
      final face = FaceEntry.fromJson(const {});

      expect(face.id, '');
      expect(face.mediaId, '');
      expect([face.boxX1, face.boxY1, face.boxX2, face.boxY2], [0, 0, 0, 0]);
      expect(face.clusterId, isNull);
      expect(face.personId, isNull);
      expect(face.exemplarSource, isNull);
    });

    test('truncates a floating-point box coordinate to int', () {
      final face = FaceEntry.fromJson(const {
        'box_x1': 12.9,
        'cluster_id': 3.7,
      });

      expect(face.boxX1, 12);
      expect(face.clusterId, 3);
    });
  });

  group('PersonEntry', () {
    test('reads every field from a populated row', () {
      final person = PersonEntry.fromJson({
        'id': 'p1',
        'name': 'Ada',
        'is_hidden': true,
        'face_count': 12,
        'confirmed_face_count': 5,
        'representative_face_id': 'f9',
      });

      expect(person.id, 'p1');
      expect(person.name, 'Ada');
      expect(person.isHidden, isTrue);
      expect(person.faceCount, 12);
      expect(person.confirmedFaceCount, 5);
      expect(person.representativeFaceId, 'f9');
    });

    test('defaults to visible with zero counts when fields are absent', () {
      final person = PersonEntry.fromJson(const {});

      expect(person.isHidden, isFalse);
      expect(person.faceCount, 0);
      expect(person.confirmedFaceCount, 0);
      expect(person.representativeFaceId, isNull);
    });

    test('displayName falls back for an empty or whitespace-only name', () {
      expect(
        PersonEntry.fromJson(const {'name': ''}).displayName,
        'Unnamed Person',
      );
      expect(
        PersonEntry.fromJson(const {'name': '   '}).displayName,
        'Unnamed Person',
      );
      expect(PersonEntry.fromJson(const {'name': 'Ada'}).displayName, 'Ada');
    });

    test('displayName keeps surrounding whitespace of a real name', () {
      // Only the emptiness check trims; the returned name is not normalised.
      expect(
        PersonEntry.fromJson(const {'name': ' Ada '}).displayName,
        ' Ada ',
      );
    });
  });

  group('PersonWithFace', () {
    test('parses the three-element tuple shape', () {
      final parsed = PersonWithFace.fromJson([
        {'id': 'p1', 'name': 'Ada'},
        {'id': 'f1', 'media_id': 'm1'},
        mediaJson('m1'),
      ]);

      expect(parsed.person.id, 'p1');
      expect(parsed.face!.id, 'f1');
      expect(parsed.media!.id, 'm1');
    });

    test('leaves face and media null when the tuple is short', () {
      final parsed = PersonWithFace.fromJson([
        {'id': 'p1'},
      ]);

      expect(parsed.person.id, 'p1');
      expect(parsed.face, isNull);
      expect(parsed.media, isNull);
    });

    test('leaves face null when the slot holds a non-map', () {
      final parsed = PersonWithFace.fromJson([
        {'id': 'p1'},
        'not-a-map',
        'also-not-a-map',
      ]);

      expect(parsed.face, isNull);
      expect(parsed.media, isNull);
    });

    test('parses the bare-map shape as a person with no face', () {
      final parsed = PersonWithFace.fromJson({'id': 'p1', 'name': 'Ada'});

      expect(parsed.person.name, 'Ada');
      expect(parsed.face, isNull);
    });

    test('yields an empty person for an entirely unexpected payload', () {
      final parsed = PersonWithFace.fromJson(42);

      expect(parsed.person.id, '');
      expect(parsed.face, isNull);
    });

    test('accepts a Map with non-string keys by stringifying them', () {
      // Values decoded from some transports arrive as Map<dynamic, dynamic>.
      final parsed = PersonWithFace.fromJson(<dynamic, dynamic>{
        'id': 'p1',
        'name': 'Ada',
      });

      expect(parsed.person.id, 'p1');
      expect(parsed.person.name, 'Ada');
    });

    test(
      'an empty tuple still yields an empty person rather than throwing',
      () {
        final parsed = PersonWithFace.fromJson(const []);

        expect(parsed.person.id, '');
      },
    );
  });

  group('FaceWithMedia', () {
    test('parses the tuple shape', () {
      final parsed = FaceWithMedia.fromJson([
        {'id': 'f1', 'media_id': 'm1'},
        mediaJson('m1'),
      ]);

      expect(parsed.face.id, 'f1');
      expect(parsed.media.id, 'm1');
    });

    test('parses the keyed-map shape', () {
      final parsed = FaceWithMedia.fromJson({
        'face': {'id': 'f1'},
        'media': mediaJson('m1'),
      });

      expect(parsed.face.id, 'f1');
      expect(parsed.media.id, 'm1');
    });
  });

  group('FaceStats', () {
    test('reads every counter and the phase', () {
      final stats = FaceStats.fromJson(const {
        'total_faces': 10,
        'total_people': 4,
        'named_people': 3,
        'hidden_people': 1,
        'unassigned_faces': 2,
        'ungrouped_faces': 5,
        'total_media': 8,
        'scanned_media': 4,
        'phase': 'clustering',
      });

      expect(stats.totalFaces, 10);
      expect(stats.totalPeople, 4);
      expect(stats.namedPeople, 3);
      expect(stats.hiddenPeople, 1);
      expect(stats.unassignedFaces, 2);
      expect(stats.ungroupedFaces, 5);
      expect(stats.phase, 'clustering');
      expect(stats.scanFraction, 0.5);
    });

    test('defaults the phase to idle and every counter to zero', () {
      final stats = FaceStats.fromJson(const {});

      expect(stats.phase, 'idle');
      expect(stats.totalFaces, 0);
      expect(stats.scanFraction, 0);
    });

    test('scanFraction is zero rather than NaN when nothing is scannable', () {
      // The guard exists because 0/0 would otherwise poison a progress bar.
      expect(FaceStats.fromJson(const {'total_media': 0}).scanFraction, 0);
    });

    test('scanFraction clamps above one when scanned exceeds total', () {
      final stats = FaceStats.fromJson(const {
        'total_media': 4,
        'scanned_media': 9,
      });

      expect(stats.scanFraction, 1);
    });
  });

  group('MergeSuggestion', () {
    test('reads both sides and the similarity', () {
      final suggestion = MergeSuggestion.fromJson(const {
        'person_a_id': 'a',
        'person_a_name': 'Ada',
        'person_b_id': 'b',
        'person_b_name': 'Grace',
        'similarity': 0.87,
        'person_a_face_id': 'fa',
        'person_b_face_id': 'fb',
      });

      expect(suggestion.personAId, 'a');
      expect(suggestion.personBName, 'Grace');
      expect(suggestion.similarity, closeTo(0.87, 1e-9));
      expect(suggestion.personAFaceId, 'fa');
      expect(suggestion.personBFaceId, 'fb');
    });

    test('defaults similarity to zero and face ids to null', () {
      final suggestion = MergeSuggestion.fromJson(const {});

      expect(suggestion.similarity, 0);
      expect(suggestion.personAFaceId, isNull);
    });

    test('widens an integer similarity to double', () {
      expect(MergeSuggestion.fromJson(const {'similarity': 1}).similarity, 1.0);
    });
  });

  group('FaceMergeSuggestion', () {
    test('reads every field', () {
      final suggestion = FaceMergeSuggestion.fromJson(const {
        'id': 's1',
        'face_id_a': 'fa',
        'face_id_b': 'fb',
        'person_id_a': 'pa',
        'person_id_b': 'pb',
        'score': 0.5,
        'reason': 'knn',
        'created_at': '2026-08-05T00:00:00Z',
      });

      expect(suggestion.id, 's1');
      expect(suggestion.faceIdA, 'fa');
      expect(suggestion.faceIdB, 'fb');
      expect(suggestion.personIdA, 'pa');
      expect(suggestion.personIdB, 'pb');
      expect(suggestion.score, closeTo(0.5, 1e-9));
      expect(suggestion.reason, 'knn');
      expect(suggestion.createdAt, '2026-08-05T00:00:00Z');
    });

    test('defaults strings to empty, score to zero, person ids to null', () {
      final suggestion = FaceMergeSuggestion.fromJson(const {});

      expect(suggestion.id, '');
      expect(suggestion.reason, '');
      expect(suggestion.createdAt, '');
      expect(suggestion.score, 0);
      expect(suggestion.personIdA, isNull);
      expect(suggestion.personIdB, isNull);
    });
  });
}
