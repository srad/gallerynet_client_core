// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invitations_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$InvitationsResponse extends InvitationsResponse {
  @override
  final BuiltList<Invitation> invitations;

  factory _$InvitationsResponse([
    void Function(InvitationsResponseBuilder)? updates,
  ]) => (InvitationsResponseBuilder()..update(updates))._build();

  _$InvitationsResponse._({required this.invitations}) : super._();
  @override
  InvitationsResponse rebuild(
    void Function(InvitationsResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  InvitationsResponseBuilder toBuilder() =>
      InvitationsResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InvitationsResponse && invitations == other.invitations;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, invitations.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'InvitationsResponse',
    )..add('invitations', invitations)).toString();
  }
}

class InvitationsResponseBuilder
    implements Builder<InvitationsResponse, InvitationsResponseBuilder> {
  _$InvitationsResponse? _$v;

  ListBuilder<Invitation>? _invitations;
  ListBuilder<Invitation> get invitations =>
      _$this._invitations ??= ListBuilder<Invitation>();
  set invitations(ListBuilder<Invitation>? invitations) =>
      _$this._invitations = invitations;

  InvitationsResponseBuilder() {
    InvitationsResponse._defaults(this);
  }

  InvitationsResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _invitations = $v.invitations.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InvitationsResponse other) {
    _$v = other as _$InvitationsResponse;
  }

  @override
  void update(void Function(InvitationsResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InvitationsResponse build() => _build();

  _$InvitationsResponse _build() {
    _$InvitationsResponse _$result;
    try {
      _$result =
          _$v ?? _$InvitationsResponse._(invitations: invitations.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'invitations';
        invitations.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'InvitationsResponse',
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
