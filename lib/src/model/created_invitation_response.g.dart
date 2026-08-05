// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'created_invitation_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreatedInvitationResponse extends CreatedInvitationResponse {
  @override
  final String code;
  @override
  final bool emailed;
  @override
  final Invitation invitation;
  @override
  final String link;
  @override
  final String? mailError;

  factory _$CreatedInvitationResponse([
    void Function(CreatedInvitationResponseBuilder)? updates,
  ]) => (CreatedInvitationResponseBuilder()..update(updates))._build();

  _$CreatedInvitationResponse._({
    required this.code,
    required this.emailed,
    required this.invitation,
    required this.link,
    this.mailError,
  }) : super._();
  @override
  CreatedInvitationResponse rebuild(
    void Function(CreatedInvitationResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CreatedInvitationResponseBuilder toBuilder() =>
      CreatedInvitationResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreatedInvitationResponse &&
        code == other.code &&
        emailed == other.emailed &&
        invitation == other.invitation &&
        link == other.link &&
        mailError == other.mailError;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, emailed.hashCode);
    _$hash = $jc(_$hash, invitation.hashCode);
    _$hash = $jc(_$hash, link.hashCode);
    _$hash = $jc(_$hash, mailError.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreatedInvitationResponse')
          ..add('code', code)
          ..add('emailed', emailed)
          ..add('invitation', invitation)
          ..add('link', link)
          ..add('mailError', mailError))
        .toString();
  }
}

class CreatedInvitationResponseBuilder
    implements
        Builder<CreatedInvitationResponse, CreatedInvitationResponseBuilder> {
  _$CreatedInvitationResponse? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  bool? _emailed;
  bool? get emailed => _$this._emailed;
  set emailed(bool? emailed) => _$this._emailed = emailed;

  InvitationBuilder? _invitation;
  InvitationBuilder get invitation =>
      _$this._invitation ??= InvitationBuilder();
  set invitation(InvitationBuilder? invitation) =>
      _$this._invitation = invitation;

  String? _link;
  String? get link => _$this._link;
  set link(String? link) => _$this._link = link;

  String? _mailError;
  String? get mailError => _$this._mailError;
  set mailError(String? mailError) => _$this._mailError = mailError;

  CreatedInvitationResponseBuilder() {
    CreatedInvitationResponse._defaults(this);
  }

  CreatedInvitationResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _emailed = $v.emailed;
      _invitation = $v.invitation.toBuilder();
      _link = $v.link;
      _mailError = $v.mailError;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreatedInvitationResponse other) {
    _$v = other as _$CreatedInvitationResponse;
  }

  @override
  void update(void Function(CreatedInvitationResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreatedInvitationResponse build() => _build();

  _$CreatedInvitationResponse _build() {
    _$CreatedInvitationResponse _$result;
    try {
      _$result =
          _$v ??
          _$CreatedInvitationResponse._(
            code: BuiltValueNullFieldError.checkNotNull(
              code,
              r'CreatedInvitationResponse',
              'code',
            ),
            emailed: BuiltValueNullFieldError.checkNotNull(
              emailed,
              r'CreatedInvitationResponse',
              'emailed',
            ),
            invitation: invitation.build(),
            link: BuiltValueNullFieldError.checkNotNull(
              link,
              r'CreatedInvitationResponse',
              'link',
            ),
            mailError: mailError,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'invitation';
        invitation.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CreatedInvitationResponse',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
