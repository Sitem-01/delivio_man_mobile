// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profits_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProfitsResponse _$ProfitsResponseFromJson(Map<String, dynamic> json) {
  return _ProfitsResponse.fromJson(json);
}

/// @nodoc
mixin _$ProfitsResponse {
  bool get status => throw _privateConstructorUsedError;
  List<ProfitItem> get data => throw _privateConstructorUsedError;
  ProfitsMeta get meta => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfitsResponseCopyWith<ProfitsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfitsResponseCopyWith<$Res> {
  factory $ProfitsResponseCopyWith(
          ProfitsResponse value, $Res Function(ProfitsResponse) then) =
      _$ProfitsResponseCopyWithImpl<$Res, ProfitsResponse>;
  @useResult
  $Res call({bool status, List<ProfitItem> data, ProfitsMeta meta});

  $ProfitsMetaCopyWith<$Res> get meta;
}

/// @nodoc
class _$ProfitsResponseCopyWithImpl<$Res, $Val extends ProfitsResponse>
    implements $ProfitsResponseCopyWith<$Res> {
  _$ProfitsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? data = null,
    Object? meta = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<ProfitItem>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as ProfitsMeta,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProfitsMetaCopyWith<$Res> get meta {
    return $ProfitsMetaCopyWith<$Res>(_value.meta, (value) {
      return _then(_value.copyWith(meta: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProfitsResponseImplCopyWith<$Res>
    implements $ProfitsResponseCopyWith<$Res> {
  factory _$$ProfitsResponseImplCopyWith(_$ProfitsResponseImpl value,
          $Res Function(_$ProfitsResponseImpl) then) =
      __$$ProfitsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, List<ProfitItem> data, ProfitsMeta meta});

  @override
  $ProfitsMetaCopyWith<$Res> get meta;
}

/// @nodoc
class __$$ProfitsResponseImplCopyWithImpl<$Res>
    extends _$ProfitsResponseCopyWithImpl<$Res, _$ProfitsResponseImpl>
    implements _$$ProfitsResponseImplCopyWith<$Res> {
  __$$ProfitsResponseImplCopyWithImpl(
      _$ProfitsResponseImpl _value, $Res Function(_$ProfitsResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? data = null,
    Object? meta = null,
  }) {
    return _then(_$ProfitsResponseImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<ProfitItem>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as ProfitsMeta,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProfitsResponseImpl implements _ProfitsResponse {
  _$ProfitsResponseImpl(
      {required this.status,
      required final List<ProfitItem> data,
      required this.meta})
      : _data = data;

  factory _$ProfitsResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfitsResponseImplFromJson(json);

  @override
  final bool status;
  final List<ProfitItem> _data;
  @override
  List<ProfitItem> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final ProfitsMeta meta;

  @override
  String toString() {
    return 'ProfitsResponse(status: $status, data: $data, meta: $meta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfitsResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.meta, meta) || other.meta == meta));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, status, const DeepCollectionEquality().hash(_data), meta);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfitsResponseImplCopyWith<_$ProfitsResponseImpl> get copyWith =>
      __$$ProfitsResponseImplCopyWithImpl<_$ProfitsResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfitsResponseImplToJson(
      this,
    );
  }
}

abstract class _ProfitsResponse implements ProfitsResponse {
  factory _ProfitsResponse(
      {required final bool status,
      required final List<ProfitItem> data,
      required final ProfitsMeta meta}) = _$ProfitsResponseImpl;

  factory _ProfitsResponse.fromJson(Map<String, dynamic> json) =
      _$ProfitsResponseImpl.fromJson;

  @override
  bool get status;
  @override
  List<ProfitItem> get data;
  @override
  ProfitsMeta get meta;
  @override
  @JsonKey(ignore: true)
  _$$ProfitsResponseImplCopyWith<_$ProfitsResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProfitItem _$ProfitItemFromJson(Map<String, dynamic> json) {
  return _ProfitItem.fromJson(json);
}

/// @nodoc
mixin _$ProfitItem {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'restaurant_id')
  int get restaurantId => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_id')
  int get orderId => throw _privateConstructorUsedError;
  @JsonKey(name: 'deliveryMan_id')
  int get deliveryManId => throw _privateConstructorUsedError;
  double get profit => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfitItemCopyWith<ProfitItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfitItemCopyWith<$Res> {
  factory $ProfitItemCopyWith(
          ProfitItem value, $Res Function(ProfitItem) then) =
      _$ProfitItemCopyWithImpl<$Res, ProfitItem>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'restaurant_id') int restaurantId,
      @JsonKey(name: 'order_id') int orderId,
      @JsonKey(name: 'deliveryMan_id') int deliveryManId,
      double profit,
      String createdAt});
}

/// @nodoc
class _$ProfitItemCopyWithImpl<$Res, $Val extends ProfitItem>
    implements $ProfitItemCopyWith<$Res> {
  _$ProfitItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? restaurantId = null,
    Object? orderId = null,
    Object? deliveryManId = null,
    Object? profit = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      restaurantId: null == restaurantId
          ? _value.restaurantId
          : restaurantId // ignore: cast_nullable_to_non_nullable
              as int,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int,
      deliveryManId: null == deliveryManId
          ? _value.deliveryManId
          : deliveryManId // ignore: cast_nullable_to_non_nullable
              as int,
      profit: null == profit
          ? _value.profit
          : profit // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfitItemImplCopyWith<$Res>
    implements $ProfitItemCopyWith<$Res> {
  factory _$$ProfitItemImplCopyWith(
          _$ProfitItemImpl value, $Res Function(_$ProfitItemImpl) then) =
      __$$ProfitItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'restaurant_id') int restaurantId,
      @JsonKey(name: 'order_id') int orderId,
      @JsonKey(name: 'deliveryMan_id') int deliveryManId,
      double profit,
      String createdAt});
}

/// @nodoc
class __$$ProfitItemImplCopyWithImpl<$Res>
    extends _$ProfitItemCopyWithImpl<$Res, _$ProfitItemImpl>
    implements _$$ProfitItemImplCopyWith<$Res> {
  __$$ProfitItemImplCopyWithImpl(
      _$ProfitItemImpl _value, $Res Function(_$ProfitItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? restaurantId = null,
    Object? orderId = null,
    Object? deliveryManId = null,
    Object? profit = null,
    Object? createdAt = null,
  }) {
    return _then(_$ProfitItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      restaurantId: null == restaurantId
          ? _value.restaurantId
          : restaurantId // ignore: cast_nullable_to_non_nullable
              as int,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int,
      deliveryManId: null == deliveryManId
          ? _value.deliveryManId
          : deliveryManId // ignore: cast_nullable_to_non_nullable
              as int,
      profit: null == profit
          ? _value.profit
          : profit // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProfitItemImpl implements _ProfitItem {
  _$ProfitItemImpl(
      {required this.id,
      @JsonKey(name: 'restaurant_id') required this.restaurantId,
      @JsonKey(name: 'order_id') required this.orderId,
      @JsonKey(name: 'deliveryMan_id') required this.deliveryManId,
      required this.profit,
      required this.createdAt});

  factory _$ProfitItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfitItemImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'restaurant_id')
  final int restaurantId;
  @override
  @JsonKey(name: 'order_id')
  final int orderId;
  @override
  @JsonKey(name: 'deliveryMan_id')
  final int deliveryManId;
  @override
  final double profit;
  @override
  final String createdAt;

  @override
  String toString() {
    return 'ProfitItem(id: $id, restaurantId: $restaurantId, orderId: $orderId, deliveryManId: $deliveryManId, profit: $profit, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfitItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.restaurantId, restaurantId) ||
                other.restaurantId == restaurantId) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.deliveryManId, deliveryManId) ||
                other.deliveryManId == deliveryManId) &&
            (identical(other.profit, profit) || other.profit == profit) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, restaurantId, orderId, deliveryManId, profit, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfitItemImplCopyWith<_$ProfitItemImpl> get copyWith =>
      __$$ProfitItemImplCopyWithImpl<_$ProfitItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfitItemImplToJson(
      this,
    );
  }
}

abstract class _ProfitItem implements ProfitItem {
  factory _ProfitItem(
      {required final int id,
      @JsonKey(name: 'restaurant_id') required final int restaurantId,
      @JsonKey(name: 'order_id') required final int orderId,
      @JsonKey(name: 'deliveryMan_id') required final int deliveryManId,
      required final double profit,
      required final String createdAt}) = _$ProfitItemImpl;

  factory _ProfitItem.fromJson(Map<String, dynamic> json) =
      _$ProfitItemImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'restaurant_id')
  int get restaurantId;
  @override
  @JsonKey(name: 'order_id')
  int get orderId;
  @override
  @JsonKey(name: 'deliveryMan_id')
  int get deliveryManId;
  @override
  double get profit;
  @override
  String get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$ProfitItemImplCopyWith<_$ProfitItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProfitsMeta _$ProfitsMetaFromJson(Map<String, dynamic> json) {
  return _ProfitsMeta.fromJson(json);
}

/// @nodoc
mixin _$ProfitsMeta {
  String get message => throw _privateConstructorUsedError;
  int get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfitsMetaCopyWith<ProfitsMeta> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfitsMetaCopyWith<$Res> {
  factory $ProfitsMetaCopyWith(
          ProfitsMeta value, $Res Function(ProfitsMeta) then) =
      _$ProfitsMetaCopyWithImpl<$Res, ProfitsMeta>;
  @useResult
  $Res call({String message, int code});
}

/// @nodoc
class _$ProfitsMetaCopyWithImpl<$Res, $Val extends ProfitsMeta>
    implements $ProfitsMetaCopyWith<$Res> {
  _$ProfitsMetaCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? code = null,
  }) {
    return _then(_value.copyWith(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfitsMetaImplCopyWith<$Res>
    implements $ProfitsMetaCopyWith<$Res> {
  factory _$$ProfitsMetaImplCopyWith(
          _$ProfitsMetaImpl value, $Res Function(_$ProfitsMetaImpl) then) =
      __$$ProfitsMetaImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, int code});
}

/// @nodoc
class __$$ProfitsMetaImplCopyWithImpl<$Res>
    extends _$ProfitsMetaCopyWithImpl<$Res, _$ProfitsMetaImpl>
    implements _$$ProfitsMetaImplCopyWith<$Res> {
  __$$ProfitsMetaImplCopyWithImpl(
      _$ProfitsMetaImpl _value, $Res Function(_$ProfitsMetaImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? code = null,
  }) {
    return _then(_$ProfitsMetaImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProfitsMetaImpl implements _ProfitsMeta {
  _$ProfitsMetaImpl({required this.message, required this.code});

  factory _$ProfitsMetaImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfitsMetaImplFromJson(json);

  @override
  final String message;
  @override
  final int code;

  @override
  String toString() {
    return 'ProfitsMeta(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfitsMetaImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfitsMetaImplCopyWith<_$ProfitsMetaImpl> get copyWith =>
      __$$ProfitsMetaImplCopyWithImpl<_$ProfitsMetaImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfitsMetaImplToJson(
      this,
    );
  }
}

abstract class _ProfitsMeta implements ProfitsMeta {
  factory _ProfitsMeta(
      {required final String message,
      required final int code}) = _$ProfitsMetaImpl;

  factory _ProfitsMeta.fromJson(Map<String, dynamic> json) =
      _$ProfitsMetaImpl.fromJson;

  @override
  String get message;
  @override
  int get code;
  @override
  @JsonKey(ignore: true)
  _$$ProfitsMetaImplCopyWith<_$ProfitsMetaImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
