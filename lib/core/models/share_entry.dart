class ShareEntry {
  const ShareEntry({
    required this.id,
    required this.token,
    required this.shareType,
    required this.itemCount,
    required this.createdAt,
    required this.allowDownload,
    this.name,
    this.folderId,
    this.expiresAt,
  });

  final String id;
  final String token;
  final String? name;
  final String shareType;
  final String? folderId;
  final int itemCount;
  final DateTime createdAt;
  final DateTime? expiresAt;
  final bool allowDownload;

  bool get isExpired =>
      expiresAt != null && expiresAt!.isBefore(DateTime.now().toUtc());
  bool get isFolderShare => shareType == 'folder';
  String get displayName =>
      name?.trim().isNotEmpty == true ? name!.trim() : 'Untitled Share';

  factory ShareEntry.fromJson(Map<String, dynamic> json) {
    return ShareEntry(
      id: json['id'] as String? ?? '',
      token: json['token'] as String? ?? '',
      name: json['name'] as String?,
      shareType: json['share_type'] as String? ?? 'selection',
      folderId: json['folder_id'] as String?,
      itemCount: (json['item_count'] as num?)?.toInt() ?? 0,
      createdAt:
          DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      expiresAt: DateTime.tryParse(json['expires_at'] as String? ?? ''),
      allowDownload: json['allow_download'] as bool? ?? false,
    );
  }
}

class CreateShareRequest {
  const CreateShareRequest({
    this.name,
    required this.shareType,
    this.folderId,
    this.mediaIds,
    this.expiresInDays,
    this.allowDownload = false,
  });

  final String? name;
  final String shareType;
  final String? folderId;
  final List<String>? mediaIds;
  final int? expiresInDays;
  final bool allowDownload;

  Map<String, dynamic> toJson() {
    return {
      if (name?.trim().isNotEmpty == true) 'name': name!.trim(),
      'share_type': shareType,
      if (folderId != null) 'folder_id': folderId,
      if (mediaIds != null) 'media_ids': mediaIds,
      if (expiresInDays != null) 'expires_in_days': expiresInDays,
      'allow_download': allowDownload,
    };
  }
}

class UpdateShareRequest {
  const UpdateShareRequest({this.name, this.expiresInDays, this.allowDownload});

  final String? name;
  final int? expiresInDays;
  final bool? allowDownload;

  Map<String, dynamic> toJson() {
    return {
      if (name != null) 'name': name!.trim().isEmpty ? null : name!.trim(),
      if (expiresInDays != null) 'expires_in_days': expiresInDays,
      if (allowDownload != null) 'allow_download': allowDownload,
    };
  }
}
