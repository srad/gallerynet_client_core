// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invitation.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Invitation extends Invitation {
  @override
  final DateTime createdAt;
  @override
  final String? createdBy;
  @override
  final String email;
  @override
  final DateTime expiresAt;
  @override
  final String id;
  @override
  final DateTime? revokedAt;
  @override
  final DateTime? usedAt;

  factory _$Invitation([void Function(InvitationBuilder)? updates]) =>
      (InvitationBuilder()..update(updates))._build();

  _$Invitation._({
    required this.createdAt,
    this.createdBy,
    required this.email,
    required this.expiresAt,
    required this.id,
    this.revokedAt,
    this.usedAt,
  }) : super._();
  @override
  Invitation rebuild(void Function(InvitationBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  InvitationBuilder toBuilder() => InvitationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Invitation &&
        createdAt == other.createdAt &&
        createdBy == other.createdBy &&
        email == other.email &&
        expiresAt == other.expiresAt &&
        id == other.id &&
        revokedAt == other.revokedAt &&
        usedAt == other.usedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, createdBy.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, revokedAt.hashCode);
    _$hash = $jc(_$hash, usedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Invitation')
          ..add('createdAt', createdAt)
          ..add('createdBy', createdBy)
          ..add('email', email)
          ..add('expiresAt', expiresAt)
          ..add('id', id)
          ..add('revokedAt', revokedAt)
          ..add('usedAt', usedAt))
        .toString();
  }
}

class InvitationBuilder implements Builder<Invitation, InvitationBuilder> {
  _$Invitation? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _createdBy;
  String? get createdBy => _$this._createdBy;
  set createdBy(String? createdBy) => _$this._createdBy = createdBy;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  DateTime? _revokedAt;
  DateTime? get revokedAt => _$this._revokedAt;
  set revokedAt(DateTime? revokedAt) => _$this._revokedAt = revokedAt;

  DateTime? _usedAt;
  DateTime? get usedAt => _$this._usedAt;
  set usedAt(DateTime? usedAt) => _$this._usedAt = usedAt;

  InvitationBuilder() {
    Invitation._defaults(this);
  }

  InvitationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _createdBy = $v.createdBy;
      _email = $v.email;
      _expiresAt = $v.expiresAt;
      _id = $v.id;
      _revokedAt = $v.revokedAt;
      _usedAt = $v.usedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Invitation other) {
    _$v = other as _$Invitation;
  }

  @override
  void update(void Function(InvitationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Invitation build() => _build();

  _$Invitation _build() {
    final _$result =
        _$v ??
        _$Invitation._(
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'Invitation',
            'createdAt',
          ),
          createdBy: createdBy,
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'Invitation',
            'email',
          ),
          expiresAt: BuiltValueNullFieldError.checkNotNull(
            expiresAt,
            r'Invitation',
            'expiresAt',
          ),
          id: BuiltValueNullFieldError.checkNotNull(id, r'Invitation', 'id'),
          revokedAt: revokedAt,
          usedAt: usedAt,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
