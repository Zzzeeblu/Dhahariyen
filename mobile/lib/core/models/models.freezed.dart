// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModel {

@JsonKey(name: 'user_id') int get userId; String get nama; String get username; String get role;@JsonKey(name: 'no_hp') String get noHp;@JsonKey(name: 'is_active', fromJson: _toBool) bool get isActive;
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModelCopyWith<UserModel> get copyWith => _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.username, username) || other.username == username)&&(identical(other.role, role) || other.role == role)&&(identical(other.noHp, noHp) || other.noHp == noHp)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,nama,username,role,noHp,isActive);

@override
String toString() {
  return 'UserModel(userId: $userId, nama: $nama, username: $username, role: $role, noHp: $noHp, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res>  {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) = _$UserModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'user_id') int userId, String nama, String username, String role,@JsonKey(name: 'no_hp') String noHp,@JsonKey(name: 'is_active', fromJson: _toBool) bool isActive
});




}
/// @nodoc
class _$UserModelCopyWithImpl<$Res>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? nama = null,Object? username = null,Object? role = null,Object? noHp = null,Object? isActive = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,noHp: null == noHp ? _self.noHp : noHp // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModel value)  $default,){
final _that = this;
switch (_that) {
case _UserModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'user_id')  int userId,  String nama,  String username,  String role, @JsonKey(name: 'no_hp')  String noHp, @JsonKey(name: 'is_active', fromJson: _toBool)  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.userId,_that.nama,_that.username,_that.role,_that.noHp,_that.isActive);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'user_id')  int userId,  String nama,  String username,  String role, @JsonKey(name: 'no_hp')  String noHp, @JsonKey(name: 'is_active', fromJson: _toBool)  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _UserModel():
return $default(_that.userId,_that.nama,_that.username,_that.role,_that.noHp,_that.isActive);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'user_id')  int userId,  String nama,  String username,  String role, @JsonKey(name: 'no_hp')  String noHp, @JsonKey(name: 'is_active', fromJson: _toBool)  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.userId,_that.nama,_that.username,_that.role,_that.noHp,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModel implements UserModel {
  const _UserModel({@JsonKey(name: 'user_id') required this.userId, required this.nama, required this.username, required this.role, @JsonKey(name: 'no_hp') required this.noHp, @JsonKey(name: 'is_active', fromJson: _toBool) this.isActive = true});
  factory _UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

@override@JsonKey(name: 'user_id') final  int userId;
@override final  String nama;
@override final  String username;
@override final  String role;
@override@JsonKey(name: 'no_hp') final  String noHp;
@override@JsonKey(name: 'is_active', fromJson: _toBool) final  bool isActive;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModelCopyWith<_UserModel> get copyWith => __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.username, username) || other.username == username)&&(identical(other.role, role) || other.role == role)&&(identical(other.noHp, noHp) || other.noHp == noHp)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,nama,username,role,noHp,isActive);

@override
String toString() {
  return 'UserModel(userId: $userId, nama: $nama, username: $username, role: $role, noHp: $noHp, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res> implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(_UserModel value, $Res Function(_UserModel) _then) = __$UserModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'user_id') int userId, String nama, String username, String role,@JsonKey(name: 'no_hp') String noHp,@JsonKey(name: 'is_active', fromJson: _toBool) bool isActive
});




}
/// @nodoc
class __$UserModelCopyWithImpl<$Res>
    implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? nama = null,Object? username = null,Object? role = null,Object? noHp = null,Object? isActive = null,}) {
  return _then(_UserModel(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,noHp: null == noHp ? _self.noHp : noHp // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WarungModel {

 int get id;@JsonKey(name: 'nama_warung') String get namaWarung;@JsonKey(name: 'nama_pemilik') String get namaPemilik; String? get alamat;@JsonKey(name: 'no_hp') String get noHp;@JsonKey(name: 'is_open', fromJson: _toBool) bool get isOpen;@JsonKey(name: 'qris_image_url') String? get qrisImageUrl;@JsonKey(name: 'qris_pengantaran_image_url') String? get qrisPengantaranImageUrl;@JsonKey(name: 'menerima_antar', fromJson: _toBool) bool get menerimaAntar;@JsonKey(name: 'biaya_antar_flat', fromJson: _toDouble) double get biayaAntarFlat;
/// Create a copy of WarungModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WarungModelCopyWith<WarungModel> get copyWith => _$WarungModelCopyWithImpl<WarungModel>(this as WarungModel, _$identity);

  /// Serializes this WarungModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WarungModel&&(identical(other.id, id) || other.id == id)&&(identical(other.namaWarung, namaWarung) || other.namaWarung == namaWarung)&&(identical(other.namaPemilik, namaPemilik) || other.namaPemilik == namaPemilik)&&(identical(other.alamat, alamat) || other.alamat == alamat)&&(identical(other.noHp, noHp) || other.noHp == noHp)&&(identical(other.isOpen, isOpen) || other.isOpen == isOpen)&&(identical(other.qrisImageUrl, qrisImageUrl) || other.qrisImageUrl == qrisImageUrl)&&(identical(other.qrisPengantaranImageUrl, qrisPengantaranImageUrl) || other.qrisPengantaranImageUrl == qrisPengantaranImageUrl)&&(identical(other.menerimaAntar, menerimaAntar) || other.menerimaAntar == menerimaAntar)&&(identical(other.biayaAntarFlat, biayaAntarFlat) || other.biayaAntarFlat == biayaAntarFlat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,namaWarung,namaPemilik,alamat,noHp,isOpen,qrisImageUrl,qrisPengantaranImageUrl,menerimaAntar,biayaAntarFlat);

@override
String toString() {
  return 'WarungModel(id: $id, namaWarung: $namaWarung, namaPemilik: $namaPemilik, alamat: $alamat, noHp: $noHp, isOpen: $isOpen, qrisImageUrl: $qrisImageUrl, qrisPengantaranImageUrl: $qrisPengantaranImageUrl, menerimaAntar: $menerimaAntar, biayaAntarFlat: $biayaAntarFlat)';
}


}

/// @nodoc
abstract mixin class $WarungModelCopyWith<$Res>  {
  factory $WarungModelCopyWith(WarungModel value, $Res Function(WarungModel) _then) = _$WarungModelCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'nama_warung') String namaWarung,@JsonKey(name: 'nama_pemilik') String namaPemilik, String? alamat,@JsonKey(name: 'no_hp') String noHp,@JsonKey(name: 'is_open', fromJson: _toBool) bool isOpen,@JsonKey(name: 'qris_image_url') String? qrisImageUrl,@JsonKey(name: 'qris_pengantaran_image_url') String? qrisPengantaranImageUrl,@JsonKey(name: 'menerima_antar', fromJson: _toBool) bool menerimaAntar,@JsonKey(name: 'biaya_antar_flat', fromJson: _toDouble) double biayaAntarFlat
});




}
/// @nodoc
class _$WarungModelCopyWithImpl<$Res>
    implements $WarungModelCopyWith<$Res> {
  _$WarungModelCopyWithImpl(this._self, this._then);

  final WarungModel _self;
  final $Res Function(WarungModel) _then;

/// Create a copy of WarungModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? namaWarung = null,Object? namaPemilik = null,Object? alamat = freezed,Object? noHp = null,Object? isOpen = null,Object? qrisImageUrl = freezed,Object? qrisPengantaranImageUrl = freezed,Object? menerimaAntar = null,Object? biayaAntarFlat = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,namaWarung: null == namaWarung ? _self.namaWarung : namaWarung // ignore: cast_nullable_to_non_nullable
as String,namaPemilik: null == namaPemilik ? _self.namaPemilik : namaPemilik // ignore: cast_nullable_to_non_nullable
as String,alamat: freezed == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String?,noHp: null == noHp ? _self.noHp : noHp // ignore: cast_nullable_to_non_nullable
as String,isOpen: null == isOpen ? _self.isOpen : isOpen // ignore: cast_nullable_to_non_nullable
as bool,qrisImageUrl: freezed == qrisImageUrl ? _self.qrisImageUrl : qrisImageUrl // ignore: cast_nullable_to_non_nullable
as String?,qrisPengantaranImageUrl: freezed == qrisPengantaranImageUrl ? _self.qrisPengantaranImageUrl : qrisPengantaranImageUrl // ignore: cast_nullable_to_non_nullable
as String?,menerimaAntar: null == menerimaAntar ? _self.menerimaAntar : menerimaAntar // ignore: cast_nullable_to_non_nullable
as bool,biayaAntarFlat: null == biayaAntarFlat ? _self.biayaAntarFlat : biayaAntarFlat // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [WarungModel].
extension WarungModelPatterns on WarungModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WarungModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WarungModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WarungModel value)  $default,){
final _that = this;
switch (_that) {
case _WarungModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WarungModel value)?  $default,){
final _that = this;
switch (_that) {
case _WarungModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'nama_warung')  String namaWarung, @JsonKey(name: 'nama_pemilik')  String namaPemilik,  String? alamat, @JsonKey(name: 'no_hp')  String noHp, @JsonKey(name: 'is_open', fromJson: _toBool)  bool isOpen, @JsonKey(name: 'qris_image_url')  String? qrisImageUrl, @JsonKey(name: 'qris_pengantaran_image_url')  String? qrisPengantaranImageUrl, @JsonKey(name: 'menerima_antar', fromJson: _toBool)  bool menerimaAntar, @JsonKey(name: 'biaya_antar_flat', fromJson: _toDouble)  double biayaAntarFlat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WarungModel() when $default != null:
return $default(_that.id,_that.namaWarung,_that.namaPemilik,_that.alamat,_that.noHp,_that.isOpen,_that.qrisImageUrl,_that.qrisPengantaranImageUrl,_that.menerimaAntar,_that.biayaAntarFlat);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'nama_warung')  String namaWarung, @JsonKey(name: 'nama_pemilik')  String namaPemilik,  String? alamat, @JsonKey(name: 'no_hp')  String noHp, @JsonKey(name: 'is_open', fromJson: _toBool)  bool isOpen, @JsonKey(name: 'qris_image_url')  String? qrisImageUrl, @JsonKey(name: 'qris_pengantaran_image_url')  String? qrisPengantaranImageUrl, @JsonKey(name: 'menerima_antar', fromJson: _toBool)  bool menerimaAntar, @JsonKey(name: 'biaya_antar_flat', fromJson: _toDouble)  double biayaAntarFlat)  $default,) {final _that = this;
switch (_that) {
case _WarungModel():
return $default(_that.id,_that.namaWarung,_that.namaPemilik,_that.alamat,_that.noHp,_that.isOpen,_that.qrisImageUrl,_that.qrisPengantaranImageUrl,_that.menerimaAntar,_that.biayaAntarFlat);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'nama_warung')  String namaWarung, @JsonKey(name: 'nama_pemilik')  String namaPemilik,  String? alamat, @JsonKey(name: 'no_hp')  String noHp, @JsonKey(name: 'is_open', fromJson: _toBool)  bool isOpen, @JsonKey(name: 'qris_image_url')  String? qrisImageUrl, @JsonKey(name: 'qris_pengantaran_image_url')  String? qrisPengantaranImageUrl, @JsonKey(name: 'menerima_antar', fromJson: _toBool)  bool menerimaAntar, @JsonKey(name: 'biaya_antar_flat', fromJson: _toDouble)  double biayaAntarFlat)?  $default,) {final _that = this;
switch (_that) {
case _WarungModel() when $default != null:
return $default(_that.id,_that.namaWarung,_that.namaPemilik,_that.alamat,_that.noHp,_that.isOpen,_that.qrisImageUrl,_that.qrisPengantaranImageUrl,_that.menerimaAntar,_that.biayaAntarFlat);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WarungModel implements WarungModel {
  const _WarungModel({required this.id, @JsonKey(name: 'nama_warung') required this.namaWarung, @JsonKey(name: 'nama_pemilik') required this.namaPemilik, this.alamat, @JsonKey(name: 'no_hp') required this.noHp, @JsonKey(name: 'is_open', fromJson: _toBool) this.isOpen = true, @JsonKey(name: 'qris_image_url') this.qrisImageUrl, @JsonKey(name: 'qris_pengantaran_image_url') this.qrisPengantaranImageUrl, @JsonKey(name: 'menerima_antar', fromJson: _toBool) this.menerimaAntar = true, @JsonKey(name: 'biaya_antar_flat', fromJson: _toDouble) this.biayaAntarFlat = 5000});
  factory _WarungModel.fromJson(Map<String, dynamic> json) => _$WarungModelFromJson(json);

@override final  int id;
@override@JsonKey(name: 'nama_warung') final  String namaWarung;
@override@JsonKey(name: 'nama_pemilik') final  String namaPemilik;
@override final  String? alamat;
@override@JsonKey(name: 'no_hp') final  String noHp;
@override@JsonKey(name: 'is_open', fromJson: _toBool) final  bool isOpen;
@override@JsonKey(name: 'qris_image_url') final  String? qrisImageUrl;
@override@JsonKey(name: 'qris_pengantaran_image_url') final  String? qrisPengantaranImageUrl;
@override@JsonKey(name: 'menerima_antar', fromJson: _toBool) final  bool menerimaAntar;
@override@JsonKey(name: 'biaya_antar_flat', fromJson: _toDouble) final  double biayaAntarFlat;

/// Create a copy of WarungModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WarungModelCopyWith<_WarungModel> get copyWith => __$WarungModelCopyWithImpl<_WarungModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WarungModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WarungModel&&(identical(other.id, id) || other.id == id)&&(identical(other.namaWarung, namaWarung) || other.namaWarung == namaWarung)&&(identical(other.namaPemilik, namaPemilik) || other.namaPemilik == namaPemilik)&&(identical(other.alamat, alamat) || other.alamat == alamat)&&(identical(other.noHp, noHp) || other.noHp == noHp)&&(identical(other.isOpen, isOpen) || other.isOpen == isOpen)&&(identical(other.qrisImageUrl, qrisImageUrl) || other.qrisImageUrl == qrisImageUrl)&&(identical(other.qrisPengantaranImageUrl, qrisPengantaranImageUrl) || other.qrisPengantaranImageUrl == qrisPengantaranImageUrl)&&(identical(other.menerimaAntar, menerimaAntar) || other.menerimaAntar == menerimaAntar)&&(identical(other.biayaAntarFlat, biayaAntarFlat) || other.biayaAntarFlat == biayaAntarFlat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,namaWarung,namaPemilik,alamat,noHp,isOpen,qrisImageUrl,qrisPengantaranImageUrl,menerimaAntar,biayaAntarFlat);

@override
String toString() {
  return 'WarungModel(id: $id, namaWarung: $namaWarung, namaPemilik: $namaPemilik, alamat: $alamat, noHp: $noHp, isOpen: $isOpen, qrisImageUrl: $qrisImageUrl, qrisPengantaranImageUrl: $qrisPengantaranImageUrl, menerimaAntar: $menerimaAntar, biayaAntarFlat: $biayaAntarFlat)';
}


}

/// @nodoc
abstract mixin class _$WarungModelCopyWith<$Res> implements $WarungModelCopyWith<$Res> {
  factory _$WarungModelCopyWith(_WarungModel value, $Res Function(_WarungModel) _then) = __$WarungModelCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'nama_warung') String namaWarung,@JsonKey(name: 'nama_pemilik') String namaPemilik, String? alamat,@JsonKey(name: 'no_hp') String noHp,@JsonKey(name: 'is_open', fromJson: _toBool) bool isOpen,@JsonKey(name: 'qris_image_url') String? qrisImageUrl,@JsonKey(name: 'qris_pengantaran_image_url') String? qrisPengantaranImageUrl,@JsonKey(name: 'menerima_antar', fromJson: _toBool) bool menerimaAntar,@JsonKey(name: 'biaya_antar_flat', fromJson: _toDouble) double biayaAntarFlat
});




}
/// @nodoc
class __$WarungModelCopyWithImpl<$Res>
    implements _$WarungModelCopyWith<$Res> {
  __$WarungModelCopyWithImpl(this._self, this._then);

  final _WarungModel _self;
  final $Res Function(_WarungModel) _then;

/// Create a copy of WarungModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? namaWarung = null,Object? namaPemilik = null,Object? alamat = freezed,Object? noHp = null,Object? isOpen = null,Object? qrisImageUrl = freezed,Object? qrisPengantaranImageUrl = freezed,Object? menerimaAntar = null,Object? biayaAntarFlat = null,}) {
  return _then(_WarungModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,namaWarung: null == namaWarung ? _self.namaWarung : namaWarung // ignore: cast_nullable_to_non_nullable
as String,namaPemilik: null == namaPemilik ? _self.namaPemilik : namaPemilik // ignore: cast_nullable_to_non_nullable
as String,alamat: freezed == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String?,noHp: null == noHp ? _self.noHp : noHp // ignore: cast_nullable_to_non_nullable
as String,isOpen: null == isOpen ? _self.isOpen : isOpen // ignore: cast_nullable_to_non_nullable
as bool,qrisImageUrl: freezed == qrisImageUrl ? _self.qrisImageUrl : qrisImageUrl // ignore: cast_nullable_to_non_nullable
as String?,qrisPengantaranImageUrl: freezed == qrisPengantaranImageUrl ? _self.qrisPengantaranImageUrl : qrisPengantaranImageUrl // ignore: cast_nullable_to_non_nullable
as String?,menerimaAntar: null == menerimaAntar ? _self.menerimaAntar : menerimaAntar // ignore: cast_nullable_to_non_nullable
as bool,biayaAntarFlat: null == biayaAntarFlat ? _self.biayaAntarFlat : biayaAntarFlat // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$JamOperasionalModel {

 int? get id; int get hari;@JsonKey(name: 'jam_buka') String get jamBuka;@JsonKey(name: 'jam_tutup') String get jamTutup;@JsonKey(name: 'is_libur', fromJson: _toBool) bool get isLibur;
/// Create a copy of JamOperasionalModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JamOperasionalModelCopyWith<JamOperasionalModel> get copyWith => _$JamOperasionalModelCopyWithImpl<JamOperasionalModel>(this as JamOperasionalModel, _$identity);

  /// Serializes this JamOperasionalModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JamOperasionalModel&&(identical(other.id, id) || other.id == id)&&(identical(other.hari, hari) || other.hari == hari)&&(identical(other.jamBuka, jamBuka) || other.jamBuka == jamBuka)&&(identical(other.jamTutup, jamTutup) || other.jamTutup == jamTutup)&&(identical(other.isLibur, isLibur) || other.isLibur == isLibur));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,hari,jamBuka,jamTutup,isLibur);

@override
String toString() {
  return 'JamOperasionalModel(id: $id, hari: $hari, jamBuka: $jamBuka, jamTutup: $jamTutup, isLibur: $isLibur)';
}


}

/// @nodoc
abstract mixin class $JamOperasionalModelCopyWith<$Res>  {
  factory $JamOperasionalModelCopyWith(JamOperasionalModel value, $Res Function(JamOperasionalModel) _then) = _$JamOperasionalModelCopyWithImpl;
@useResult
$Res call({
 int? id, int hari,@JsonKey(name: 'jam_buka') String jamBuka,@JsonKey(name: 'jam_tutup') String jamTutup,@JsonKey(name: 'is_libur', fromJson: _toBool) bool isLibur
});




}
/// @nodoc
class _$JamOperasionalModelCopyWithImpl<$Res>
    implements $JamOperasionalModelCopyWith<$Res> {
  _$JamOperasionalModelCopyWithImpl(this._self, this._then);

  final JamOperasionalModel _self;
  final $Res Function(JamOperasionalModel) _then;

/// Create a copy of JamOperasionalModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? hari = null,Object? jamBuka = null,Object? jamTutup = null,Object? isLibur = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,hari: null == hari ? _self.hari : hari // ignore: cast_nullable_to_non_nullable
as int,jamBuka: null == jamBuka ? _self.jamBuka : jamBuka // ignore: cast_nullable_to_non_nullable
as String,jamTutup: null == jamTutup ? _self.jamTutup : jamTutup // ignore: cast_nullable_to_non_nullable
as String,isLibur: null == isLibur ? _self.isLibur : isLibur // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [JamOperasionalModel].
extension JamOperasionalModelPatterns on JamOperasionalModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JamOperasionalModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JamOperasionalModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JamOperasionalModel value)  $default,){
final _that = this;
switch (_that) {
case _JamOperasionalModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JamOperasionalModel value)?  $default,){
final _that = this;
switch (_that) {
case _JamOperasionalModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  int hari, @JsonKey(name: 'jam_buka')  String jamBuka, @JsonKey(name: 'jam_tutup')  String jamTutup, @JsonKey(name: 'is_libur', fromJson: _toBool)  bool isLibur)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JamOperasionalModel() when $default != null:
return $default(_that.id,_that.hari,_that.jamBuka,_that.jamTutup,_that.isLibur);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  int hari, @JsonKey(name: 'jam_buka')  String jamBuka, @JsonKey(name: 'jam_tutup')  String jamTutup, @JsonKey(name: 'is_libur', fromJson: _toBool)  bool isLibur)  $default,) {final _that = this;
switch (_that) {
case _JamOperasionalModel():
return $default(_that.id,_that.hari,_that.jamBuka,_that.jamTutup,_that.isLibur);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  int hari, @JsonKey(name: 'jam_buka')  String jamBuka, @JsonKey(name: 'jam_tutup')  String jamTutup, @JsonKey(name: 'is_libur', fromJson: _toBool)  bool isLibur)?  $default,) {final _that = this;
switch (_that) {
case _JamOperasionalModel() when $default != null:
return $default(_that.id,_that.hari,_that.jamBuka,_that.jamTutup,_that.isLibur);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JamOperasionalModel implements JamOperasionalModel {
  const _JamOperasionalModel({this.id, required this.hari, @JsonKey(name: 'jam_buka') required this.jamBuka, @JsonKey(name: 'jam_tutup') required this.jamTutup, @JsonKey(name: 'is_libur', fromJson: _toBool) this.isLibur = false});
  factory _JamOperasionalModel.fromJson(Map<String, dynamic> json) => _$JamOperasionalModelFromJson(json);

@override final  int? id;
@override final  int hari;
@override@JsonKey(name: 'jam_buka') final  String jamBuka;
@override@JsonKey(name: 'jam_tutup') final  String jamTutup;
@override@JsonKey(name: 'is_libur', fromJson: _toBool) final  bool isLibur;

/// Create a copy of JamOperasionalModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JamOperasionalModelCopyWith<_JamOperasionalModel> get copyWith => __$JamOperasionalModelCopyWithImpl<_JamOperasionalModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JamOperasionalModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JamOperasionalModel&&(identical(other.id, id) || other.id == id)&&(identical(other.hari, hari) || other.hari == hari)&&(identical(other.jamBuka, jamBuka) || other.jamBuka == jamBuka)&&(identical(other.jamTutup, jamTutup) || other.jamTutup == jamTutup)&&(identical(other.isLibur, isLibur) || other.isLibur == isLibur));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,hari,jamBuka,jamTutup,isLibur);

@override
String toString() {
  return 'JamOperasionalModel(id: $id, hari: $hari, jamBuka: $jamBuka, jamTutup: $jamTutup, isLibur: $isLibur)';
}


}

/// @nodoc
abstract mixin class _$JamOperasionalModelCopyWith<$Res> implements $JamOperasionalModelCopyWith<$Res> {
  factory _$JamOperasionalModelCopyWith(_JamOperasionalModel value, $Res Function(_JamOperasionalModel) _then) = __$JamOperasionalModelCopyWithImpl;
@override @useResult
$Res call({
 int? id, int hari,@JsonKey(name: 'jam_buka') String jamBuka,@JsonKey(name: 'jam_tutup') String jamTutup,@JsonKey(name: 'is_libur', fromJson: _toBool) bool isLibur
});




}
/// @nodoc
class __$JamOperasionalModelCopyWithImpl<$Res>
    implements _$JamOperasionalModelCopyWith<$Res> {
  __$JamOperasionalModelCopyWithImpl(this._self, this._then);

  final _JamOperasionalModel _self;
  final $Res Function(_JamOperasionalModel) _then;

/// Create a copy of JamOperasionalModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? hari = null,Object? jamBuka = null,Object? jamTutup = null,Object? isLibur = null,}) {
  return _then(_JamOperasionalModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,hari: null == hari ? _self.hari : hari // ignore: cast_nullable_to_non_nullable
as int,jamBuka: null == jamBuka ? _self.jamBuka : jamBuka // ignore: cast_nullable_to_non_nullable
as String,jamTutup: null == jamTutup ? _self.jamTutup : jamTutup // ignore: cast_nullable_to_non_nullable
as String,isLibur: null == isLibur ? _self.isLibur : isLibur // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$KategoriModel {

@JsonKey(name: 'kategori_id') int get kategoriId;@JsonKey(name: 'nama_kategori') String get namaKategori; String? get deskripsi;@JsonKey(name: 'menu_items_count') int get menuItemsCount;
/// Create a copy of KategoriModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KategoriModelCopyWith<KategoriModel> get copyWith => _$KategoriModelCopyWithImpl<KategoriModel>(this as KategoriModel, _$identity);

  /// Serializes this KategoriModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KategoriModel&&(identical(other.kategoriId, kategoriId) || other.kategoriId == kategoriId)&&(identical(other.namaKategori, namaKategori) || other.namaKategori == namaKategori)&&(identical(other.deskripsi, deskripsi) || other.deskripsi == deskripsi)&&(identical(other.menuItemsCount, menuItemsCount) || other.menuItemsCount == menuItemsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kategoriId,namaKategori,deskripsi,menuItemsCount);

@override
String toString() {
  return 'KategoriModel(kategoriId: $kategoriId, namaKategori: $namaKategori, deskripsi: $deskripsi, menuItemsCount: $menuItemsCount)';
}


}

/// @nodoc
abstract mixin class $KategoriModelCopyWith<$Res>  {
  factory $KategoriModelCopyWith(KategoriModel value, $Res Function(KategoriModel) _then) = _$KategoriModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'kategori_id') int kategoriId,@JsonKey(name: 'nama_kategori') String namaKategori, String? deskripsi,@JsonKey(name: 'menu_items_count') int menuItemsCount
});




}
/// @nodoc
class _$KategoriModelCopyWithImpl<$Res>
    implements $KategoriModelCopyWith<$Res> {
  _$KategoriModelCopyWithImpl(this._self, this._then);

  final KategoriModel _self;
  final $Res Function(KategoriModel) _then;

/// Create a copy of KategoriModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kategoriId = null,Object? namaKategori = null,Object? deskripsi = freezed,Object? menuItemsCount = null,}) {
  return _then(_self.copyWith(
kategoriId: null == kategoriId ? _self.kategoriId : kategoriId // ignore: cast_nullable_to_non_nullable
as int,namaKategori: null == namaKategori ? _self.namaKategori : namaKategori // ignore: cast_nullable_to_non_nullable
as String,deskripsi: freezed == deskripsi ? _self.deskripsi : deskripsi // ignore: cast_nullable_to_non_nullable
as String?,menuItemsCount: null == menuItemsCount ? _self.menuItemsCount : menuItemsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [KategoriModel].
extension KategoriModelPatterns on KategoriModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KategoriModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KategoriModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KategoriModel value)  $default,){
final _that = this;
switch (_that) {
case _KategoriModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KategoriModel value)?  $default,){
final _that = this;
switch (_that) {
case _KategoriModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'kategori_id')  int kategoriId, @JsonKey(name: 'nama_kategori')  String namaKategori,  String? deskripsi, @JsonKey(name: 'menu_items_count')  int menuItemsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KategoriModel() when $default != null:
return $default(_that.kategoriId,_that.namaKategori,_that.deskripsi,_that.menuItemsCount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'kategori_id')  int kategoriId, @JsonKey(name: 'nama_kategori')  String namaKategori,  String? deskripsi, @JsonKey(name: 'menu_items_count')  int menuItemsCount)  $default,) {final _that = this;
switch (_that) {
case _KategoriModel():
return $default(_that.kategoriId,_that.namaKategori,_that.deskripsi,_that.menuItemsCount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'kategori_id')  int kategoriId, @JsonKey(name: 'nama_kategori')  String namaKategori,  String? deskripsi, @JsonKey(name: 'menu_items_count')  int menuItemsCount)?  $default,) {final _that = this;
switch (_that) {
case _KategoriModel() when $default != null:
return $default(_that.kategoriId,_that.namaKategori,_that.deskripsi,_that.menuItemsCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KategoriModel implements KategoriModel {
  const _KategoriModel({@JsonKey(name: 'kategori_id') required this.kategoriId, @JsonKey(name: 'nama_kategori') required this.namaKategori, this.deskripsi, @JsonKey(name: 'menu_items_count') this.menuItemsCount = 0});
  factory _KategoriModel.fromJson(Map<String, dynamic> json) => _$KategoriModelFromJson(json);

@override@JsonKey(name: 'kategori_id') final  int kategoriId;
@override@JsonKey(name: 'nama_kategori') final  String namaKategori;
@override final  String? deskripsi;
@override@JsonKey(name: 'menu_items_count') final  int menuItemsCount;

/// Create a copy of KategoriModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KategoriModelCopyWith<_KategoriModel> get copyWith => __$KategoriModelCopyWithImpl<_KategoriModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KategoriModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KategoriModel&&(identical(other.kategoriId, kategoriId) || other.kategoriId == kategoriId)&&(identical(other.namaKategori, namaKategori) || other.namaKategori == namaKategori)&&(identical(other.deskripsi, deskripsi) || other.deskripsi == deskripsi)&&(identical(other.menuItemsCount, menuItemsCount) || other.menuItemsCount == menuItemsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kategoriId,namaKategori,deskripsi,menuItemsCount);

@override
String toString() {
  return 'KategoriModel(kategoriId: $kategoriId, namaKategori: $namaKategori, deskripsi: $deskripsi, menuItemsCount: $menuItemsCount)';
}


}

/// @nodoc
abstract mixin class _$KategoriModelCopyWith<$Res> implements $KategoriModelCopyWith<$Res> {
  factory _$KategoriModelCopyWith(_KategoriModel value, $Res Function(_KategoriModel) _then) = __$KategoriModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'kategori_id') int kategoriId,@JsonKey(name: 'nama_kategori') String namaKategori, String? deskripsi,@JsonKey(name: 'menu_items_count') int menuItemsCount
});




}
/// @nodoc
class __$KategoriModelCopyWithImpl<$Res>
    implements _$KategoriModelCopyWith<$Res> {
  __$KategoriModelCopyWithImpl(this._self, this._then);

  final _KategoriModel _self;
  final $Res Function(_KategoriModel) _then;

/// Create a copy of KategoriModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kategoriId = null,Object? namaKategori = null,Object? deskripsi = freezed,Object? menuItemsCount = null,}) {
  return _then(_KategoriModel(
kategoriId: null == kategoriId ? _self.kategoriId : kategoriId // ignore: cast_nullable_to_non_nullable
as int,namaKategori: null == namaKategori ? _self.namaKategori : namaKategori // ignore: cast_nullable_to_non_nullable
as String,deskripsi: freezed == deskripsi ? _self.deskripsi : deskripsi // ignore: cast_nullable_to_non_nullable
as String?,menuItemsCount: null == menuItemsCount ? _self.menuItemsCount : menuItemsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MenuVarianModel {

@JsonKey(name: 'varian_id') int get varianId;@JsonKey(name: 'menu_id') int get menuId;@JsonKey(name: 'nama_varian') String get namaVarian;@JsonKey(name: 'tambahan_harga', fromJson: _toDouble) double get tambahanHarga;@JsonKey(name: 'is_tersedia', fromJson: _toBool) bool get isTersedia;
/// Create a copy of MenuVarianModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuVarianModelCopyWith<MenuVarianModel> get copyWith => _$MenuVarianModelCopyWithImpl<MenuVarianModel>(this as MenuVarianModel, _$identity);

  /// Serializes this MenuVarianModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuVarianModel&&(identical(other.varianId, varianId) || other.varianId == varianId)&&(identical(other.menuId, menuId) || other.menuId == menuId)&&(identical(other.namaVarian, namaVarian) || other.namaVarian == namaVarian)&&(identical(other.tambahanHarga, tambahanHarga) || other.tambahanHarga == tambahanHarga)&&(identical(other.isTersedia, isTersedia) || other.isTersedia == isTersedia));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,varianId,menuId,namaVarian,tambahanHarga,isTersedia);

@override
String toString() {
  return 'MenuVarianModel(varianId: $varianId, menuId: $menuId, namaVarian: $namaVarian, tambahanHarga: $tambahanHarga, isTersedia: $isTersedia)';
}


}

/// @nodoc
abstract mixin class $MenuVarianModelCopyWith<$Res>  {
  factory $MenuVarianModelCopyWith(MenuVarianModel value, $Res Function(MenuVarianModel) _then) = _$MenuVarianModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'varian_id') int varianId,@JsonKey(name: 'menu_id') int menuId,@JsonKey(name: 'nama_varian') String namaVarian,@JsonKey(name: 'tambahan_harga', fromJson: _toDouble) double tambahanHarga,@JsonKey(name: 'is_tersedia', fromJson: _toBool) bool isTersedia
});




}
/// @nodoc
class _$MenuVarianModelCopyWithImpl<$Res>
    implements $MenuVarianModelCopyWith<$Res> {
  _$MenuVarianModelCopyWithImpl(this._self, this._then);

  final MenuVarianModel _self;
  final $Res Function(MenuVarianModel) _then;

/// Create a copy of MenuVarianModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? varianId = null,Object? menuId = null,Object? namaVarian = null,Object? tambahanHarga = null,Object? isTersedia = null,}) {
  return _then(_self.copyWith(
varianId: null == varianId ? _self.varianId : varianId // ignore: cast_nullable_to_non_nullable
as int,menuId: null == menuId ? _self.menuId : menuId // ignore: cast_nullable_to_non_nullable
as int,namaVarian: null == namaVarian ? _self.namaVarian : namaVarian // ignore: cast_nullable_to_non_nullable
as String,tambahanHarga: null == tambahanHarga ? _self.tambahanHarga : tambahanHarga // ignore: cast_nullable_to_non_nullable
as double,isTersedia: null == isTersedia ? _self.isTersedia : isTersedia // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuVarianModel].
extension MenuVarianModelPatterns on MenuVarianModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuVarianModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuVarianModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuVarianModel value)  $default,){
final _that = this;
switch (_that) {
case _MenuVarianModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuVarianModel value)?  $default,){
final _that = this;
switch (_that) {
case _MenuVarianModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'varian_id')  int varianId, @JsonKey(name: 'menu_id')  int menuId, @JsonKey(name: 'nama_varian')  String namaVarian, @JsonKey(name: 'tambahan_harga', fromJson: _toDouble)  double tambahanHarga, @JsonKey(name: 'is_tersedia', fromJson: _toBool)  bool isTersedia)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuVarianModel() when $default != null:
return $default(_that.varianId,_that.menuId,_that.namaVarian,_that.tambahanHarga,_that.isTersedia);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'varian_id')  int varianId, @JsonKey(name: 'menu_id')  int menuId, @JsonKey(name: 'nama_varian')  String namaVarian, @JsonKey(name: 'tambahan_harga', fromJson: _toDouble)  double tambahanHarga, @JsonKey(name: 'is_tersedia', fromJson: _toBool)  bool isTersedia)  $default,) {final _that = this;
switch (_that) {
case _MenuVarianModel():
return $default(_that.varianId,_that.menuId,_that.namaVarian,_that.tambahanHarga,_that.isTersedia);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'varian_id')  int varianId, @JsonKey(name: 'menu_id')  int menuId, @JsonKey(name: 'nama_varian')  String namaVarian, @JsonKey(name: 'tambahan_harga', fromJson: _toDouble)  double tambahanHarga, @JsonKey(name: 'is_tersedia', fromJson: _toBool)  bool isTersedia)?  $default,) {final _that = this;
switch (_that) {
case _MenuVarianModel() when $default != null:
return $default(_that.varianId,_that.menuId,_that.namaVarian,_that.tambahanHarga,_that.isTersedia);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MenuVarianModel implements MenuVarianModel {
  const _MenuVarianModel({@JsonKey(name: 'varian_id') required this.varianId, @JsonKey(name: 'menu_id') required this.menuId, @JsonKey(name: 'nama_varian') required this.namaVarian, @JsonKey(name: 'tambahan_harga', fromJson: _toDouble) this.tambahanHarga = 0, @JsonKey(name: 'is_tersedia', fromJson: _toBool) this.isTersedia = true});
  factory _MenuVarianModel.fromJson(Map<String, dynamic> json) => _$MenuVarianModelFromJson(json);

@override@JsonKey(name: 'varian_id') final  int varianId;
@override@JsonKey(name: 'menu_id') final  int menuId;
@override@JsonKey(name: 'nama_varian') final  String namaVarian;
@override@JsonKey(name: 'tambahan_harga', fromJson: _toDouble) final  double tambahanHarga;
@override@JsonKey(name: 'is_tersedia', fromJson: _toBool) final  bool isTersedia;

/// Create a copy of MenuVarianModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuVarianModelCopyWith<_MenuVarianModel> get copyWith => __$MenuVarianModelCopyWithImpl<_MenuVarianModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MenuVarianModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuVarianModel&&(identical(other.varianId, varianId) || other.varianId == varianId)&&(identical(other.menuId, menuId) || other.menuId == menuId)&&(identical(other.namaVarian, namaVarian) || other.namaVarian == namaVarian)&&(identical(other.tambahanHarga, tambahanHarga) || other.tambahanHarga == tambahanHarga)&&(identical(other.isTersedia, isTersedia) || other.isTersedia == isTersedia));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,varianId,menuId,namaVarian,tambahanHarga,isTersedia);

@override
String toString() {
  return 'MenuVarianModel(varianId: $varianId, menuId: $menuId, namaVarian: $namaVarian, tambahanHarga: $tambahanHarga, isTersedia: $isTersedia)';
}


}

/// @nodoc
abstract mixin class _$MenuVarianModelCopyWith<$Res> implements $MenuVarianModelCopyWith<$Res> {
  factory _$MenuVarianModelCopyWith(_MenuVarianModel value, $Res Function(_MenuVarianModel) _then) = __$MenuVarianModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'varian_id') int varianId,@JsonKey(name: 'menu_id') int menuId,@JsonKey(name: 'nama_varian') String namaVarian,@JsonKey(name: 'tambahan_harga', fromJson: _toDouble) double tambahanHarga,@JsonKey(name: 'is_tersedia', fromJson: _toBool) bool isTersedia
});




}
/// @nodoc
class __$MenuVarianModelCopyWithImpl<$Res>
    implements _$MenuVarianModelCopyWith<$Res> {
  __$MenuVarianModelCopyWithImpl(this._self, this._then);

  final _MenuVarianModel _self;
  final $Res Function(_MenuVarianModel) _then;

/// Create a copy of MenuVarianModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? varianId = null,Object? menuId = null,Object? namaVarian = null,Object? tambahanHarga = null,Object? isTersedia = null,}) {
  return _then(_MenuVarianModel(
varianId: null == varianId ? _self.varianId : varianId // ignore: cast_nullable_to_non_nullable
as int,menuId: null == menuId ? _self.menuId : menuId // ignore: cast_nullable_to_non_nullable
as int,namaVarian: null == namaVarian ? _self.namaVarian : namaVarian // ignore: cast_nullable_to_non_nullable
as String,tambahanHarga: null == tambahanHarga ? _self.tambahanHarga : tambahanHarga // ignore: cast_nullable_to_non_nullable
as double,isTersedia: null == isTersedia ? _self.isTersedia : isTersedia // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$BahanBakuModel {

@JsonKey(name: 'bahan_id') int get bahanId;@JsonKey(name: 'nama_bahan') String get namaBahan;@JsonKey(name: 'satuan_dasar') String get satuanDasar;@JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble) double get hargaPerSatuanDasar;@JsonKey(name: 'ambang_kenaikan_persen') int get ambangKenaikanPersen;@JsonKey(name: 'is_komoditas_utama', fromJson: _toBool) bool get isKomoditasUtama;
/// Create a copy of BahanBakuModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BahanBakuModelCopyWith<BahanBakuModel> get copyWith => _$BahanBakuModelCopyWithImpl<BahanBakuModel>(this as BahanBakuModel, _$identity);

  /// Serializes this BahanBakuModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BahanBakuModel&&(identical(other.bahanId, bahanId) || other.bahanId == bahanId)&&(identical(other.namaBahan, namaBahan) || other.namaBahan == namaBahan)&&(identical(other.satuanDasar, satuanDasar) || other.satuanDasar == satuanDasar)&&(identical(other.hargaPerSatuanDasar, hargaPerSatuanDasar) || other.hargaPerSatuanDasar == hargaPerSatuanDasar)&&(identical(other.ambangKenaikanPersen, ambangKenaikanPersen) || other.ambangKenaikanPersen == ambangKenaikanPersen)&&(identical(other.isKomoditasUtama, isKomoditasUtama) || other.isKomoditasUtama == isKomoditasUtama));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bahanId,namaBahan,satuanDasar,hargaPerSatuanDasar,ambangKenaikanPersen,isKomoditasUtama);

@override
String toString() {
  return 'BahanBakuModel(bahanId: $bahanId, namaBahan: $namaBahan, satuanDasar: $satuanDasar, hargaPerSatuanDasar: $hargaPerSatuanDasar, ambangKenaikanPersen: $ambangKenaikanPersen, isKomoditasUtama: $isKomoditasUtama)';
}


}

/// @nodoc
abstract mixin class $BahanBakuModelCopyWith<$Res>  {
  factory $BahanBakuModelCopyWith(BahanBakuModel value, $Res Function(BahanBakuModel) _then) = _$BahanBakuModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'bahan_id') int bahanId,@JsonKey(name: 'nama_bahan') String namaBahan,@JsonKey(name: 'satuan_dasar') String satuanDasar,@JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble) double hargaPerSatuanDasar,@JsonKey(name: 'ambang_kenaikan_persen') int ambangKenaikanPersen,@JsonKey(name: 'is_komoditas_utama', fromJson: _toBool) bool isKomoditasUtama
});




}
/// @nodoc
class _$BahanBakuModelCopyWithImpl<$Res>
    implements $BahanBakuModelCopyWith<$Res> {
  _$BahanBakuModelCopyWithImpl(this._self, this._then);

  final BahanBakuModel _self;
  final $Res Function(BahanBakuModel) _then;

/// Create a copy of BahanBakuModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bahanId = null,Object? namaBahan = null,Object? satuanDasar = null,Object? hargaPerSatuanDasar = null,Object? ambangKenaikanPersen = null,Object? isKomoditasUtama = null,}) {
  return _then(_self.copyWith(
bahanId: null == bahanId ? _self.bahanId : bahanId // ignore: cast_nullable_to_non_nullable
as int,namaBahan: null == namaBahan ? _self.namaBahan : namaBahan // ignore: cast_nullable_to_non_nullable
as String,satuanDasar: null == satuanDasar ? _self.satuanDasar : satuanDasar // ignore: cast_nullable_to_non_nullable
as String,hargaPerSatuanDasar: null == hargaPerSatuanDasar ? _self.hargaPerSatuanDasar : hargaPerSatuanDasar // ignore: cast_nullable_to_non_nullable
as double,ambangKenaikanPersen: null == ambangKenaikanPersen ? _self.ambangKenaikanPersen : ambangKenaikanPersen // ignore: cast_nullable_to_non_nullable
as int,isKomoditasUtama: null == isKomoditasUtama ? _self.isKomoditasUtama : isKomoditasUtama // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BahanBakuModel].
extension BahanBakuModelPatterns on BahanBakuModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BahanBakuModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BahanBakuModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BahanBakuModel value)  $default,){
final _that = this;
switch (_that) {
case _BahanBakuModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BahanBakuModel value)?  $default,){
final _that = this;
switch (_that) {
case _BahanBakuModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'bahan_id')  int bahanId, @JsonKey(name: 'nama_bahan')  String namaBahan, @JsonKey(name: 'satuan_dasar')  String satuanDasar, @JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble)  double hargaPerSatuanDasar, @JsonKey(name: 'ambang_kenaikan_persen')  int ambangKenaikanPersen, @JsonKey(name: 'is_komoditas_utama', fromJson: _toBool)  bool isKomoditasUtama)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BahanBakuModel() when $default != null:
return $default(_that.bahanId,_that.namaBahan,_that.satuanDasar,_that.hargaPerSatuanDasar,_that.ambangKenaikanPersen,_that.isKomoditasUtama);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'bahan_id')  int bahanId, @JsonKey(name: 'nama_bahan')  String namaBahan, @JsonKey(name: 'satuan_dasar')  String satuanDasar, @JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble)  double hargaPerSatuanDasar, @JsonKey(name: 'ambang_kenaikan_persen')  int ambangKenaikanPersen, @JsonKey(name: 'is_komoditas_utama', fromJson: _toBool)  bool isKomoditasUtama)  $default,) {final _that = this;
switch (_that) {
case _BahanBakuModel():
return $default(_that.bahanId,_that.namaBahan,_that.satuanDasar,_that.hargaPerSatuanDasar,_that.ambangKenaikanPersen,_that.isKomoditasUtama);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'bahan_id')  int bahanId, @JsonKey(name: 'nama_bahan')  String namaBahan, @JsonKey(name: 'satuan_dasar')  String satuanDasar, @JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble)  double hargaPerSatuanDasar, @JsonKey(name: 'ambang_kenaikan_persen')  int ambangKenaikanPersen, @JsonKey(name: 'is_komoditas_utama', fromJson: _toBool)  bool isKomoditasUtama)?  $default,) {final _that = this;
switch (_that) {
case _BahanBakuModel() when $default != null:
return $default(_that.bahanId,_that.namaBahan,_that.satuanDasar,_that.hargaPerSatuanDasar,_that.ambangKenaikanPersen,_that.isKomoditasUtama);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BahanBakuModel implements BahanBakuModel {
  const _BahanBakuModel({@JsonKey(name: 'bahan_id') required this.bahanId, @JsonKey(name: 'nama_bahan') required this.namaBahan, @JsonKey(name: 'satuan_dasar') required this.satuanDasar, @JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble) this.hargaPerSatuanDasar = 0, @JsonKey(name: 'ambang_kenaikan_persen') this.ambangKenaikanPersen = 10, @JsonKey(name: 'is_komoditas_utama', fromJson: _toBool) this.isKomoditasUtama = false});
  factory _BahanBakuModel.fromJson(Map<String, dynamic> json) => _$BahanBakuModelFromJson(json);

@override@JsonKey(name: 'bahan_id') final  int bahanId;
@override@JsonKey(name: 'nama_bahan') final  String namaBahan;
@override@JsonKey(name: 'satuan_dasar') final  String satuanDasar;
@override@JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble) final  double hargaPerSatuanDasar;
@override@JsonKey(name: 'ambang_kenaikan_persen') final  int ambangKenaikanPersen;
@override@JsonKey(name: 'is_komoditas_utama', fromJson: _toBool) final  bool isKomoditasUtama;

/// Create a copy of BahanBakuModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BahanBakuModelCopyWith<_BahanBakuModel> get copyWith => __$BahanBakuModelCopyWithImpl<_BahanBakuModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BahanBakuModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BahanBakuModel&&(identical(other.bahanId, bahanId) || other.bahanId == bahanId)&&(identical(other.namaBahan, namaBahan) || other.namaBahan == namaBahan)&&(identical(other.satuanDasar, satuanDasar) || other.satuanDasar == satuanDasar)&&(identical(other.hargaPerSatuanDasar, hargaPerSatuanDasar) || other.hargaPerSatuanDasar == hargaPerSatuanDasar)&&(identical(other.ambangKenaikanPersen, ambangKenaikanPersen) || other.ambangKenaikanPersen == ambangKenaikanPersen)&&(identical(other.isKomoditasUtama, isKomoditasUtama) || other.isKomoditasUtama == isKomoditasUtama));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bahanId,namaBahan,satuanDasar,hargaPerSatuanDasar,ambangKenaikanPersen,isKomoditasUtama);

@override
String toString() {
  return 'BahanBakuModel(bahanId: $bahanId, namaBahan: $namaBahan, satuanDasar: $satuanDasar, hargaPerSatuanDasar: $hargaPerSatuanDasar, ambangKenaikanPersen: $ambangKenaikanPersen, isKomoditasUtama: $isKomoditasUtama)';
}


}

/// @nodoc
abstract mixin class _$BahanBakuModelCopyWith<$Res> implements $BahanBakuModelCopyWith<$Res> {
  factory _$BahanBakuModelCopyWith(_BahanBakuModel value, $Res Function(_BahanBakuModel) _then) = __$BahanBakuModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'bahan_id') int bahanId,@JsonKey(name: 'nama_bahan') String namaBahan,@JsonKey(name: 'satuan_dasar') String satuanDasar,@JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble) double hargaPerSatuanDasar,@JsonKey(name: 'ambang_kenaikan_persen') int ambangKenaikanPersen,@JsonKey(name: 'is_komoditas_utama', fromJson: _toBool) bool isKomoditasUtama
});




}
/// @nodoc
class __$BahanBakuModelCopyWithImpl<$Res>
    implements _$BahanBakuModelCopyWith<$Res> {
  __$BahanBakuModelCopyWithImpl(this._self, this._then);

  final _BahanBakuModel _self;
  final $Res Function(_BahanBakuModel) _then;

/// Create a copy of BahanBakuModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bahanId = null,Object? namaBahan = null,Object? satuanDasar = null,Object? hargaPerSatuanDasar = null,Object? ambangKenaikanPersen = null,Object? isKomoditasUtama = null,}) {
  return _then(_BahanBakuModel(
bahanId: null == bahanId ? _self.bahanId : bahanId // ignore: cast_nullable_to_non_nullable
as int,namaBahan: null == namaBahan ? _self.namaBahan : namaBahan // ignore: cast_nullable_to_non_nullable
as String,satuanDasar: null == satuanDasar ? _self.satuanDasar : satuanDasar // ignore: cast_nullable_to_non_nullable
as String,hargaPerSatuanDasar: null == hargaPerSatuanDasar ? _self.hargaPerSatuanDasar : hargaPerSatuanDasar // ignore: cast_nullable_to_non_nullable
as double,ambangKenaikanPersen: null == ambangKenaikanPersen ? _self.ambangKenaikanPersen : ambangKenaikanPersen // ignore: cast_nullable_to_non_nullable
as int,isKomoditasUtama: null == isKomoditasUtama ? _self.isKomoditasUtama : isKomoditasUtama // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ResepItemModel {

@JsonKey(name: 'resep_id') int? get resepId;@JsonKey(name: 'menu_id') int? get menuId;@JsonKey(name: 'varian_id') int? get varianId;@JsonKey(name: 'bahan_id') int get bahanId;@JsonKey(name: 'takaran_porsi', fromJson: _toDouble) double get takaranPorsi; BahanBakuModel? get bahan;
/// Create a copy of ResepItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResepItemModelCopyWith<ResepItemModel> get copyWith => _$ResepItemModelCopyWithImpl<ResepItemModel>(this as ResepItemModel, _$identity);

  /// Serializes this ResepItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResepItemModel&&(identical(other.resepId, resepId) || other.resepId == resepId)&&(identical(other.menuId, menuId) || other.menuId == menuId)&&(identical(other.varianId, varianId) || other.varianId == varianId)&&(identical(other.bahanId, bahanId) || other.bahanId == bahanId)&&(identical(other.takaranPorsi, takaranPorsi) || other.takaranPorsi == takaranPorsi)&&(identical(other.bahan, bahan) || other.bahan == bahan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resepId,menuId,varianId,bahanId,takaranPorsi,bahan);

@override
String toString() {
  return 'ResepItemModel(resepId: $resepId, menuId: $menuId, varianId: $varianId, bahanId: $bahanId, takaranPorsi: $takaranPorsi, bahan: $bahan)';
}


}

/// @nodoc
abstract mixin class $ResepItemModelCopyWith<$Res>  {
  factory $ResepItemModelCopyWith(ResepItemModel value, $Res Function(ResepItemModel) _then) = _$ResepItemModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'resep_id') int? resepId,@JsonKey(name: 'menu_id') int? menuId,@JsonKey(name: 'varian_id') int? varianId,@JsonKey(name: 'bahan_id') int bahanId,@JsonKey(name: 'takaran_porsi', fromJson: _toDouble) double takaranPorsi, BahanBakuModel? bahan
});


$BahanBakuModelCopyWith<$Res>? get bahan;

}
/// @nodoc
class _$ResepItemModelCopyWithImpl<$Res>
    implements $ResepItemModelCopyWith<$Res> {
  _$ResepItemModelCopyWithImpl(this._self, this._then);

  final ResepItemModel _self;
  final $Res Function(ResepItemModel) _then;

/// Create a copy of ResepItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? resepId = freezed,Object? menuId = freezed,Object? varianId = freezed,Object? bahanId = null,Object? takaranPorsi = null,Object? bahan = freezed,}) {
  return _then(_self.copyWith(
resepId: freezed == resepId ? _self.resepId : resepId // ignore: cast_nullable_to_non_nullable
as int?,menuId: freezed == menuId ? _self.menuId : menuId // ignore: cast_nullable_to_non_nullable
as int?,varianId: freezed == varianId ? _self.varianId : varianId // ignore: cast_nullable_to_non_nullable
as int?,bahanId: null == bahanId ? _self.bahanId : bahanId // ignore: cast_nullable_to_non_nullable
as int,takaranPorsi: null == takaranPorsi ? _self.takaranPorsi : takaranPorsi // ignore: cast_nullable_to_non_nullable
as double,bahan: freezed == bahan ? _self.bahan : bahan // ignore: cast_nullable_to_non_nullable
as BahanBakuModel?,
  ));
}
/// Create a copy of ResepItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BahanBakuModelCopyWith<$Res>? get bahan {
    if (_self.bahan == null) {
    return null;
  }

  return $BahanBakuModelCopyWith<$Res>(_self.bahan!, (value) {
    return _then(_self.copyWith(bahan: value));
  });
}
}


/// Adds pattern-matching-related methods to [ResepItemModel].
extension ResepItemModelPatterns on ResepItemModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResepItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResepItemModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResepItemModel value)  $default,){
final _that = this;
switch (_that) {
case _ResepItemModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResepItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _ResepItemModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'resep_id')  int? resepId, @JsonKey(name: 'menu_id')  int? menuId, @JsonKey(name: 'varian_id')  int? varianId, @JsonKey(name: 'bahan_id')  int bahanId, @JsonKey(name: 'takaran_porsi', fromJson: _toDouble)  double takaranPorsi,  BahanBakuModel? bahan)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResepItemModel() when $default != null:
return $default(_that.resepId,_that.menuId,_that.varianId,_that.bahanId,_that.takaranPorsi,_that.bahan);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'resep_id')  int? resepId, @JsonKey(name: 'menu_id')  int? menuId, @JsonKey(name: 'varian_id')  int? varianId, @JsonKey(name: 'bahan_id')  int bahanId, @JsonKey(name: 'takaran_porsi', fromJson: _toDouble)  double takaranPorsi,  BahanBakuModel? bahan)  $default,) {final _that = this;
switch (_that) {
case _ResepItemModel():
return $default(_that.resepId,_that.menuId,_that.varianId,_that.bahanId,_that.takaranPorsi,_that.bahan);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'resep_id')  int? resepId, @JsonKey(name: 'menu_id')  int? menuId, @JsonKey(name: 'varian_id')  int? varianId, @JsonKey(name: 'bahan_id')  int bahanId, @JsonKey(name: 'takaran_porsi', fromJson: _toDouble)  double takaranPorsi,  BahanBakuModel? bahan)?  $default,) {final _that = this;
switch (_that) {
case _ResepItemModel() when $default != null:
return $default(_that.resepId,_that.menuId,_that.varianId,_that.bahanId,_that.takaranPorsi,_that.bahan);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResepItemModel implements ResepItemModel {
  const _ResepItemModel({@JsonKey(name: 'resep_id') this.resepId, @JsonKey(name: 'menu_id') this.menuId, @JsonKey(name: 'varian_id') this.varianId, @JsonKey(name: 'bahan_id') required this.bahanId, @JsonKey(name: 'takaran_porsi', fromJson: _toDouble) required this.takaranPorsi, this.bahan});
  factory _ResepItemModel.fromJson(Map<String, dynamic> json) => _$ResepItemModelFromJson(json);

@override@JsonKey(name: 'resep_id') final  int? resepId;
@override@JsonKey(name: 'menu_id') final  int? menuId;
@override@JsonKey(name: 'varian_id') final  int? varianId;
@override@JsonKey(name: 'bahan_id') final  int bahanId;
@override@JsonKey(name: 'takaran_porsi', fromJson: _toDouble) final  double takaranPorsi;
@override final  BahanBakuModel? bahan;

/// Create a copy of ResepItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResepItemModelCopyWith<_ResepItemModel> get copyWith => __$ResepItemModelCopyWithImpl<_ResepItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResepItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResepItemModel&&(identical(other.resepId, resepId) || other.resepId == resepId)&&(identical(other.menuId, menuId) || other.menuId == menuId)&&(identical(other.varianId, varianId) || other.varianId == varianId)&&(identical(other.bahanId, bahanId) || other.bahanId == bahanId)&&(identical(other.takaranPorsi, takaranPorsi) || other.takaranPorsi == takaranPorsi)&&(identical(other.bahan, bahan) || other.bahan == bahan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resepId,menuId,varianId,bahanId,takaranPorsi,bahan);

@override
String toString() {
  return 'ResepItemModel(resepId: $resepId, menuId: $menuId, varianId: $varianId, bahanId: $bahanId, takaranPorsi: $takaranPorsi, bahan: $bahan)';
}


}

/// @nodoc
abstract mixin class _$ResepItemModelCopyWith<$Res> implements $ResepItemModelCopyWith<$Res> {
  factory _$ResepItemModelCopyWith(_ResepItemModel value, $Res Function(_ResepItemModel) _then) = __$ResepItemModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'resep_id') int? resepId,@JsonKey(name: 'menu_id') int? menuId,@JsonKey(name: 'varian_id') int? varianId,@JsonKey(name: 'bahan_id') int bahanId,@JsonKey(name: 'takaran_porsi', fromJson: _toDouble) double takaranPorsi, BahanBakuModel? bahan
});


@override $BahanBakuModelCopyWith<$Res>? get bahan;

}
/// @nodoc
class __$ResepItemModelCopyWithImpl<$Res>
    implements _$ResepItemModelCopyWith<$Res> {
  __$ResepItemModelCopyWithImpl(this._self, this._then);

  final _ResepItemModel _self;
  final $Res Function(_ResepItemModel) _then;

/// Create a copy of ResepItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? resepId = freezed,Object? menuId = freezed,Object? varianId = freezed,Object? bahanId = null,Object? takaranPorsi = null,Object? bahan = freezed,}) {
  return _then(_ResepItemModel(
resepId: freezed == resepId ? _self.resepId : resepId // ignore: cast_nullable_to_non_nullable
as int?,menuId: freezed == menuId ? _self.menuId : menuId // ignore: cast_nullable_to_non_nullable
as int?,varianId: freezed == varianId ? _self.varianId : varianId // ignore: cast_nullable_to_non_nullable
as int?,bahanId: null == bahanId ? _self.bahanId : bahanId // ignore: cast_nullable_to_non_nullable
as int,takaranPorsi: null == takaranPorsi ? _self.takaranPorsi : takaranPorsi // ignore: cast_nullable_to_non_nullable
as double,bahan: freezed == bahan ? _self.bahan : bahan // ignore: cast_nullable_to_non_nullable
as BahanBakuModel?,
  ));
}

/// Create a copy of ResepItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BahanBakuModelCopyWith<$Res>? get bahan {
    if (_self.bahan == null) {
    return null;
  }

  return $BahanBakuModelCopyWith<$Res>(_self.bahan!, (value) {
    return _then(_self.copyWith(bahan: value));
  });
}
}


/// @nodoc
mixin _$BundlingItemModel {

@JsonKey(name: 'bundle_item_id') int? get bundleItemId;@JsonKey(name: 'bundle_menu_id') int? get bundleMenuId;@JsonKey(name: 'component_menu_id') int get componentMenuId; int get qty;@JsonKey(name: 'component_menu') MenuItemModel? get componentMenu;
/// Create a copy of BundlingItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BundlingItemModelCopyWith<BundlingItemModel> get copyWith => _$BundlingItemModelCopyWithImpl<BundlingItemModel>(this as BundlingItemModel, _$identity);

  /// Serializes this BundlingItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BundlingItemModel&&(identical(other.bundleItemId, bundleItemId) || other.bundleItemId == bundleItemId)&&(identical(other.bundleMenuId, bundleMenuId) || other.bundleMenuId == bundleMenuId)&&(identical(other.componentMenuId, componentMenuId) || other.componentMenuId == componentMenuId)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.componentMenu, componentMenu) || other.componentMenu == componentMenu));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bundleItemId,bundleMenuId,componentMenuId,qty,componentMenu);

@override
String toString() {
  return 'BundlingItemModel(bundleItemId: $bundleItemId, bundleMenuId: $bundleMenuId, componentMenuId: $componentMenuId, qty: $qty, componentMenu: $componentMenu)';
}


}

/// @nodoc
abstract mixin class $BundlingItemModelCopyWith<$Res>  {
  factory $BundlingItemModelCopyWith(BundlingItemModel value, $Res Function(BundlingItemModel) _then) = _$BundlingItemModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'bundle_item_id') int? bundleItemId,@JsonKey(name: 'bundle_menu_id') int? bundleMenuId,@JsonKey(name: 'component_menu_id') int componentMenuId, int qty,@JsonKey(name: 'component_menu') MenuItemModel? componentMenu
});


$MenuItemModelCopyWith<$Res>? get componentMenu;

}
/// @nodoc
class _$BundlingItemModelCopyWithImpl<$Res>
    implements $BundlingItemModelCopyWith<$Res> {
  _$BundlingItemModelCopyWithImpl(this._self, this._then);

  final BundlingItemModel _self;
  final $Res Function(BundlingItemModel) _then;

/// Create a copy of BundlingItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bundleItemId = freezed,Object? bundleMenuId = freezed,Object? componentMenuId = null,Object? qty = null,Object? componentMenu = freezed,}) {
  return _then(_self.copyWith(
bundleItemId: freezed == bundleItemId ? _self.bundleItemId : bundleItemId // ignore: cast_nullable_to_non_nullable
as int?,bundleMenuId: freezed == bundleMenuId ? _self.bundleMenuId : bundleMenuId // ignore: cast_nullable_to_non_nullable
as int?,componentMenuId: null == componentMenuId ? _self.componentMenuId : componentMenuId // ignore: cast_nullable_to_non_nullable
as int,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,componentMenu: freezed == componentMenu ? _self.componentMenu : componentMenu // ignore: cast_nullable_to_non_nullable
as MenuItemModel?,
  ));
}
/// Create a copy of BundlingItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MenuItemModelCopyWith<$Res>? get componentMenu {
    if (_self.componentMenu == null) {
    return null;
  }

  return $MenuItemModelCopyWith<$Res>(_self.componentMenu!, (value) {
    return _then(_self.copyWith(componentMenu: value));
  });
}
}


/// Adds pattern-matching-related methods to [BundlingItemModel].
extension BundlingItemModelPatterns on BundlingItemModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BundlingItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BundlingItemModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BundlingItemModel value)  $default,){
final _that = this;
switch (_that) {
case _BundlingItemModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BundlingItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _BundlingItemModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'bundle_item_id')  int? bundleItemId, @JsonKey(name: 'bundle_menu_id')  int? bundleMenuId, @JsonKey(name: 'component_menu_id')  int componentMenuId,  int qty, @JsonKey(name: 'component_menu')  MenuItemModel? componentMenu)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BundlingItemModel() when $default != null:
return $default(_that.bundleItemId,_that.bundleMenuId,_that.componentMenuId,_that.qty,_that.componentMenu);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'bundle_item_id')  int? bundleItemId, @JsonKey(name: 'bundle_menu_id')  int? bundleMenuId, @JsonKey(name: 'component_menu_id')  int componentMenuId,  int qty, @JsonKey(name: 'component_menu')  MenuItemModel? componentMenu)  $default,) {final _that = this;
switch (_that) {
case _BundlingItemModel():
return $default(_that.bundleItemId,_that.bundleMenuId,_that.componentMenuId,_that.qty,_that.componentMenu);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'bundle_item_id')  int? bundleItemId, @JsonKey(name: 'bundle_menu_id')  int? bundleMenuId, @JsonKey(name: 'component_menu_id')  int componentMenuId,  int qty, @JsonKey(name: 'component_menu')  MenuItemModel? componentMenu)?  $default,) {final _that = this;
switch (_that) {
case _BundlingItemModel() when $default != null:
return $default(_that.bundleItemId,_that.bundleMenuId,_that.componentMenuId,_that.qty,_that.componentMenu);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BundlingItemModel implements BundlingItemModel {
  const _BundlingItemModel({@JsonKey(name: 'bundle_item_id') this.bundleItemId, @JsonKey(name: 'bundle_menu_id') this.bundleMenuId, @JsonKey(name: 'component_menu_id') required this.componentMenuId, required this.qty, @JsonKey(name: 'component_menu') this.componentMenu});
  factory _BundlingItemModel.fromJson(Map<String, dynamic> json) => _$BundlingItemModelFromJson(json);

@override@JsonKey(name: 'bundle_item_id') final  int? bundleItemId;
@override@JsonKey(name: 'bundle_menu_id') final  int? bundleMenuId;
@override@JsonKey(name: 'component_menu_id') final  int componentMenuId;
@override final  int qty;
@override@JsonKey(name: 'component_menu') final  MenuItemModel? componentMenu;

/// Create a copy of BundlingItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BundlingItemModelCopyWith<_BundlingItemModel> get copyWith => __$BundlingItemModelCopyWithImpl<_BundlingItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BundlingItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BundlingItemModel&&(identical(other.bundleItemId, bundleItemId) || other.bundleItemId == bundleItemId)&&(identical(other.bundleMenuId, bundleMenuId) || other.bundleMenuId == bundleMenuId)&&(identical(other.componentMenuId, componentMenuId) || other.componentMenuId == componentMenuId)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.componentMenu, componentMenu) || other.componentMenu == componentMenu));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bundleItemId,bundleMenuId,componentMenuId,qty,componentMenu);

@override
String toString() {
  return 'BundlingItemModel(bundleItemId: $bundleItemId, bundleMenuId: $bundleMenuId, componentMenuId: $componentMenuId, qty: $qty, componentMenu: $componentMenu)';
}


}

/// @nodoc
abstract mixin class _$BundlingItemModelCopyWith<$Res> implements $BundlingItemModelCopyWith<$Res> {
  factory _$BundlingItemModelCopyWith(_BundlingItemModel value, $Res Function(_BundlingItemModel) _then) = __$BundlingItemModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'bundle_item_id') int? bundleItemId,@JsonKey(name: 'bundle_menu_id') int? bundleMenuId,@JsonKey(name: 'component_menu_id') int componentMenuId, int qty,@JsonKey(name: 'component_menu') MenuItemModel? componentMenu
});


@override $MenuItemModelCopyWith<$Res>? get componentMenu;

}
/// @nodoc
class __$BundlingItemModelCopyWithImpl<$Res>
    implements _$BundlingItemModelCopyWith<$Res> {
  __$BundlingItemModelCopyWithImpl(this._self, this._then);

  final _BundlingItemModel _self;
  final $Res Function(_BundlingItemModel) _then;

/// Create a copy of BundlingItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bundleItemId = freezed,Object? bundleMenuId = freezed,Object? componentMenuId = null,Object? qty = null,Object? componentMenu = freezed,}) {
  return _then(_BundlingItemModel(
bundleItemId: freezed == bundleItemId ? _self.bundleItemId : bundleItemId // ignore: cast_nullable_to_non_nullable
as int?,bundleMenuId: freezed == bundleMenuId ? _self.bundleMenuId : bundleMenuId // ignore: cast_nullable_to_non_nullable
as int?,componentMenuId: null == componentMenuId ? _self.componentMenuId : componentMenuId // ignore: cast_nullable_to_non_nullable
as int,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,componentMenu: freezed == componentMenu ? _self.componentMenu : componentMenu // ignore: cast_nullable_to_non_nullable
as MenuItemModel?,
  ));
}

/// Create a copy of BundlingItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MenuItemModelCopyWith<$Res>? get componentMenu {
    if (_self.componentMenu == null) {
    return null;
  }

  return $MenuItemModelCopyWith<$Res>(_self.componentMenu!, (value) {
    return _then(_self.copyWith(componentMenu: value));
  });
}
}


/// @nodoc
mixin _$MenuItemModel {

@JsonKey(name: 'menu_id') int get menuId;@JsonKey(name: 'kategori_id') int get kategoriId;@JsonKey(name: 'nama_menu') String get namaMenu; String? get deskripsi;@JsonKey(name: 'harga_dasar', fromJson: _toDouble) double get hargaDasar;@JsonKey(name: 'hpp_estimasi', fromJson: _toDoubleNullable) double? get hppEstimasi;@JsonKey(name: 'is_bundling', fromJson: _toBool) bool get isBundling;@JsonKey(name: 'is_tersedia', fromJson: _toBool) bool get isTersedia;@JsonKey(name: 'gambar_url') String? get gambarUrl; KategoriModel? get kategori; List<MenuVarianModel> get varians; List<ResepItemModel> get resep;@JsonKey(name: 'bundling_items') List<BundlingItemModel> get bundlingItems;
/// Create a copy of MenuItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuItemModelCopyWith<MenuItemModel> get copyWith => _$MenuItemModelCopyWithImpl<MenuItemModel>(this as MenuItemModel, _$identity);

  /// Serializes this MenuItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuItemModel&&(identical(other.menuId, menuId) || other.menuId == menuId)&&(identical(other.kategoriId, kategoriId) || other.kategoriId == kategoriId)&&(identical(other.namaMenu, namaMenu) || other.namaMenu == namaMenu)&&(identical(other.deskripsi, deskripsi) || other.deskripsi == deskripsi)&&(identical(other.hargaDasar, hargaDasar) || other.hargaDasar == hargaDasar)&&(identical(other.hppEstimasi, hppEstimasi) || other.hppEstimasi == hppEstimasi)&&(identical(other.isBundling, isBundling) || other.isBundling == isBundling)&&(identical(other.isTersedia, isTersedia) || other.isTersedia == isTersedia)&&(identical(other.gambarUrl, gambarUrl) || other.gambarUrl == gambarUrl)&&(identical(other.kategori, kategori) || other.kategori == kategori)&&const DeepCollectionEquality().equals(other.varians, varians)&&const DeepCollectionEquality().equals(other.resep, resep)&&const DeepCollectionEquality().equals(other.bundlingItems, bundlingItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,menuId,kategoriId,namaMenu,deskripsi,hargaDasar,hppEstimasi,isBundling,isTersedia,gambarUrl,kategori,const DeepCollectionEquality().hash(varians),const DeepCollectionEquality().hash(resep),const DeepCollectionEquality().hash(bundlingItems));

@override
String toString() {
  return 'MenuItemModel(menuId: $menuId, kategoriId: $kategoriId, namaMenu: $namaMenu, deskripsi: $deskripsi, hargaDasar: $hargaDasar, hppEstimasi: $hppEstimasi, isBundling: $isBundling, isTersedia: $isTersedia, gambarUrl: $gambarUrl, kategori: $kategori, varians: $varians, resep: $resep, bundlingItems: $bundlingItems)';
}


}

/// @nodoc
abstract mixin class $MenuItemModelCopyWith<$Res>  {
  factory $MenuItemModelCopyWith(MenuItemModel value, $Res Function(MenuItemModel) _then) = _$MenuItemModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'menu_id') int menuId,@JsonKey(name: 'kategori_id') int kategoriId,@JsonKey(name: 'nama_menu') String namaMenu, String? deskripsi,@JsonKey(name: 'harga_dasar', fromJson: _toDouble) double hargaDasar,@JsonKey(name: 'hpp_estimasi', fromJson: _toDoubleNullable) double? hppEstimasi,@JsonKey(name: 'is_bundling', fromJson: _toBool) bool isBundling,@JsonKey(name: 'is_tersedia', fromJson: _toBool) bool isTersedia,@JsonKey(name: 'gambar_url') String? gambarUrl, KategoriModel? kategori, List<MenuVarianModel> varians, List<ResepItemModel> resep,@JsonKey(name: 'bundling_items') List<BundlingItemModel> bundlingItems
});


$KategoriModelCopyWith<$Res>? get kategori;

}
/// @nodoc
class _$MenuItemModelCopyWithImpl<$Res>
    implements $MenuItemModelCopyWith<$Res> {
  _$MenuItemModelCopyWithImpl(this._self, this._then);

  final MenuItemModel _self;
  final $Res Function(MenuItemModel) _then;

/// Create a copy of MenuItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? menuId = null,Object? kategoriId = null,Object? namaMenu = null,Object? deskripsi = freezed,Object? hargaDasar = null,Object? hppEstimasi = freezed,Object? isBundling = null,Object? isTersedia = null,Object? gambarUrl = freezed,Object? kategori = freezed,Object? varians = null,Object? resep = null,Object? bundlingItems = null,}) {
  return _then(_self.copyWith(
menuId: null == menuId ? _self.menuId : menuId // ignore: cast_nullable_to_non_nullable
as int,kategoriId: null == kategoriId ? _self.kategoriId : kategoriId // ignore: cast_nullable_to_non_nullable
as int,namaMenu: null == namaMenu ? _self.namaMenu : namaMenu // ignore: cast_nullable_to_non_nullable
as String,deskripsi: freezed == deskripsi ? _self.deskripsi : deskripsi // ignore: cast_nullable_to_non_nullable
as String?,hargaDasar: null == hargaDasar ? _self.hargaDasar : hargaDasar // ignore: cast_nullable_to_non_nullable
as double,hppEstimasi: freezed == hppEstimasi ? _self.hppEstimasi : hppEstimasi // ignore: cast_nullable_to_non_nullable
as double?,isBundling: null == isBundling ? _self.isBundling : isBundling // ignore: cast_nullable_to_non_nullable
as bool,isTersedia: null == isTersedia ? _self.isTersedia : isTersedia // ignore: cast_nullable_to_non_nullable
as bool,gambarUrl: freezed == gambarUrl ? _self.gambarUrl : gambarUrl // ignore: cast_nullable_to_non_nullable
as String?,kategori: freezed == kategori ? _self.kategori : kategori // ignore: cast_nullable_to_non_nullable
as KategoriModel?,varians: null == varians ? _self.varians : varians // ignore: cast_nullable_to_non_nullable
as List<MenuVarianModel>,resep: null == resep ? _self.resep : resep // ignore: cast_nullable_to_non_nullable
as List<ResepItemModel>,bundlingItems: null == bundlingItems ? _self.bundlingItems : bundlingItems // ignore: cast_nullable_to_non_nullable
as List<BundlingItemModel>,
  ));
}
/// Create a copy of MenuItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KategoriModelCopyWith<$Res>? get kategori {
    if (_self.kategori == null) {
    return null;
  }

  return $KategoriModelCopyWith<$Res>(_self.kategori!, (value) {
    return _then(_self.copyWith(kategori: value));
  });
}
}


/// Adds pattern-matching-related methods to [MenuItemModel].
extension MenuItemModelPatterns on MenuItemModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuItemModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuItemModel value)  $default,){
final _that = this;
switch (_that) {
case _MenuItemModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _MenuItemModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'menu_id')  int menuId, @JsonKey(name: 'kategori_id')  int kategoriId, @JsonKey(name: 'nama_menu')  String namaMenu,  String? deskripsi, @JsonKey(name: 'harga_dasar', fromJson: _toDouble)  double hargaDasar, @JsonKey(name: 'hpp_estimasi', fromJson: _toDoubleNullable)  double? hppEstimasi, @JsonKey(name: 'is_bundling', fromJson: _toBool)  bool isBundling, @JsonKey(name: 'is_tersedia', fromJson: _toBool)  bool isTersedia, @JsonKey(name: 'gambar_url')  String? gambarUrl,  KategoriModel? kategori,  List<MenuVarianModel> varians,  List<ResepItemModel> resep, @JsonKey(name: 'bundling_items')  List<BundlingItemModel> bundlingItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuItemModel() when $default != null:
return $default(_that.menuId,_that.kategoriId,_that.namaMenu,_that.deskripsi,_that.hargaDasar,_that.hppEstimasi,_that.isBundling,_that.isTersedia,_that.gambarUrl,_that.kategori,_that.varians,_that.resep,_that.bundlingItems);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'menu_id')  int menuId, @JsonKey(name: 'kategori_id')  int kategoriId, @JsonKey(name: 'nama_menu')  String namaMenu,  String? deskripsi, @JsonKey(name: 'harga_dasar', fromJson: _toDouble)  double hargaDasar, @JsonKey(name: 'hpp_estimasi', fromJson: _toDoubleNullable)  double? hppEstimasi, @JsonKey(name: 'is_bundling', fromJson: _toBool)  bool isBundling, @JsonKey(name: 'is_tersedia', fromJson: _toBool)  bool isTersedia, @JsonKey(name: 'gambar_url')  String? gambarUrl,  KategoriModel? kategori,  List<MenuVarianModel> varians,  List<ResepItemModel> resep, @JsonKey(name: 'bundling_items')  List<BundlingItemModel> bundlingItems)  $default,) {final _that = this;
switch (_that) {
case _MenuItemModel():
return $default(_that.menuId,_that.kategoriId,_that.namaMenu,_that.deskripsi,_that.hargaDasar,_that.hppEstimasi,_that.isBundling,_that.isTersedia,_that.gambarUrl,_that.kategori,_that.varians,_that.resep,_that.bundlingItems);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'menu_id')  int menuId, @JsonKey(name: 'kategori_id')  int kategoriId, @JsonKey(name: 'nama_menu')  String namaMenu,  String? deskripsi, @JsonKey(name: 'harga_dasar', fromJson: _toDouble)  double hargaDasar, @JsonKey(name: 'hpp_estimasi', fromJson: _toDoubleNullable)  double? hppEstimasi, @JsonKey(name: 'is_bundling', fromJson: _toBool)  bool isBundling, @JsonKey(name: 'is_tersedia', fromJson: _toBool)  bool isTersedia, @JsonKey(name: 'gambar_url')  String? gambarUrl,  KategoriModel? kategori,  List<MenuVarianModel> varians,  List<ResepItemModel> resep, @JsonKey(name: 'bundling_items')  List<BundlingItemModel> bundlingItems)?  $default,) {final _that = this;
switch (_that) {
case _MenuItemModel() when $default != null:
return $default(_that.menuId,_that.kategoriId,_that.namaMenu,_that.deskripsi,_that.hargaDasar,_that.hppEstimasi,_that.isBundling,_that.isTersedia,_that.gambarUrl,_that.kategori,_that.varians,_that.resep,_that.bundlingItems);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MenuItemModel implements MenuItemModel {
  const _MenuItemModel({@JsonKey(name: 'menu_id') required this.menuId, @JsonKey(name: 'kategori_id') required this.kategoriId, @JsonKey(name: 'nama_menu') required this.namaMenu, this.deskripsi, @JsonKey(name: 'harga_dasar', fromJson: _toDouble) this.hargaDasar = 0, @JsonKey(name: 'hpp_estimasi', fromJson: _toDoubleNullable) this.hppEstimasi, @JsonKey(name: 'is_bundling', fromJson: _toBool) this.isBundling = false, @JsonKey(name: 'is_tersedia', fromJson: _toBool) this.isTersedia = true, @JsonKey(name: 'gambar_url') this.gambarUrl, this.kategori, final  List<MenuVarianModel> varians = const [], final  List<ResepItemModel> resep = const [], @JsonKey(name: 'bundling_items') final  List<BundlingItemModel> bundlingItems = const []}): _varians = varians,_resep = resep,_bundlingItems = bundlingItems;
  factory _MenuItemModel.fromJson(Map<String, dynamic> json) => _$MenuItemModelFromJson(json);

@override@JsonKey(name: 'menu_id') final  int menuId;
@override@JsonKey(name: 'kategori_id') final  int kategoriId;
@override@JsonKey(name: 'nama_menu') final  String namaMenu;
@override final  String? deskripsi;
@override@JsonKey(name: 'harga_dasar', fromJson: _toDouble) final  double hargaDasar;
@override@JsonKey(name: 'hpp_estimasi', fromJson: _toDoubleNullable) final  double? hppEstimasi;
@override@JsonKey(name: 'is_bundling', fromJson: _toBool) final  bool isBundling;
@override@JsonKey(name: 'is_tersedia', fromJson: _toBool) final  bool isTersedia;
@override@JsonKey(name: 'gambar_url') final  String? gambarUrl;
@override final  KategoriModel? kategori;
 final  List<MenuVarianModel> _varians;
@override@JsonKey() List<MenuVarianModel> get varians {
  if (_varians is EqualUnmodifiableListView) return _varians;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_varians);
}

 final  List<ResepItemModel> _resep;
@override@JsonKey() List<ResepItemModel> get resep {
  if (_resep is EqualUnmodifiableListView) return _resep;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_resep);
}

 final  List<BundlingItemModel> _bundlingItems;
@override@JsonKey(name: 'bundling_items') List<BundlingItemModel> get bundlingItems {
  if (_bundlingItems is EqualUnmodifiableListView) return _bundlingItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bundlingItems);
}


/// Create a copy of MenuItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuItemModelCopyWith<_MenuItemModel> get copyWith => __$MenuItemModelCopyWithImpl<_MenuItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MenuItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuItemModel&&(identical(other.menuId, menuId) || other.menuId == menuId)&&(identical(other.kategoriId, kategoriId) || other.kategoriId == kategoriId)&&(identical(other.namaMenu, namaMenu) || other.namaMenu == namaMenu)&&(identical(other.deskripsi, deskripsi) || other.deskripsi == deskripsi)&&(identical(other.hargaDasar, hargaDasar) || other.hargaDasar == hargaDasar)&&(identical(other.hppEstimasi, hppEstimasi) || other.hppEstimasi == hppEstimasi)&&(identical(other.isBundling, isBundling) || other.isBundling == isBundling)&&(identical(other.isTersedia, isTersedia) || other.isTersedia == isTersedia)&&(identical(other.gambarUrl, gambarUrl) || other.gambarUrl == gambarUrl)&&(identical(other.kategori, kategori) || other.kategori == kategori)&&const DeepCollectionEquality().equals(other._varians, _varians)&&const DeepCollectionEquality().equals(other._resep, _resep)&&const DeepCollectionEquality().equals(other._bundlingItems, _bundlingItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,menuId,kategoriId,namaMenu,deskripsi,hargaDasar,hppEstimasi,isBundling,isTersedia,gambarUrl,kategori,const DeepCollectionEquality().hash(_varians),const DeepCollectionEquality().hash(_resep),const DeepCollectionEquality().hash(_bundlingItems));

@override
String toString() {
  return 'MenuItemModel(menuId: $menuId, kategoriId: $kategoriId, namaMenu: $namaMenu, deskripsi: $deskripsi, hargaDasar: $hargaDasar, hppEstimasi: $hppEstimasi, isBundling: $isBundling, isTersedia: $isTersedia, gambarUrl: $gambarUrl, kategori: $kategori, varians: $varians, resep: $resep, bundlingItems: $bundlingItems)';
}


}

/// @nodoc
abstract mixin class _$MenuItemModelCopyWith<$Res> implements $MenuItemModelCopyWith<$Res> {
  factory _$MenuItemModelCopyWith(_MenuItemModel value, $Res Function(_MenuItemModel) _then) = __$MenuItemModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'menu_id') int menuId,@JsonKey(name: 'kategori_id') int kategoriId,@JsonKey(name: 'nama_menu') String namaMenu, String? deskripsi,@JsonKey(name: 'harga_dasar', fromJson: _toDouble) double hargaDasar,@JsonKey(name: 'hpp_estimasi', fromJson: _toDoubleNullable) double? hppEstimasi,@JsonKey(name: 'is_bundling', fromJson: _toBool) bool isBundling,@JsonKey(name: 'is_tersedia', fromJson: _toBool) bool isTersedia,@JsonKey(name: 'gambar_url') String? gambarUrl, KategoriModel? kategori, List<MenuVarianModel> varians, List<ResepItemModel> resep,@JsonKey(name: 'bundling_items') List<BundlingItemModel> bundlingItems
});


@override $KategoriModelCopyWith<$Res>? get kategori;

}
/// @nodoc
class __$MenuItemModelCopyWithImpl<$Res>
    implements _$MenuItemModelCopyWith<$Res> {
  __$MenuItemModelCopyWithImpl(this._self, this._then);

  final _MenuItemModel _self;
  final $Res Function(_MenuItemModel) _then;

/// Create a copy of MenuItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? menuId = null,Object? kategoriId = null,Object? namaMenu = null,Object? deskripsi = freezed,Object? hargaDasar = null,Object? hppEstimasi = freezed,Object? isBundling = null,Object? isTersedia = null,Object? gambarUrl = freezed,Object? kategori = freezed,Object? varians = null,Object? resep = null,Object? bundlingItems = null,}) {
  return _then(_MenuItemModel(
menuId: null == menuId ? _self.menuId : menuId // ignore: cast_nullable_to_non_nullable
as int,kategoriId: null == kategoriId ? _self.kategoriId : kategoriId // ignore: cast_nullable_to_non_nullable
as int,namaMenu: null == namaMenu ? _self.namaMenu : namaMenu // ignore: cast_nullable_to_non_nullable
as String,deskripsi: freezed == deskripsi ? _self.deskripsi : deskripsi // ignore: cast_nullable_to_non_nullable
as String?,hargaDasar: null == hargaDasar ? _self.hargaDasar : hargaDasar // ignore: cast_nullable_to_non_nullable
as double,hppEstimasi: freezed == hppEstimasi ? _self.hppEstimasi : hppEstimasi // ignore: cast_nullable_to_non_nullable
as double?,isBundling: null == isBundling ? _self.isBundling : isBundling // ignore: cast_nullable_to_non_nullable
as bool,isTersedia: null == isTersedia ? _self.isTersedia : isTersedia // ignore: cast_nullable_to_non_nullable
as bool,gambarUrl: freezed == gambarUrl ? _self.gambarUrl : gambarUrl // ignore: cast_nullable_to_non_nullable
as String?,kategori: freezed == kategori ? _self.kategori : kategori // ignore: cast_nullable_to_non_nullable
as KategoriModel?,varians: null == varians ? _self._varians : varians // ignore: cast_nullable_to_non_nullable
as List<MenuVarianModel>,resep: null == resep ? _self._resep : resep // ignore: cast_nullable_to_non_nullable
as List<ResepItemModel>,bundlingItems: null == bundlingItems ? _self._bundlingItems : bundlingItems // ignore: cast_nullable_to_non_nullable
as List<BundlingItemModel>,
  ));
}

/// Create a copy of MenuItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KategoriModelCopyWith<$Res>? get kategori {
    if (_self.kategori == null) {
    return null;
  }

  return $KategoriModelCopyWith<$Res>(_self.kategori!, (value) {
    return _then(_self.copyWith(kategori: value));
  });
}
}


/// @nodoc
mixin _$PemasokModel {

@JsonKey(name: 'pemasok_id') int get pemasokId;@JsonKey(name: 'nama_pemasok') String get namaPemasok;@JsonKey(name: 'no_telepon') String? get noTelepon; String? get alamat; String? get catatan;
/// Create a copy of PemasokModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PemasokModelCopyWith<PemasokModel> get copyWith => _$PemasokModelCopyWithImpl<PemasokModel>(this as PemasokModel, _$identity);

  /// Serializes this PemasokModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PemasokModel&&(identical(other.pemasokId, pemasokId) || other.pemasokId == pemasokId)&&(identical(other.namaPemasok, namaPemasok) || other.namaPemasok == namaPemasok)&&(identical(other.noTelepon, noTelepon) || other.noTelepon == noTelepon)&&(identical(other.alamat, alamat) || other.alamat == alamat)&&(identical(other.catatan, catatan) || other.catatan == catatan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pemasokId,namaPemasok,noTelepon,alamat,catatan);

@override
String toString() {
  return 'PemasokModel(pemasokId: $pemasokId, namaPemasok: $namaPemasok, noTelepon: $noTelepon, alamat: $alamat, catatan: $catatan)';
}


}

/// @nodoc
abstract mixin class $PemasokModelCopyWith<$Res>  {
  factory $PemasokModelCopyWith(PemasokModel value, $Res Function(PemasokModel) _then) = _$PemasokModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'pemasok_id') int pemasokId,@JsonKey(name: 'nama_pemasok') String namaPemasok,@JsonKey(name: 'no_telepon') String? noTelepon, String? alamat, String? catatan
});




}
/// @nodoc
class _$PemasokModelCopyWithImpl<$Res>
    implements $PemasokModelCopyWith<$Res> {
  _$PemasokModelCopyWithImpl(this._self, this._then);

  final PemasokModel _self;
  final $Res Function(PemasokModel) _then;

/// Create a copy of PemasokModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pemasokId = null,Object? namaPemasok = null,Object? noTelepon = freezed,Object? alamat = freezed,Object? catatan = freezed,}) {
  return _then(_self.copyWith(
pemasokId: null == pemasokId ? _self.pemasokId : pemasokId // ignore: cast_nullable_to_non_nullable
as int,namaPemasok: null == namaPemasok ? _self.namaPemasok : namaPemasok // ignore: cast_nullable_to_non_nullable
as String,noTelepon: freezed == noTelepon ? _self.noTelepon : noTelepon // ignore: cast_nullable_to_non_nullable
as String?,alamat: freezed == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PemasokModel].
extension PemasokModelPatterns on PemasokModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PemasokModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PemasokModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PemasokModel value)  $default,){
final _that = this;
switch (_that) {
case _PemasokModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PemasokModel value)?  $default,){
final _that = this;
switch (_that) {
case _PemasokModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'pemasok_id')  int pemasokId, @JsonKey(name: 'nama_pemasok')  String namaPemasok, @JsonKey(name: 'no_telepon')  String? noTelepon,  String? alamat,  String? catatan)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PemasokModel() when $default != null:
return $default(_that.pemasokId,_that.namaPemasok,_that.noTelepon,_that.alamat,_that.catatan);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'pemasok_id')  int pemasokId, @JsonKey(name: 'nama_pemasok')  String namaPemasok, @JsonKey(name: 'no_telepon')  String? noTelepon,  String? alamat,  String? catatan)  $default,) {final _that = this;
switch (_that) {
case _PemasokModel():
return $default(_that.pemasokId,_that.namaPemasok,_that.noTelepon,_that.alamat,_that.catatan);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'pemasok_id')  int pemasokId, @JsonKey(name: 'nama_pemasok')  String namaPemasok, @JsonKey(name: 'no_telepon')  String? noTelepon,  String? alamat,  String? catatan)?  $default,) {final _that = this;
switch (_that) {
case _PemasokModel() when $default != null:
return $default(_that.pemasokId,_that.namaPemasok,_that.noTelepon,_that.alamat,_that.catatan);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PemasokModel implements PemasokModel {
  const _PemasokModel({@JsonKey(name: 'pemasok_id') required this.pemasokId, @JsonKey(name: 'nama_pemasok') required this.namaPemasok, @JsonKey(name: 'no_telepon') this.noTelepon, this.alamat, this.catatan});
  factory _PemasokModel.fromJson(Map<String, dynamic> json) => _$PemasokModelFromJson(json);

@override@JsonKey(name: 'pemasok_id') final  int pemasokId;
@override@JsonKey(name: 'nama_pemasok') final  String namaPemasok;
@override@JsonKey(name: 'no_telepon') final  String? noTelepon;
@override final  String? alamat;
@override final  String? catatan;

/// Create a copy of PemasokModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PemasokModelCopyWith<_PemasokModel> get copyWith => __$PemasokModelCopyWithImpl<_PemasokModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PemasokModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PemasokModel&&(identical(other.pemasokId, pemasokId) || other.pemasokId == pemasokId)&&(identical(other.namaPemasok, namaPemasok) || other.namaPemasok == namaPemasok)&&(identical(other.noTelepon, noTelepon) || other.noTelepon == noTelepon)&&(identical(other.alamat, alamat) || other.alamat == alamat)&&(identical(other.catatan, catatan) || other.catatan == catatan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pemasokId,namaPemasok,noTelepon,alamat,catatan);

@override
String toString() {
  return 'PemasokModel(pemasokId: $pemasokId, namaPemasok: $namaPemasok, noTelepon: $noTelepon, alamat: $alamat, catatan: $catatan)';
}


}

/// @nodoc
abstract mixin class _$PemasokModelCopyWith<$Res> implements $PemasokModelCopyWith<$Res> {
  factory _$PemasokModelCopyWith(_PemasokModel value, $Res Function(_PemasokModel) _then) = __$PemasokModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'pemasok_id') int pemasokId,@JsonKey(name: 'nama_pemasok') String namaPemasok,@JsonKey(name: 'no_telepon') String? noTelepon, String? alamat, String? catatan
});




}
/// @nodoc
class __$PemasokModelCopyWithImpl<$Res>
    implements _$PemasokModelCopyWith<$Res> {
  __$PemasokModelCopyWithImpl(this._self, this._then);

  final _PemasokModel _self;
  final $Res Function(_PemasokModel) _then;

/// Create a copy of PemasokModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pemasokId = null,Object? namaPemasok = null,Object? noTelepon = freezed,Object? alamat = freezed,Object? catatan = freezed,}) {
  return _then(_PemasokModel(
pemasokId: null == pemasokId ? _self.pemasokId : pemasokId // ignore: cast_nullable_to_non_nullable
as int,namaPemasok: null == namaPemasok ? _self.namaPemasok : namaPemasok // ignore: cast_nullable_to_non_nullable
as String,noTelepon: freezed == noTelepon ? _self.noTelepon : noTelepon // ignore: cast_nullable_to_non_nullable
as String?,alamat: freezed == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$RiwayatHargaModel {

@JsonKey(name: 'price_log_id') int get priceLogId;@JsonKey(name: 'bahan_id') int get bahanId;@JsonKey(name: 'pemasok_id') int? get pemasokId;@JsonKey(name: 'sumber_harga') String get sumberHarga;@JsonKey(name: 'tanggal_catat') String get tanggalCatat;@JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble) double get hargaPerSatuanDasar;@JsonKey(name: 'qty_beli', fromJson: _toDoubleNullable) double? get qtyBeli;@JsonKey(name: 'total_belanja', fromJson: _toDoubleNullable) double? get totalBelanja; PemasokModel? get pemasok;
/// Create a copy of RiwayatHargaModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RiwayatHargaModelCopyWith<RiwayatHargaModel> get copyWith => _$RiwayatHargaModelCopyWithImpl<RiwayatHargaModel>(this as RiwayatHargaModel, _$identity);

  /// Serializes this RiwayatHargaModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RiwayatHargaModel&&(identical(other.priceLogId, priceLogId) || other.priceLogId == priceLogId)&&(identical(other.bahanId, bahanId) || other.bahanId == bahanId)&&(identical(other.pemasokId, pemasokId) || other.pemasokId == pemasokId)&&(identical(other.sumberHarga, sumberHarga) || other.sumberHarga == sumberHarga)&&(identical(other.tanggalCatat, tanggalCatat) || other.tanggalCatat == tanggalCatat)&&(identical(other.hargaPerSatuanDasar, hargaPerSatuanDasar) || other.hargaPerSatuanDasar == hargaPerSatuanDasar)&&(identical(other.qtyBeli, qtyBeli) || other.qtyBeli == qtyBeli)&&(identical(other.totalBelanja, totalBelanja) || other.totalBelanja == totalBelanja)&&(identical(other.pemasok, pemasok) || other.pemasok == pemasok));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,priceLogId,bahanId,pemasokId,sumberHarga,tanggalCatat,hargaPerSatuanDasar,qtyBeli,totalBelanja,pemasok);

@override
String toString() {
  return 'RiwayatHargaModel(priceLogId: $priceLogId, bahanId: $bahanId, pemasokId: $pemasokId, sumberHarga: $sumberHarga, tanggalCatat: $tanggalCatat, hargaPerSatuanDasar: $hargaPerSatuanDasar, qtyBeli: $qtyBeli, totalBelanja: $totalBelanja, pemasok: $pemasok)';
}


}

/// @nodoc
abstract mixin class $RiwayatHargaModelCopyWith<$Res>  {
  factory $RiwayatHargaModelCopyWith(RiwayatHargaModel value, $Res Function(RiwayatHargaModel) _then) = _$RiwayatHargaModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'price_log_id') int priceLogId,@JsonKey(name: 'bahan_id') int bahanId,@JsonKey(name: 'pemasok_id') int? pemasokId,@JsonKey(name: 'sumber_harga') String sumberHarga,@JsonKey(name: 'tanggal_catat') String tanggalCatat,@JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble) double hargaPerSatuanDasar,@JsonKey(name: 'qty_beli', fromJson: _toDoubleNullable) double? qtyBeli,@JsonKey(name: 'total_belanja', fromJson: _toDoubleNullable) double? totalBelanja, PemasokModel? pemasok
});


$PemasokModelCopyWith<$Res>? get pemasok;

}
/// @nodoc
class _$RiwayatHargaModelCopyWithImpl<$Res>
    implements $RiwayatHargaModelCopyWith<$Res> {
  _$RiwayatHargaModelCopyWithImpl(this._self, this._then);

  final RiwayatHargaModel _self;
  final $Res Function(RiwayatHargaModel) _then;

/// Create a copy of RiwayatHargaModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? priceLogId = null,Object? bahanId = null,Object? pemasokId = freezed,Object? sumberHarga = null,Object? tanggalCatat = null,Object? hargaPerSatuanDasar = null,Object? qtyBeli = freezed,Object? totalBelanja = freezed,Object? pemasok = freezed,}) {
  return _then(_self.copyWith(
priceLogId: null == priceLogId ? _self.priceLogId : priceLogId // ignore: cast_nullable_to_non_nullable
as int,bahanId: null == bahanId ? _self.bahanId : bahanId // ignore: cast_nullable_to_non_nullable
as int,pemasokId: freezed == pemasokId ? _self.pemasokId : pemasokId // ignore: cast_nullable_to_non_nullable
as int?,sumberHarga: null == sumberHarga ? _self.sumberHarga : sumberHarga // ignore: cast_nullable_to_non_nullable
as String,tanggalCatat: null == tanggalCatat ? _self.tanggalCatat : tanggalCatat // ignore: cast_nullable_to_non_nullable
as String,hargaPerSatuanDasar: null == hargaPerSatuanDasar ? _self.hargaPerSatuanDasar : hargaPerSatuanDasar // ignore: cast_nullable_to_non_nullable
as double,qtyBeli: freezed == qtyBeli ? _self.qtyBeli : qtyBeli // ignore: cast_nullable_to_non_nullable
as double?,totalBelanja: freezed == totalBelanja ? _self.totalBelanja : totalBelanja // ignore: cast_nullable_to_non_nullable
as double?,pemasok: freezed == pemasok ? _self.pemasok : pemasok // ignore: cast_nullable_to_non_nullable
as PemasokModel?,
  ));
}
/// Create a copy of RiwayatHargaModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PemasokModelCopyWith<$Res>? get pemasok {
    if (_self.pemasok == null) {
    return null;
  }

  return $PemasokModelCopyWith<$Res>(_self.pemasok!, (value) {
    return _then(_self.copyWith(pemasok: value));
  });
}
}


/// Adds pattern-matching-related methods to [RiwayatHargaModel].
extension RiwayatHargaModelPatterns on RiwayatHargaModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RiwayatHargaModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RiwayatHargaModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RiwayatHargaModel value)  $default,){
final _that = this;
switch (_that) {
case _RiwayatHargaModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RiwayatHargaModel value)?  $default,){
final _that = this;
switch (_that) {
case _RiwayatHargaModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'price_log_id')  int priceLogId, @JsonKey(name: 'bahan_id')  int bahanId, @JsonKey(name: 'pemasok_id')  int? pemasokId, @JsonKey(name: 'sumber_harga')  String sumberHarga, @JsonKey(name: 'tanggal_catat')  String tanggalCatat, @JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble)  double hargaPerSatuanDasar, @JsonKey(name: 'qty_beli', fromJson: _toDoubleNullable)  double? qtyBeli, @JsonKey(name: 'total_belanja', fromJson: _toDoubleNullable)  double? totalBelanja,  PemasokModel? pemasok)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RiwayatHargaModel() when $default != null:
return $default(_that.priceLogId,_that.bahanId,_that.pemasokId,_that.sumberHarga,_that.tanggalCatat,_that.hargaPerSatuanDasar,_that.qtyBeli,_that.totalBelanja,_that.pemasok);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'price_log_id')  int priceLogId, @JsonKey(name: 'bahan_id')  int bahanId, @JsonKey(name: 'pemasok_id')  int? pemasokId, @JsonKey(name: 'sumber_harga')  String sumberHarga, @JsonKey(name: 'tanggal_catat')  String tanggalCatat, @JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble)  double hargaPerSatuanDasar, @JsonKey(name: 'qty_beli', fromJson: _toDoubleNullable)  double? qtyBeli, @JsonKey(name: 'total_belanja', fromJson: _toDoubleNullable)  double? totalBelanja,  PemasokModel? pemasok)  $default,) {final _that = this;
switch (_that) {
case _RiwayatHargaModel():
return $default(_that.priceLogId,_that.bahanId,_that.pemasokId,_that.sumberHarga,_that.tanggalCatat,_that.hargaPerSatuanDasar,_that.qtyBeli,_that.totalBelanja,_that.pemasok);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'price_log_id')  int priceLogId, @JsonKey(name: 'bahan_id')  int bahanId, @JsonKey(name: 'pemasok_id')  int? pemasokId, @JsonKey(name: 'sumber_harga')  String sumberHarga, @JsonKey(name: 'tanggal_catat')  String tanggalCatat, @JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble)  double hargaPerSatuanDasar, @JsonKey(name: 'qty_beli', fromJson: _toDoubleNullable)  double? qtyBeli, @JsonKey(name: 'total_belanja', fromJson: _toDoubleNullable)  double? totalBelanja,  PemasokModel? pemasok)?  $default,) {final _that = this;
switch (_that) {
case _RiwayatHargaModel() when $default != null:
return $default(_that.priceLogId,_that.bahanId,_that.pemasokId,_that.sumberHarga,_that.tanggalCatat,_that.hargaPerSatuanDasar,_that.qtyBeli,_that.totalBelanja,_that.pemasok);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RiwayatHargaModel implements RiwayatHargaModel {
  const _RiwayatHargaModel({@JsonKey(name: 'price_log_id') required this.priceLogId, @JsonKey(name: 'bahan_id') required this.bahanId, @JsonKey(name: 'pemasok_id') this.pemasokId, @JsonKey(name: 'sumber_harga') required this.sumberHarga, @JsonKey(name: 'tanggal_catat') required this.tanggalCatat, @JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble) required this.hargaPerSatuanDasar, @JsonKey(name: 'qty_beli', fromJson: _toDoubleNullable) this.qtyBeli, @JsonKey(name: 'total_belanja', fromJson: _toDoubleNullable) this.totalBelanja, this.pemasok});
  factory _RiwayatHargaModel.fromJson(Map<String, dynamic> json) => _$RiwayatHargaModelFromJson(json);

@override@JsonKey(name: 'price_log_id') final  int priceLogId;
@override@JsonKey(name: 'bahan_id') final  int bahanId;
@override@JsonKey(name: 'pemasok_id') final  int? pemasokId;
@override@JsonKey(name: 'sumber_harga') final  String sumberHarga;
@override@JsonKey(name: 'tanggal_catat') final  String tanggalCatat;
@override@JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble) final  double hargaPerSatuanDasar;
@override@JsonKey(name: 'qty_beli', fromJson: _toDoubleNullable) final  double? qtyBeli;
@override@JsonKey(name: 'total_belanja', fromJson: _toDoubleNullable) final  double? totalBelanja;
@override final  PemasokModel? pemasok;

/// Create a copy of RiwayatHargaModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RiwayatHargaModelCopyWith<_RiwayatHargaModel> get copyWith => __$RiwayatHargaModelCopyWithImpl<_RiwayatHargaModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RiwayatHargaModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RiwayatHargaModel&&(identical(other.priceLogId, priceLogId) || other.priceLogId == priceLogId)&&(identical(other.bahanId, bahanId) || other.bahanId == bahanId)&&(identical(other.pemasokId, pemasokId) || other.pemasokId == pemasokId)&&(identical(other.sumberHarga, sumberHarga) || other.sumberHarga == sumberHarga)&&(identical(other.tanggalCatat, tanggalCatat) || other.tanggalCatat == tanggalCatat)&&(identical(other.hargaPerSatuanDasar, hargaPerSatuanDasar) || other.hargaPerSatuanDasar == hargaPerSatuanDasar)&&(identical(other.qtyBeli, qtyBeli) || other.qtyBeli == qtyBeli)&&(identical(other.totalBelanja, totalBelanja) || other.totalBelanja == totalBelanja)&&(identical(other.pemasok, pemasok) || other.pemasok == pemasok));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,priceLogId,bahanId,pemasokId,sumberHarga,tanggalCatat,hargaPerSatuanDasar,qtyBeli,totalBelanja,pemasok);

@override
String toString() {
  return 'RiwayatHargaModel(priceLogId: $priceLogId, bahanId: $bahanId, pemasokId: $pemasokId, sumberHarga: $sumberHarga, tanggalCatat: $tanggalCatat, hargaPerSatuanDasar: $hargaPerSatuanDasar, qtyBeli: $qtyBeli, totalBelanja: $totalBelanja, pemasok: $pemasok)';
}


}

/// @nodoc
abstract mixin class _$RiwayatHargaModelCopyWith<$Res> implements $RiwayatHargaModelCopyWith<$Res> {
  factory _$RiwayatHargaModelCopyWith(_RiwayatHargaModel value, $Res Function(_RiwayatHargaModel) _then) = __$RiwayatHargaModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'price_log_id') int priceLogId,@JsonKey(name: 'bahan_id') int bahanId,@JsonKey(name: 'pemasok_id') int? pemasokId,@JsonKey(name: 'sumber_harga') String sumberHarga,@JsonKey(name: 'tanggal_catat') String tanggalCatat,@JsonKey(name: 'harga_per_satuan_dasar', fromJson: _toDouble) double hargaPerSatuanDasar,@JsonKey(name: 'qty_beli', fromJson: _toDoubleNullable) double? qtyBeli,@JsonKey(name: 'total_belanja', fromJson: _toDoubleNullable) double? totalBelanja, PemasokModel? pemasok
});


@override $PemasokModelCopyWith<$Res>? get pemasok;

}
/// @nodoc
class __$RiwayatHargaModelCopyWithImpl<$Res>
    implements _$RiwayatHargaModelCopyWith<$Res> {
  __$RiwayatHargaModelCopyWithImpl(this._self, this._then);

  final _RiwayatHargaModel _self;
  final $Res Function(_RiwayatHargaModel) _then;

/// Create a copy of RiwayatHargaModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? priceLogId = null,Object? bahanId = null,Object? pemasokId = freezed,Object? sumberHarga = null,Object? tanggalCatat = null,Object? hargaPerSatuanDasar = null,Object? qtyBeli = freezed,Object? totalBelanja = freezed,Object? pemasok = freezed,}) {
  return _then(_RiwayatHargaModel(
priceLogId: null == priceLogId ? _self.priceLogId : priceLogId // ignore: cast_nullable_to_non_nullable
as int,bahanId: null == bahanId ? _self.bahanId : bahanId // ignore: cast_nullable_to_non_nullable
as int,pemasokId: freezed == pemasokId ? _self.pemasokId : pemasokId // ignore: cast_nullable_to_non_nullable
as int?,sumberHarga: null == sumberHarga ? _self.sumberHarga : sumberHarga // ignore: cast_nullable_to_non_nullable
as String,tanggalCatat: null == tanggalCatat ? _self.tanggalCatat : tanggalCatat // ignore: cast_nullable_to_non_nullable
as String,hargaPerSatuanDasar: null == hargaPerSatuanDasar ? _self.hargaPerSatuanDasar : hargaPerSatuanDasar // ignore: cast_nullable_to_non_nullable
as double,qtyBeli: freezed == qtyBeli ? _self.qtyBeli : qtyBeli // ignore: cast_nullable_to_non_nullable
as double?,totalBelanja: freezed == totalBelanja ? _self.totalBelanja : totalBelanja // ignore: cast_nullable_to_non_nullable
as double?,pemasok: freezed == pemasok ? _self.pemasok : pemasok // ignore: cast_nullable_to_non_nullable
as PemasokModel?,
  ));
}

/// Create a copy of RiwayatHargaModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PemasokModelCopyWith<$Res>? get pemasok {
    if (_self.pemasok == null) {
    return null;
  }

  return $PemasokModelCopyWith<$Res>(_self.pemasok!, (value) {
    return _then(_self.copyWith(pemasok: value));
  });
}
}


/// @nodoc
mixin _$MejaModel {

@JsonKey(name: 'meja_id') int get mejaId;@JsonKey(name: 'nomor_meja') String get nomorMeja;@JsonKey(name: 'kode_qr') String get kodeQr; int get kapasitas;@JsonKey(name: 'status_meja') String get statusMeja;
/// Create a copy of MejaModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MejaModelCopyWith<MejaModel> get copyWith => _$MejaModelCopyWithImpl<MejaModel>(this as MejaModel, _$identity);

  /// Serializes this MejaModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MejaModel&&(identical(other.mejaId, mejaId) || other.mejaId == mejaId)&&(identical(other.nomorMeja, nomorMeja) || other.nomorMeja == nomorMeja)&&(identical(other.kodeQr, kodeQr) || other.kodeQr == kodeQr)&&(identical(other.kapasitas, kapasitas) || other.kapasitas == kapasitas)&&(identical(other.statusMeja, statusMeja) || other.statusMeja == statusMeja));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mejaId,nomorMeja,kodeQr,kapasitas,statusMeja);

@override
String toString() {
  return 'MejaModel(mejaId: $mejaId, nomorMeja: $nomorMeja, kodeQr: $kodeQr, kapasitas: $kapasitas, statusMeja: $statusMeja)';
}


}

/// @nodoc
abstract mixin class $MejaModelCopyWith<$Res>  {
  factory $MejaModelCopyWith(MejaModel value, $Res Function(MejaModel) _then) = _$MejaModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'meja_id') int mejaId,@JsonKey(name: 'nomor_meja') String nomorMeja,@JsonKey(name: 'kode_qr') String kodeQr, int kapasitas,@JsonKey(name: 'status_meja') String statusMeja
});




}
/// @nodoc
class _$MejaModelCopyWithImpl<$Res>
    implements $MejaModelCopyWith<$Res> {
  _$MejaModelCopyWithImpl(this._self, this._then);

  final MejaModel _self;
  final $Res Function(MejaModel) _then;

/// Create a copy of MejaModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mejaId = null,Object? nomorMeja = null,Object? kodeQr = null,Object? kapasitas = null,Object? statusMeja = null,}) {
  return _then(_self.copyWith(
mejaId: null == mejaId ? _self.mejaId : mejaId // ignore: cast_nullable_to_non_nullable
as int,nomorMeja: null == nomorMeja ? _self.nomorMeja : nomorMeja // ignore: cast_nullable_to_non_nullable
as String,kodeQr: null == kodeQr ? _self.kodeQr : kodeQr // ignore: cast_nullable_to_non_nullable
as String,kapasitas: null == kapasitas ? _self.kapasitas : kapasitas // ignore: cast_nullable_to_non_nullable
as int,statusMeja: null == statusMeja ? _self.statusMeja : statusMeja // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MejaModel].
extension MejaModelPatterns on MejaModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MejaModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MejaModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MejaModel value)  $default,){
final _that = this;
switch (_that) {
case _MejaModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MejaModel value)?  $default,){
final _that = this;
switch (_that) {
case _MejaModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'meja_id')  int mejaId, @JsonKey(name: 'nomor_meja')  String nomorMeja, @JsonKey(name: 'kode_qr')  String kodeQr,  int kapasitas, @JsonKey(name: 'status_meja')  String statusMeja)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MejaModel() when $default != null:
return $default(_that.mejaId,_that.nomorMeja,_that.kodeQr,_that.kapasitas,_that.statusMeja);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'meja_id')  int mejaId, @JsonKey(name: 'nomor_meja')  String nomorMeja, @JsonKey(name: 'kode_qr')  String kodeQr,  int kapasitas, @JsonKey(name: 'status_meja')  String statusMeja)  $default,) {final _that = this;
switch (_that) {
case _MejaModel():
return $default(_that.mejaId,_that.nomorMeja,_that.kodeQr,_that.kapasitas,_that.statusMeja);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'meja_id')  int mejaId, @JsonKey(name: 'nomor_meja')  String nomorMeja, @JsonKey(name: 'kode_qr')  String kodeQr,  int kapasitas, @JsonKey(name: 'status_meja')  String statusMeja)?  $default,) {final _that = this;
switch (_that) {
case _MejaModel() when $default != null:
return $default(_that.mejaId,_that.nomorMeja,_that.kodeQr,_that.kapasitas,_that.statusMeja);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MejaModel implements MejaModel {
  const _MejaModel({@JsonKey(name: 'meja_id') required this.mejaId, @JsonKey(name: 'nomor_meja') required this.nomorMeja, @JsonKey(name: 'kode_qr') required this.kodeQr, this.kapasitas = 4, @JsonKey(name: 'status_meja') this.statusMeja = 'tersedia'});
  factory _MejaModel.fromJson(Map<String, dynamic> json) => _$MejaModelFromJson(json);

@override@JsonKey(name: 'meja_id') final  int mejaId;
@override@JsonKey(name: 'nomor_meja') final  String nomorMeja;
@override@JsonKey(name: 'kode_qr') final  String kodeQr;
@override@JsonKey() final  int kapasitas;
@override@JsonKey(name: 'status_meja') final  String statusMeja;

/// Create a copy of MejaModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MejaModelCopyWith<_MejaModel> get copyWith => __$MejaModelCopyWithImpl<_MejaModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MejaModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MejaModel&&(identical(other.mejaId, mejaId) || other.mejaId == mejaId)&&(identical(other.nomorMeja, nomorMeja) || other.nomorMeja == nomorMeja)&&(identical(other.kodeQr, kodeQr) || other.kodeQr == kodeQr)&&(identical(other.kapasitas, kapasitas) || other.kapasitas == kapasitas)&&(identical(other.statusMeja, statusMeja) || other.statusMeja == statusMeja));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mejaId,nomorMeja,kodeQr,kapasitas,statusMeja);

@override
String toString() {
  return 'MejaModel(mejaId: $mejaId, nomorMeja: $nomorMeja, kodeQr: $kodeQr, kapasitas: $kapasitas, statusMeja: $statusMeja)';
}


}

/// @nodoc
abstract mixin class _$MejaModelCopyWith<$Res> implements $MejaModelCopyWith<$Res> {
  factory _$MejaModelCopyWith(_MejaModel value, $Res Function(_MejaModel) _then) = __$MejaModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'meja_id') int mejaId,@JsonKey(name: 'nomor_meja') String nomorMeja,@JsonKey(name: 'kode_qr') String kodeQr, int kapasitas,@JsonKey(name: 'status_meja') String statusMeja
});




}
/// @nodoc
class __$MejaModelCopyWithImpl<$Res>
    implements _$MejaModelCopyWith<$Res> {
  __$MejaModelCopyWithImpl(this._self, this._then);

  final _MejaModel _self;
  final $Res Function(_MejaModel) _then;

/// Create a copy of MejaModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mejaId = null,Object? nomorMeja = null,Object? kodeQr = null,Object? kapasitas = null,Object? statusMeja = null,}) {
  return _then(_MejaModel(
mejaId: null == mejaId ? _self.mejaId : mejaId // ignore: cast_nullable_to_non_nullable
as int,nomorMeja: null == nomorMeja ? _self.nomorMeja : nomorMeja // ignore: cast_nullable_to_non_nullable
as String,kodeQr: null == kodeQr ? _self.kodeQr : kodeQr // ignore: cast_nullable_to_non_nullable
as String,kapasitas: null == kapasitas ? _self.kapasitas : kapasitas // ignore: cast_nullable_to_non_nullable
as int,statusMeja: null == statusMeja ? _self.statusMeja : statusMeja // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PelangganModel {

@JsonKey(name: 'pelanggan_id') int get pelangganId;@JsonKey(name: 'nama_pelanggan') String get namaPelanggan;@JsonKey(name: 'no_telepon') String? get noTelepon;@JsonKey(name: 'alamat_utama') String? get alamatUtama;
/// Create a copy of PelangganModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PelangganModelCopyWith<PelangganModel> get copyWith => _$PelangganModelCopyWithImpl<PelangganModel>(this as PelangganModel, _$identity);

  /// Serializes this PelangganModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PelangganModel&&(identical(other.pelangganId, pelangganId) || other.pelangganId == pelangganId)&&(identical(other.namaPelanggan, namaPelanggan) || other.namaPelanggan == namaPelanggan)&&(identical(other.noTelepon, noTelepon) || other.noTelepon == noTelepon)&&(identical(other.alamatUtama, alamatUtama) || other.alamatUtama == alamatUtama));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pelangganId,namaPelanggan,noTelepon,alamatUtama);

@override
String toString() {
  return 'PelangganModel(pelangganId: $pelangganId, namaPelanggan: $namaPelanggan, noTelepon: $noTelepon, alamatUtama: $alamatUtama)';
}


}

/// @nodoc
abstract mixin class $PelangganModelCopyWith<$Res>  {
  factory $PelangganModelCopyWith(PelangganModel value, $Res Function(PelangganModel) _then) = _$PelangganModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'pelanggan_id') int pelangganId,@JsonKey(name: 'nama_pelanggan') String namaPelanggan,@JsonKey(name: 'no_telepon') String? noTelepon,@JsonKey(name: 'alamat_utama') String? alamatUtama
});




}
/// @nodoc
class _$PelangganModelCopyWithImpl<$Res>
    implements $PelangganModelCopyWith<$Res> {
  _$PelangganModelCopyWithImpl(this._self, this._then);

  final PelangganModel _self;
  final $Res Function(PelangganModel) _then;

/// Create a copy of PelangganModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pelangganId = null,Object? namaPelanggan = null,Object? noTelepon = freezed,Object? alamatUtama = freezed,}) {
  return _then(_self.copyWith(
pelangganId: null == pelangganId ? _self.pelangganId : pelangganId // ignore: cast_nullable_to_non_nullable
as int,namaPelanggan: null == namaPelanggan ? _self.namaPelanggan : namaPelanggan // ignore: cast_nullable_to_non_nullable
as String,noTelepon: freezed == noTelepon ? _self.noTelepon : noTelepon // ignore: cast_nullable_to_non_nullable
as String?,alamatUtama: freezed == alamatUtama ? _self.alamatUtama : alamatUtama // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PelangganModel].
extension PelangganModelPatterns on PelangganModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PelangganModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PelangganModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PelangganModel value)  $default,){
final _that = this;
switch (_that) {
case _PelangganModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PelangganModel value)?  $default,){
final _that = this;
switch (_that) {
case _PelangganModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'pelanggan_id')  int pelangganId, @JsonKey(name: 'nama_pelanggan')  String namaPelanggan, @JsonKey(name: 'no_telepon')  String? noTelepon, @JsonKey(name: 'alamat_utama')  String? alamatUtama)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PelangganModel() when $default != null:
return $default(_that.pelangganId,_that.namaPelanggan,_that.noTelepon,_that.alamatUtama);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'pelanggan_id')  int pelangganId, @JsonKey(name: 'nama_pelanggan')  String namaPelanggan, @JsonKey(name: 'no_telepon')  String? noTelepon, @JsonKey(name: 'alamat_utama')  String? alamatUtama)  $default,) {final _that = this;
switch (_that) {
case _PelangganModel():
return $default(_that.pelangganId,_that.namaPelanggan,_that.noTelepon,_that.alamatUtama);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'pelanggan_id')  int pelangganId, @JsonKey(name: 'nama_pelanggan')  String namaPelanggan, @JsonKey(name: 'no_telepon')  String? noTelepon, @JsonKey(name: 'alamat_utama')  String? alamatUtama)?  $default,) {final _that = this;
switch (_that) {
case _PelangganModel() when $default != null:
return $default(_that.pelangganId,_that.namaPelanggan,_that.noTelepon,_that.alamatUtama);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PelangganModel implements PelangganModel {
  const _PelangganModel({@JsonKey(name: 'pelanggan_id') required this.pelangganId, @JsonKey(name: 'nama_pelanggan') required this.namaPelanggan, @JsonKey(name: 'no_telepon') this.noTelepon, @JsonKey(name: 'alamat_utama') this.alamatUtama});
  factory _PelangganModel.fromJson(Map<String, dynamic> json) => _$PelangganModelFromJson(json);

@override@JsonKey(name: 'pelanggan_id') final  int pelangganId;
@override@JsonKey(name: 'nama_pelanggan') final  String namaPelanggan;
@override@JsonKey(name: 'no_telepon') final  String? noTelepon;
@override@JsonKey(name: 'alamat_utama') final  String? alamatUtama;

/// Create a copy of PelangganModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PelangganModelCopyWith<_PelangganModel> get copyWith => __$PelangganModelCopyWithImpl<_PelangganModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PelangganModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PelangganModel&&(identical(other.pelangganId, pelangganId) || other.pelangganId == pelangganId)&&(identical(other.namaPelanggan, namaPelanggan) || other.namaPelanggan == namaPelanggan)&&(identical(other.noTelepon, noTelepon) || other.noTelepon == noTelepon)&&(identical(other.alamatUtama, alamatUtama) || other.alamatUtama == alamatUtama));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pelangganId,namaPelanggan,noTelepon,alamatUtama);

@override
String toString() {
  return 'PelangganModel(pelangganId: $pelangganId, namaPelanggan: $namaPelanggan, noTelepon: $noTelepon, alamatUtama: $alamatUtama)';
}


}

/// @nodoc
abstract mixin class _$PelangganModelCopyWith<$Res> implements $PelangganModelCopyWith<$Res> {
  factory _$PelangganModelCopyWith(_PelangganModel value, $Res Function(_PelangganModel) _then) = __$PelangganModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'pelanggan_id') int pelangganId,@JsonKey(name: 'nama_pelanggan') String namaPelanggan,@JsonKey(name: 'no_telepon') String? noTelepon,@JsonKey(name: 'alamat_utama') String? alamatUtama
});




}
/// @nodoc
class __$PelangganModelCopyWithImpl<$Res>
    implements _$PelangganModelCopyWith<$Res> {
  __$PelangganModelCopyWithImpl(this._self, this._then);

  final _PelangganModel _self;
  final $Res Function(_PelangganModel) _then;

/// Create a copy of PelangganModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pelangganId = null,Object? namaPelanggan = null,Object? noTelepon = freezed,Object? alamatUtama = freezed,}) {
  return _then(_PelangganModel(
pelangganId: null == pelangganId ? _self.pelangganId : pelangganId // ignore: cast_nullable_to_non_nullable
as int,namaPelanggan: null == namaPelanggan ? _self.namaPelanggan : namaPelanggan // ignore: cast_nullable_to_non_nullable
as String,noTelepon: freezed == noTelepon ? _self.noTelepon : noTelepon // ignore: cast_nullable_to_non_nullable
as String?,alamatUtama: freezed == alamatUtama ? _self.alamatUtama : alamatUtama // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$OrderItemModel {

@JsonKey(name: 'order_item_id') int get orderItemId;@JsonKey(name: 'order_id') int get orderId;@JsonKey(name: 'menu_id') int get menuId;@JsonKey(name: 'varian_id') int? get varianId; int get qty;@JsonKey(name: 'harga_satuan', fromJson: _toDouble) double get hargaSatuan;@JsonKey(name: 'hpp_satuan', fromJson: _toDoubleNullable) double? get hppSatuan;@JsonKey(fromJson: _toDouble) double get subtotal;@JsonKey(name: 'catatan_item') String? get catatanItem; MenuItemModel? get menu; MenuVarianModel? get varian;
/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderItemModelCopyWith<OrderItemModel> get copyWith => _$OrderItemModelCopyWithImpl<OrderItemModel>(this as OrderItemModel, _$identity);

  /// Serializes this OrderItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderItemModel&&(identical(other.orderItemId, orderItemId) || other.orderItemId == orderItemId)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.menuId, menuId) || other.menuId == menuId)&&(identical(other.varianId, varianId) || other.varianId == varianId)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.hargaSatuan, hargaSatuan) || other.hargaSatuan == hargaSatuan)&&(identical(other.hppSatuan, hppSatuan) || other.hppSatuan == hppSatuan)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.catatanItem, catatanItem) || other.catatanItem == catatanItem)&&(identical(other.menu, menu) || other.menu == menu)&&(identical(other.varian, varian) || other.varian == varian));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderItemId,orderId,menuId,varianId,qty,hargaSatuan,hppSatuan,subtotal,catatanItem,menu,varian);

@override
String toString() {
  return 'OrderItemModel(orderItemId: $orderItemId, orderId: $orderId, menuId: $menuId, varianId: $varianId, qty: $qty, hargaSatuan: $hargaSatuan, hppSatuan: $hppSatuan, subtotal: $subtotal, catatanItem: $catatanItem, menu: $menu, varian: $varian)';
}


}

/// @nodoc
abstract mixin class $OrderItemModelCopyWith<$Res>  {
  factory $OrderItemModelCopyWith(OrderItemModel value, $Res Function(OrderItemModel) _then) = _$OrderItemModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'order_item_id') int orderItemId,@JsonKey(name: 'order_id') int orderId,@JsonKey(name: 'menu_id') int menuId,@JsonKey(name: 'varian_id') int? varianId, int qty,@JsonKey(name: 'harga_satuan', fromJson: _toDouble) double hargaSatuan,@JsonKey(name: 'hpp_satuan', fromJson: _toDoubleNullable) double? hppSatuan,@JsonKey(fromJson: _toDouble) double subtotal,@JsonKey(name: 'catatan_item') String? catatanItem, MenuItemModel? menu, MenuVarianModel? varian
});


$MenuItemModelCopyWith<$Res>? get menu;$MenuVarianModelCopyWith<$Res>? get varian;

}
/// @nodoc
class _$OrderItemModelCopyWithImpl<$Res>
    implements $OrderItemModelCopyWith<$Res> {
  _$OrderItemModelCopyWithImpl(this._self, this._then);

  final OrderItemModel _self;
  final $Res Function(OrderItemModel) _then;

/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderItemId = null,Object? orderId = null,Object? menuId = null,Object? varianId = freezed,Object? qty = null,Object? hargaSatuan = null,Object? hppSatuan = freezed,Object? subtotal = null,Object? catatanItem = freezed,Object? menu = freezed,Object? varian = freezed,}) {
  return _then(_self.copyWith(
orderItemId: null == orderItemId ? _self.orderItemId : orderItemId // ignore: cast_nullable_to_non_nullable
as int,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,menuId: null == menuId ? _self.menuId : menuId // ignore: cast_nullable_to_non_nullable
as int,varianId: freezed == varianId ? _self.varianId : varianId // ignore: cast_nullable_to_non_nullable
as int?,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,hargaSatuan: null == hargaSatuan ? _self.hargaSatuan : hargaSatuan // ignore: cast_nullable_to_non_nullable
as double,hppSatuan: freezed == hppSatuan ? _self.hppSatuan : hppSatuan // ignore: cast_nullable_to_non_nullable
as double?,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,catatanItem: freezed == catatanItem ? _self.catatanItem : catatanItem // ignore: cast_nullable_to_non_nullable
as String?,menu: freezed == menu ? _self.menu : menu // ignore: cast_nullable_to_non_nullable
as MenuItemModel?,varian: freezed == varian ? _self.varian : varian // ignore: cast_nullable_to_non_nullable
as MenuVarianModel?,
  ));
}
/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MenuItemModelCopyWith<$Res>? get menu {
    if (_self.menu == null) {
    return null;
  }

  return $MenuItemModelCopyWith<$Res>(_self.menu!, (value) {
    return _then(_self.copyWith(menu: value));
  });
}/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MenuVarianModelCopyWith<$Res>? get varian {
    if (_self.varian == null) {
    return null;
  }

  return $MenuVarianModelCopyWith<$Res>(_self.varian!, (value) {
    return _then(_self.copyWith(varian: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderItemModel].
extension OrderItemModelPatterns on OrderItemModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderItemModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderItemModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderItemModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderItemModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'order_item_id')  int orderItemId, @JsonKey(name: 'order_id')  int orderId, @JsonKey(name: 'menu_id')  int menuId, @JsonKey(name: 'varian_id')  int? varianId,  int qty, @JsonKey(name: 'harga_satuan', fromJson: _toDouble)  double hargaSatuan, @JsonKey(name: 'hpp_satuan', fromJson: _toDoubleNullable)  double? hppSatuan, @JsonKey(fromJson: _toDouble)  double subtotal, @JsonKey(name: 'catatan_item')  String? catatanItem,  MenuItemModel? menu,  MenuVarianModel? varian)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderItemModel() when $default != null:
return $default(_that.orderItemId,_that.orderId,_that.menuId,_that.varianId,_that.qty,_that.hargaSatuan,_that.hppSatuan,_that.subtotal,_that.catatanItem,_that.menu,_that.varian);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'order_item_id')  int orderItemId, @JsonKey(name: 'order_id')  int orderId, @JsonKey(name: 'menu_id')  int menuId, @JsonKey(name: 'varian_id')  int? varianId,  int qty, @JsonKey(name: 'harga_satuan', fromJson: _toDouble)  double hargaSatuan, @JsonKey(name: 'hpp_satuan', fromJson: _toDoubleNullable)  double? hppSatuan, @JsonKey(fromJson: _toDouble)  double subtotal, @JsonKey(name: 'catatan_item')  String? catatanItem,  MenuItemModel? menu,  MenuVarianModel? varian)  $default,) {final _that = this;
switch (_that) {
case _OrderItemModel():
return $default(_that.orderItemId,_that.orderId,_that.menuId,_that.varianId,_that.qty,_that.hargaSatuan,_that.hppSatuan,_that.subtotal,_that.catatanItem,_that.menu,_that.varian);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'order_item_id')  int orderItemId, @JsonKey(name: 'order_id')  int orderId, @JsonKey(name: 'menu_id')  int menuId, @JsonKey(name: 'varian_id')  int? varianId,  int qty, @JsonKey(name: 'harga_satuan', fromJson: _toDouble)  double hargaSatuan, @JsonKey(name: 'hpp_satuan', fromJson: _toDoubleNullable)  double? hppSatuan, @JsonKey(fromJson: _toDouble)  double subtotal, @JsonKey(name: 'catatan_item')  String? catatanItem,  MenuItemModel? menu,  MenuVarianModel? varian)?  $default,) {final _that = this;
switch (_that) {
case _OrderItemModel() when $default != null:
return $default(_that.orderItemId,_that.orderId,_that.menuId,_that.varianId,_that.qty,_that.hargaSatuan,_that.hppSatuan,_that.subtotal,_that.catatanItem,_that.menu,_that.varian);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderItemModel implements OrderItemModel {
  const _OrderItemModel({@JsonKey(name: 'order_item_id') required this.orderItemId, @JsonKey(name: 'order_id') required this.orderId, @JsonKey(name: 'menu_id') required this.menuId, @JsonKey(name: 'varian_id') this.varianId, required this.qty, @JsonKey(name: 'harga_satuan', fromJson: _toDouble) required this.hargaSatuan, @JsonKey(name: 'hpp_satuan', fromJson: _toDoubleNullable) this.hppSatuan, @JsonKey(fromJson: _toDouble) required this.subtotal, @JsonKey(name: 'catatan_item') this.catatanItem, this.menu, this.varian});
  factory _OrderItemModel.fromJson(Map<String, dynamic> json) => _$OrderItemModelFromJson(json);

@override@JsonKey(name: 'order_item_id') final  int orderItemId;
@override@JsonKey(name: 'order_id') final  int orderId;
@override@JsonKey(name: 'menu_id') final  int menuId;
@override@JsonKey(name: 'varian_id') final  int? varianId;
@override final  int qty;
@override@JsonKey(name: 'harga_satuan', fromJson: _toDouble) final  double hargaSatuan;
@override@JsonKey(name: 'hpp_satuan', fromJson: _toDoubleNullable) final  double? hppSatuan;
@override@JsonKey(fromJson: _toDouble) final  double subtotal;
@override@JsonKey(name: 'catatan_item') final  String? catatanItem;
@override final  MenuItemModel? menu;
@override final  MenuVarianModel? varian;

/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderItemModelCopyWith<_OrderItemModel> get copyWith => __$OrderItemModelCopyWithImpl<_OrderItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderItemModel&&(identical(other.orderItemId, orderItemId) || other.orderItemId == orderItemId)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.menuId, menuId) || other.menuId == menuId)&&(identical(other.varianId, varianId) || other.varianId == varianId)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.hargaSatuan, hargaSatuan) || other.hargaSatuan == hargaSatuan)&&(identical(other.hppSatuan, hppSatuan) || other.hppSatuan == hppSatuan)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.catatanItem, catatanItem) || other.catatanItem == catatanItem)&&(identical(other.menu, menu) || other.menu == menu)&&(identical(other.varian, varian) || other.varian == varian));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderItemId,orderId,menuId,varianId,qty,hargaSatuan,hppSatuan,subtotal,catatanItem,menu,varian);

@override
String toString() {
  return 'OrderItemModel(orderItemId: $orderItemId, orderId: $orderId, menuId: $menuId, varianId: $varianId, qty: $qty, hargaSatuan: $hargaSatuan, hppSatuan: $hppSatuan, subtotal: $subtotal, catatanItem: $catatanItem, menu: $menu, varian: $varian)';
}


}

/// @nodoc
abstract mixin class _$OrderItemModelCopyWith<$Res> implements $OrderItemModelCopyWith<$Res> {
  factory _$OrderItemModelCopyWith(_OrderItemModel value, $Res Function(_OrderItemModel) _then) = __$OrderItemModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'order_item_id') int orderItemId,@JsonKey(name: 'order_id') int orderId,@JsonKey(name: 'menu_id') int menuId,@JsonKey(name: 'varian_id') int? varianId, int qty,@JsonKey(name: 'harga_satuan', fromJson: _toDouble) double hargaSatuan,@JsonKey(name: 'hpp_satuan', fromJson: _toDoubleNullable) double? hppSatuan,@JsonKey(fromJson: _toDouble) double subtotal,@JsonKey(name: 'catatan_item') String? catatanItem, MenuItemModel? menu, MenuVarianModel? varian
});


@override $MenuItemModelCopyWith<$Res>? get menu;@override $MenuVarianModelCopyWith<$Res>? get varian;

}
/// @nodoc
class __$OrderItemModelCopyWithImpl<$Res>
    implements _$OrderItemModelCopyWith<$Res> {
  __$OrderItemModelCopyWithImpl(this._self, this._then);

  final _OrderItemModel _self;
  final $Res Function(_OrderItemModel) _then;

/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderItemId = null,Object? orderId = null,Object? menuId = null,Object? varianId = freezed,Object? qty = null,Object? hargaSatuan = null,Object? hppSatuan = freezed,Object? subtotal = null,Object? catatanItem = freezed,Object? menu = freezed,Object? varian = freezed,}) {
  return _then(_OrderItemModel(
orderItemId: null == orderItemId ? _self.orderItemId : orderItemId // ignore: cast_nullable_to_non_nullable
as int,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,menuId: null == menuId ? _self.menuId : menuId // ignore: cast_nullable_to_non_nullable
as int,varianId: freezed == varianId ? _self.varianId : varianId // ignore: cast_nullable_to_non_nullable
as int?,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,hargaSatuan: null == hargaSatuan ? _self.hargaSatuan : hargaSatuan // ignore: cast_nullable_to_non_nullable
as double,hppSatuan: freezed == hppSatuan ? _self.hppSatuan : hppSatuan // ignore: cast_nullable_to_non_nullable
as double?,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,catatanItem: freezed == catatanItem ? _self.catatanItem : catatanItem // ignore: cast_nullable_to_non_nullable
as String?,menu: freezed == menu ? _self.menu : menu // ignore: cast_nullable_to_non_nullable
as MenuItemModel?,varian: freezed == varian ? _self.varian : varian // ignore: cast_nullable_to_non_nullable
as MenuVarianModel?,
  ));
}

/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MenuItemModelCopyWith<$Res>? get menu {
    if (_self.menu == null) {
    return null;
  }

  return $MenuItemModelCopyWith<$Res>(_self.menu!, (value) {
    return _then(_self.copyWith(menu: value));
  });
}/// Create a copy of OrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MenuVarianModelCopyWith<$Res>? get varian {
    if (_self.varian == null) {
    return null;
  }

  return $MenuVarianModelCopyWith<$Res>(_self.varian!, (value) {
    return _then(_self.copyWith(varian: value));
  });
}
}


/// @nodoc
mixin _$PaymentModel {

@JsonKey(name: 'payment_id') int get paymentId;@JsonKey(name: 'order_id') int get orderId;@JsonKey(name: 'shift_id') int? get shiftId;@JsonKey(name: 'verified_by_user_id') int? get verifiedByUserId;@JsonKey(name: 'metode_pembayaran') String get metodePembayaran;@JsonKey(name: 'jumlah_tagihan', fromJson: _toDouble) double get jumlahTagihan;@JsonKey(name: 'uang_diterima', fromJson: _toDoubleNullable) double? get uangDiterima;@JsonKey(name: 'uang_kembalian', fromJson: _toDoubleNullable) double? get uangKembalian;@JsonKey(name: 'referensi_pembayaran') String? get referensiPembayaran;@JsonKey(name: 'status_pembayaran') String get statusPembayaran;@JsonKey(name: 'waktu_bayar') DateTime? get waktuBayar;@JsonKey(name: 'klaim_bayar_at') DateTime? get klaimBayarAt;@JsonKey(name: 'bukti_pembayaran_url') String? get buktiPembayaranUrl;
/// Create a copy of PaymentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentModelCopyWith<PaymentModel> get copyWith => _$PaymentModelCopyWithImpl<PaymentModel>(this as PaymentModel, _$identity);

  /// Serializes this PaymentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentModel&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.shiftId, shiftId) || other.shiftId == shiftId)&&(identical(other.verifiedByUserId, verifiedByUserId) || other.verifiedByUserId == verifiedByUserId)&&(identical(other.metodePembayaran, metodePembayaran) || other.metodePembayaran == metodePembayaran)&&(identical(other.jumlahTagihan, jumlahTagihan) || other.jumlahTagihan == jumlahTagihan)&&(identical(other.uangDiterima, uangDiterima) || other.uangDiterima == uangDiterima)&&(identical(other.uangKembalian, uangKembalian) || other.uangKembalian == uangKembalian)&&(identical(other.referensiPembayaran, referensiPembayaran) || other.referensiPembayaran == referensiPembayaran)&&(identical(other.statusPembayaran, statusPembayaran) || other.statusPembayaran == statusPembayaran)&&(identical(other.waktuBayar, waktuBayar) || other.waktuBayar == waktuBayar)&&(identical(other.klaimBayarAt, klaimBayarAt) || other.klaimBayarAt == klaimBayarAt)&&(identical(other.buktiPembayaranUrl, buktiPembayaranUrl) || other.buktiPembayaranUrl == buktiPembayaranUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,paymentId,orderId,shiftId,verifiedByUserId,metodePembayaran,jumlahTagihan,uangDiterima,uangKembalian,referensiPembayaran,statusPembayaran,waktuBayar,klaimBayarAt,buktiPembayaranUrl);

@override
String toString() {
  return 'PaymentModel(paymentId: $paymentId, orderId: $orderId, shiftId: $shiftId, verifiedByUserId: $verifiedByUserId, metodePembayaran: $metodePembayaran, jumlahTagihan: $jumlahTagihan, uangDiterima: $uangDiterima, uangKembalian: $uangKembalian, referensiPembayaran: $referensiPembayaran, statusPembayaran: $statusPembayaran, waktuBayar: $waktuBayar, klaimBayarAt: $klaimBayarAt, buktiPembayaranUrl: $buktiPembayaranUrl)';
}


}

/// @nodoc
abstract mixin class $PaymentModelCopyWith<$Res>  {
  factory $PaymentModelCopyWith(PaymentModel value, $Res Function(PaymentModel) _then) = _$PaymentModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'payment_id') int paymentId,@JsonKey(name: 'order_id') int orderId,@JsonKey(name: 'shift_id') int? shiftId,@JsonKey(name: 'verified_by_user_id') int? verifiedByUserId,@JsonKey(name: 'metode_pembayaran') String metodePembayaran,@JsonKey(name: 'jumlah_tagihan', fromJson: _toDouble) double jumlahTagihan,@JsonKey(name: 'uang_diterima', fromJson: _toDoubleNullable) double? uangDiterima,@JsonKey(name: 'uang_kembalian', fromJson: _toDoubleNullable) double? uangKembalian,@JsonKey(name: 'referensi_pembayaran') String? referensiPembayaran,@JsonKey(name: 'status_pembayaran') String statusPembayaran,@JsonKey(name: 'waktu_bayar') DateTime? waktuBayar,@JsonKey(name: 'klaim_bayar_at') DateTime? klaimBayarAt,@JsonKey(name: 'bukti_pembayaran_url') String? buktiPembayaranUrl
});




}
/// @nodoc
class _$PaymentModelCopyWithImpl<$Res>
    implements $PaymentModelCopyWith<$Res> {
  _$PaymentModelCopyWithImpl(this._self, this._then);

  final PaymentModel _self;
  final $Res Function(PaymentModel) _then;

/// Create a copy of PaymentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paymentId = null,Object? orderId = null,Object? shiftId = freezed,Object? verifiedByUserId = freezed,Object? metodePembayaran = null,Object? jumlahTagihan = null,Object? uangDiterima = freezed,Object? uangKembalian = freezed,Object? referensiPembayaran = freezed,Object? statusPembayaran = null,Object? waktuBayar = freezed,Object? klaimBayarAt = freezed,Object? buktiPembayaranUrl = freezed,}) {
  return _then(_self.copyWith(
paymentId: null == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as int,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,shiftId: freezed == shiftId ? _self.shiftId : shiftId // ignore: cast_nullable_to_non_nullable
as int?,verifiedByUserId: freezed == verifiedByUserId ? _self.verifiedByUserId : verifiedByUserId // ignore: cast_nullable_to_non_nullable
as int?,metodePembayaran: null == metodePembayaran ? _self.metodePembayaran : metodePembayaran // ignore: cast_nullable_to_non_nullable
as String,jumlahTagihan: null == jumlahTagihan ? _self.jumlahTagihan : jumlahTagihan // ignore: cast_nullable_to_non_nullable
as double,uangDiterima: freezed == uangDiterima ? _self.uangDiterima : uangDiterima // ignore: cast_nullable_to_non_nullable
as double?,uangKembalian: freezed == uangKembalian ? _self.uangKembalian : uangKembalian // ignore: cast_nullable_to_non_nullable
as double?,referensiPembayaran: freezed == referensiPembayaran ? _self.referensiPembayaran : referensiPembayaran // ignore: cast_nullable_to_non_nullable
as String?,statusPembayaran: null == statusPembayaran ? _self.statusPembayaran : statusPembayaran // ignore: cast_nullable_to_non_nullable
as String,waktuBayar: freezed == waktuBayar ? _self.waktuBayar : waktuBayar // ignore: cast_nullable_to_non_nullable
as DateTime?,klaimBayarAt: freezed == klaimBayarAt ? _self.klaimBayarAt : klaimBayarAt // ignore: cast_nullable_to_non_nullable
as DateTime?,buktiPembayaranUrl: freezed == buktiPembayaranUrl ? _self.buktiPembayaranUrl : buktiPembayaranUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentModel].
extension PaymentModelPatterns on PaymentModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentModel value)  $default,){
final _that = this;
switch (_that) {
case _PaymentModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentModel value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'payment_id')  int paymentId, @JsonKey(name: 'order_id')  int orderId, @JsonKey(name: 'shift_id')  int? shiftId, @JsonKey(name: 'verified_by_user_id')  int? verifiedByUserId, @JsonKey(name: 'metode_pembayaran')  String metodePembayaran, @JsonKey(name: 'jumlah_tagihan', fromJson: _toDouble)  double jumlahTagihan, @JsonKey(name: 'uang_diterima', fromJson: _toDoubleNullable)  double? uangDiterima, @JsonKey(name: 'uang_kembalian', fromJson: _toDoubleNullable)  double? uangKembalian, @JsonKey(name: 'referensi_pembayaran')  String? referensiPembayaran, @JsonKey(name: 'status_pembayaran')  String statusPembayaran, @JsonKey(name: 'waktu_bayar')  DateTime? waktuBayar, @JsonKey(name: 'klaim_bayar_at')  DateTime? klaimBayarAt, @JsonKey(name: 'bukti_pembayaran_url')  String? buktiPembayaranUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentModel() when $default != null:
return $default(_that.paymentId,_that.orderId,_that.shiftId,_that.verifiedByUserId,_that.metodePembayaran,_that.jumlahTagihan,_that.uangDiterima,_that.uangKembalian,_that.referensiPembayaran,_that.statusPembayaran,_that.waktuBayar,_that.klaimBayarAt,_that.buktiPembayaranUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'payment_id')  int paymentId, @JsonKey(name: 'order_id')  int orderId, @JsonKey(name: 'shift_id')  int? shiftId, @JsonKey(name: 'verified_by_user_id')  int? verifiedByUserId, @JsonKey(name: 'metode_pembayaran')  String metodePembayaran, @JsonKey(name: 'jumlah_tagihan', fromJson: _toDouble)  double jumlahTagihan, @JsonKey(name: 'uang_diterima', fromJson: _toDoubleNullable)  double? uangDiterima, @JsonKey(name: 'uang_kembalian', fromJson: _toDoubleNullable)  double? uangKembalian, @JsonKey(name: 'referensi_pembayaran')  String? referensiPembayaran, @JsonKey(name: 'status_pembayaran')  String statusPembayaran, @JsonKey(name: 'waktu_bayar')  DateTime? waktuBayar, @JsonKey(name: 'klaim_bayar_at')  DateTime? klaimBayarAt, @JsonKey(name: 'bukti_pembayaran_url')  String? buktiPembayaranUrl)  $default,) {final _that = this;
switch (_that) {
case _PaymentModel():
return $default(_that.paymentId,_that.orderId,_that.shiftId,_that.verifiedByUserId,_that.metodePembayaran,_that.jumlahTagihan,_that.uangDiterima,_that.uangKembalian,_that.referensiPembayaran,_that.statusPembayaran,_that.waktuBayar,_that.klaimBayarAt,_that.buktiPembayaranUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'payment_id')  int paymentId, @JsonKey(name: 'order_id')  int orderId, @JsonKey(name: 'shift_id')  int? shiftId, @JsonKey(name: 'verified_by_user_id')  int? verifiedByUserId, @JsonKey(name: 'metode_pembayaran')  String metodePembayaran, @JsonKey(name: 'jumlah_tagihan', fromJson: _toDouble)  double jumlahTagihan, @JsonKey(name: 'uang_diterima', fromJson: _toDoubleNullable)  double? uangDiterima, @JsonKey(name: 'uang_kembalian', fromJson: _toDoubleNullable)  double? uangKembalian, @JsonKey(name: 'referensi_pembayaran')  String? referensiPembayaran, @JsonKey(name: 'status_pembayaran')  String statusPembayaran, @JsonKey(name: 'waktu_bayar')  DateTime? waktuBayar, @JsonKey(name: 'klaim_bayar_at')  DateTime? klaimBayarAt, @JsonKey(name: 'bukti_pembayaran_url')  String? buktiPembayaranUrl)?  $default,) {final _that = this;
switch (_that) {
case _PaymentModel() when $default != null:
return $default(_that.paymentId,_that.orderId,_that.shiftId,_that.verifiedByUserId,_that.metodePembayaran,_that.jumlahTagihan,_that.uangDiterima,_that.uangKembalian,_that.referensiPembayaran,_that.statusPembayaran,_that.waktuBayar,_that.klaimBayarAt,_that.buktiPembayaranUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentModel implements PaymentModel {
  const _PaymentModel({@JsonKey(name: 'payment_id') required this.paymentId, @JsonKey(name: 'order_id') required this.orderId, @JsonKey(name: 'shift_id') this.shiftId, @JsonKey(name: 'verified_by_user_id') this.verifiedByUserId, @JsonKey(name: 'metode_pembayaran') required this.metodePembayaran, @JsonKey(name: 'jumlah_tagihan', fromJson: _toDouble) required this.jumlahTagihan, @JsonKey(name: 'uang_diterima', fromJson: _toDoubleNullable) this.uangDiterima, @JsonKey(name: 'uang_kembalian', fromJson: _toDoubleNullable) this.uangKembalian, @JsonKey(name: 'referensi_pembayaran') this.referensiPembayaran, @JsonKey(name: 'status_pembayaran') required this.statusPembayaran, @JsonKey(name: 'waktu_bayar') this.waktuBayar, @JsonKey(name: 'klaim_bayar_at') this.klaimBayarAt, @JsonKey(name: 'bukti_pembayaran_url') this.buktiPembayaranUrl});
  factory _PaymentModel.fromJson(Map<String, dynamic> json) => _$PaymentModelFromJson(json);

@override@JsonKey(name: 'payment_id') final  int paymentId;
@override@JsonKey(name: 'order_id') final  int orderId;
@override@JsonKey(name: 'shift_id') final  int? shiftId;
@override@JsonKey(name: 'verified_by_user_id') final  int? verifiedByUserId;
@override@JsonKey(name: 'metode_pembayaran') final  String metodePembayaran;
@override@JsonKey(name: 'jumlah_tagihan', fromJson: _toDouble) final  double jumlahTagihan;
@override@JsonKey(name: 'uang_diterima', fromJson: _toDoubleNullable) final  double? uangDiterima;
@override@JsonKey(name: 'uang_kembalian', fromJson: _toDoubleNullable) final  double? uangKembalian;
@override@JsonKey(name: 'referensi_pembayaran') final  String? referensiPembayaran;
@override@JsonKey(name: 'status_pembayaran') final  String statusPembayaran;
@override@JsonKey(name: 'waktu_bayar') final  DateTime? waktuBayar;
@override@JsonKey(name: 'klaim_bayar_at') final  DateTime? klaimBayarAt;
@override@JsonKey(name: 'bukti_pembayaran_url') final  String? buktiPembayaranUrl;

/// Create a copy of PaymentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentModelCopyWith<_PaymentModel> get copyWith => __$PaymentModelCopyWithImpl<_PaymentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentModel&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.shiftId, shiftId) || other.shiftId == shiftId)&&(identical(other.verifiedByUserId, verifiedByUserId) || other.verifiedByUserId == verifiedByUserId)&&(identical(other.metodePembayaran, metodePembayaran) || other.metodePembayaran == metodePembayaran)&&(identical(other.jumlahTagihan, jumlahTagihan) || other.jumlahTagihan == jumlahTagihan)&&(identical(other.uangDiterima, uangDiterima) || other.uangDiterima == uangDiterima)&&(identical(other.uangKembalian, uangKembalian) || other.uangKembalian == uangKembalian)&&(identical(other.referensiPembayaran, referensiPembayaran) || other.referensiPembayaran == referensiPembayaran)&&(identical(other.statusPembayaran, statusPembayaran) || other.statusPembayaran == statusPembayaran)&&(identical(other.waktuBayar, waktuBayar) || other.waktuBayar == waktuBayar)&&(identical(other.klaimBayarAt, klaimBayarAt) || other.klaimBayarAt == klaimBayarAt)&&(identical(other.buktiPembayaranUrl, buktiPembayaranUrl) || other.buktiPembayaranUrl == buktiPembayaranUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,paymentId,orderId,shiftId,verifiedByUserId,metodePembayaran,jumlahTagihan,uangDiterima,uangKembalian,referensiPembayaran,statusPembayaran,waktuBayar,klaimBayarAt,buktiPembayaranUrl);

@override
String toString() {
  return 'PaymentModel(paymentId: $paymentId, orderId: $orderId, shiftId: $shiftId, verifiedByUserId: $verifiedByUserId, metodePembayaran: $metodePembayaran, jumlahTagihan: $jumlahTagihan, uangDiterima: $uangDiterima, uangKembalian: $uangKembalian, referensiPembayaran: $referensiPembayaran, statusPembayaran: $statusPembayaran, waktuBayar: $waktuBayar, klaimBayarAt: $klaimBayarAt, buktiPembayaranUrl: $buktiPembayaranUrl)';
}


}

/// @nodoc
abstract mixin class _$PaymentModelCopyWith<$Res> implements $PaymentModelCopyWith<$Res> {
  factory _$PaymentModelCopyWith(_PaymentModel value, $Res Function(_PaymentModel) _then) = __$PaymentModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'payment_id') int paymentId,@JsonKey(name: 'order_id') int orderId,@JsonKey(name: 'shift_id') int? shiftId,@JsonKey(name: 'verified_by_user_id') int? verifiedByUserId,@JsonKey(name: 'metode_pembayaran') String metodePembayaran,@JsonKey(name: 'jumlah_tagihan', fromJson: _toDouble) double jumlahTagihan,@JsonKey(name: 'uang_diterima', fromJson: _toDoubleNullable) double? uangDiterima,@JsonKey(name: 'uang_kembalian', fromJson: _toDoubleNullable) double? uangKembalian,@JsonKey(name: 'referensi_pembayaran') String? referensiPembayaran,@JsonKey(name: 'status_pembayaran') String statusPembayaran,@JsonKey(name: 'waktu_bayar') DateTime? waktuBayar,@JsonKey(name: 'klaim_bayar_at') DateTime? klaimBayarAt,@JsonKey(name: 'bukti_pembayaran_url') String? buktiPembayaranUrl
});




}
/// @nodoc
class __$PaymentModelCopyWithImpl<$Res>
    implements _$PaymentModelCopyWith<$Res> {
  __$PaymentModelCopyWithImpl(this._self, this._then);

  final _PaymentModel _self;
  final $Res Function(_PaymentModel) _then;

/// Create a copy of PaymentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paymentId = null,Object? orderId = null,Object? shiftId = freezed,Object? verifiedByUserId = freezed,Object? metodePembayaran = null,Object? jumlahTagihan = null,Object? uangDiterima = freezed,Object? uangKembalian = freezed,Object? referensiPembayaran = freezed,Object? statusPembayaran = null,Object? waktuBayar = freezed,Object? klaimBayarAt = freezed,Object? buktiPembayaranUrl = freezed,}) {
  return _then(_PaymentModel(
paymentId: null == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as int,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,shiftId: freezed == shiftId ? _self.shiftId : shiftId // ignore: cast_nullable_to_non_nullable
as int?,verifiedByUserId: freezed == verifiedByUserId ? _self.verifiedByUserId : verifiedByUserId // ignore: cast_nullable_to_non_nullable
as int?,metodePembayaran: null == metodePembayaran ? _self.metodePembayaran : metodePembayaran // ignore: cast_nullable_to_non_nullable
as String,jumlahTagihan: null == jumlahTagihan ? _self.jumlahTagihan : jumlahTagihan // ignore: cast_nullable_to_non_nullable
as double,uangDiterima: freezed == uangDiterima ? _self.uangDiterima : uangDiterima // ignore: cast_nullable_to_non_nullable
as double?,uangKembalian: freezed == uangKembalian ? _self.uangKembalian : uangKembalian // ignore: cast_nullable_to_non_nullable
as double?,referensiPembayaran: freezed == referensiPembayaran ? _self.referensiPembayaran : referensiPembayaran // ignore: cast_nullable_to_non_nullable
as String?,statusPembayaran: null == statusPembayaran ? _self.statusPembayaran : statusPembayaran // ignore: cast_nullable_to_non_nullable
as String,waktuBayar: freezed == waktuBayar ? _self.waktuBayar : waktuBayar // ignore: cast_nullable_to_non_nullable
as DateTime?,klaimBayarAt: freezed == klaimBayarAt ? _self.klaimBayarAt : klaimBayarAt // ignore: cast_nullable_to_non_nullable
as DateTime?,buktiPembayaranUrl: freezed == buktiPembayaranUrl ? _self.buktiPembayaranUrl : buktiPembayaranUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DeliveryModel {

@JsonKey(name: 'delivery_id') int get deliveryId;@JsonKey(name: 'order_id') int get orderId;@JsonKey(name: 'kurir_user_id') int? get kurirUserId;@JsonKey(name: 'nama_kurir_eksternal') String? get namaKurirEksternal;@JsonKey(name: 'alamat_pengantaran') String get alamatPengantaran;@JsonKey(name: 'no_hp_penerima') String get noHpPenerima;@JsonKey(name: 'biaya_antar', fromJson: _toDouble) double get biayaAntar;@JsonKey(name: 'delivery_status') String get deliveryStatus;@JsonKey(name: 'waktu_ditugaskan') DateTime? get waktuDitugaskan;@JsonKey(name: 'waktu_terkirim') DateTime? get waktuTerkirim;@JsonKey(name: 'catatan_pengantaran') String? get catatanPengantaran; OrderModel? get order; UserModel? get kurir;
/// Create a copy of DeliveryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeliveryModelCopyWith<DeliveryModel> get copyWith => _$DeliveryModelCopyWithImpl<DeliveryModel>(this as DeliveryModel, _$identity);

  /// Serializes this DeliveryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeliveryModel&&(identical(other.deliveryId, deliveryId) || other.deliveryId == deliveryId)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.kurirUserId, kurirUserId) || other.kurirUserId == kurirUserId)&&(identical(other.namaKurirEksternal, namaKurirEksternal) || other.namaKurirEksternal == namaKurirEksternal)&&(identical(other.alamatPengantaran, alamatPengantaran) || other.alamatPengantaran == alamatPengantaran)&&(identical(other.noHpPenerima, noHpPenerima) || other.noHpPenerima == noHpPenerima)&&(identical(other.biayaAntar, biayaAntar) || other.biayaAntar == biayaAntar)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus)&&(identical(other.waktuDitugaskan, waktuDitugaskan) || other.waktuDitugaskan == waktuDitugaskan)&&(identical(other.waktuTerkirim, waktuTerkirim) || other.waktuTerkirim == waktuTerkirim)&&(identical(other.catatanPengantaran, catatanPengantaran) || other.catatanPengantaran == catatanPengantaran)&&(identical(other.order, order) || other.order == order)&&(identical(other.kurir, kurir) || other.kurir == kurir));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,deliveryId,orderId,kurirUserId,namaKurirEksternal,alamatPengantaran,noHpPenerima,biayaAntar,deliveryStatus,waktuDitugaskan,waktuTerkirim,catatanPengantaran,order,kurir);

@override
String toString() {
  return 'DeliveryModel(deliveryId: $deliveryId, orderId: $orderId, kurirUserId: $kurirUserId, namaKurirEksternal: $namaKurirEksternal, alamatPengantaran: $alamatPengantaran, noHpPenerima: $noHpPenerima, biayaAntar: $biayaAntar, deliveryStatus: $deliveryStatus, waktuDitugaskan: $waktuDitugaskan, waktuTerkirim: $waktuTerkirim, catatanPengantaran: $catatanPengantaran, order: $order, kurir: $kurir)';
}


}

/// @nodoc
abstract mixin class $DeliveryModelCopyWith<$Res>  {
  factory $DeliveryModelCopyWith(DeliveryModel value, $Res Function(DeliveryModel) _then) = _$DeliveryModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'delivery_id') int deliveryId,@JsonKey(name: 'order_id') int orderId,@JsonKey(name: 'kurir_user_id') int? kurirUserId,@JsonKey(name: 'nama_kurir_eksternal') String? namaKurirEksternal,@JsonKey(name: 'alamat_pengantaran') String alamatPengantaran,@JsonKey(name: 'no_hp_penerima') String noHpPenerima,@JsonKey(name: 'biaya_antar', fromJson: _toDouble) double biayaAntar,@JsonKey(name: 'delivery_status') String deliveryStatus,@JsonKey(name: 'waktu_ditugaskan') DateTime? waktuDitugaskan,@JsonKey(name: 'waktu_terkirim') DateTime? waktuTerkirim,@JsonKey(name: 'catatan_pengantaran') String? catatanPengantaran, OrderModel? order, UserModel? kurir
});


$OrderModelCopyWith<$Res>? get order;$UserModelCopyWith<$Res>? get kurir;

}
/// @nodoc
class _$DeliveryModelCopyWithImpl<$Res>
    implements $DeliveryModelCopyWith<$Res> {
  _$DeliveryModelCopyWithImpl(this._self, this._then);

  final DeliveryModel _self;
  final $Res Function(DeliveryModel) _then;

/// Create a copy of DeliveryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deliveryId = null,Object? orderId = null,Object? kurirUserId = freezed,Object? namaKurirEksternal = freezed,Object? alamatPengantaran = null,Object? noHpPenerima = null,Object? biayaAntar = null,Object? deliveryStatus = null,Object? waktuDitugaskan = freezed,Object? waktuTerkirim = freezed,Object? catatanPengantaran = freezed,Object? order = freezed,Object? kurir = freezed,}) {
  return _then(_self.copyWith(
deliveryId: null == deliveryId ? _self.deliveryId : deliveryId // ignore: cast_nullable_to_non_nullable
as int,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,kurirUserId: freezed == kurirUserId ? _self.kurirUserId : kurirUserId // ignore: cast_nullable_to_non_nullable
as int?,namaKurirEksternal: freezed == namaKurirEksternal ? _self.namaKurirEksternal : namaKurirEksternal // ignore: cast_nullable_to_non_nullable
as String?,alamatPengantaran: null == alamatPengantaran ? _self.alamatPengantaran : alamatPengantaran // ignore: cast_nullable_to_non_nullable
as String,noHpPenerima: null == noHpPenerima ? _self.noHpPenerima : noHpPenerima // ignore: cast_nullable_to_non_nullable
as String,biayaAntar: null == biayaAntar ? _self.biayaAntar : biayaAntar // ignore: cast_nullable_to_non_nullable
as double,deliveryStatus: null == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as String,waktuDitugaskan: freezed == waktuDitugaskan ? _self.waktuDitugaskan : waktuDitugaskan // ignore: cast_nullable_to_non_nullable
as DateTime?,waktuTerkirim: freezed == waktuTerkirim ? _self.waktuTerkirim : waktuTerkirim // ignore: cast_nullable_to_non_nullable
as DateTime?,catatanPengantaran: freezed == catatanPengantaran ? _self.catatanPengantaran : catatanPengantaran // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as OrderModel?,kurir: freezed == kurir ? _self.kurir : kurir // ignore: cast_nullable_to_non_nullable
as UserModel?,
  ));
}
/// Create a copy of DeliveryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderModelCopyWith<$Res>? get order {
    if (_self.order == null) {
    return null;
  }

  return $OrderModelCopyWith<$Res>(_self.order!, (value) {
    return _then(_self.copyWith(order: value));
  });
}/// Create a copy of DeliveryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get kurir {
    if (_self.kurir == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.kurir!, (value) {
    return _then(_self.copyWith(kurir: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeliveryModel].
extension DeliveryModelPatterns on DeliveryModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeliveryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeliveryModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeliveryModel value)  $default,){
final _that = this;
switch (_that) {
case _DeliveryModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeliveryModel value)?  $default,){
final _that = this;
switch (_that) {
case _DeliveryModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'delivery_id')  int deliveryId, @JsonKey(name: 'order_id')  int orderId, @JsonKey(name: 'kurir_user_id')  int? kurirUserId, @JsonKey(name: 'nama_kurir_eksternal')  String? namaKurirEksternal, @JsonKey(name: 'alamat_pengantaran')  String alamatPengantaran, @JsonKey(name: 'no_hp_penerima')  String noHpPenerima, @JsonKey(name: 'biaya_antar', fromJson: _toDouble)  double biayaAntar, @JsonKey(name: 'delivery_status')  String deliveryStatus, @JsonKey(name: 'waktu_ditugaskan')  DateTime? waktuDitugaskan, @JsonKey(name: 'waktu_terkirim')  DateTime? waktuTerkirim, @JsonKey(name: 'catatan_pengantaran')  String? catatanPengantaran,  OrderModel? order,  UserModel? kurir)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeliveryModel() when $default != null:
return $default(_that.deliveryId,_that.orderId,_that.kurirUserId,_that.namaKurirEksternal,_that.alamatPengantaran,_that.noHpPenerima,_that.biayaAntar,_that.deliveryStatus,_that.waktuDitugaskan,_that.waktuTerkirim,_that.catatanPengantaran,_that.order,_that.kurir);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'delivery_id')  int deliveryId, @JsonKey(name: 'order_id')  int orderId, @JsonKey(name: 'kurir_user_id')  int? kurirUserId, @JsonKey(name: 'nama_kurir_eksternal')  String? namaKurirEksternal, @JsonKey(name: 'alamat_pengantaran')  String alamatPengantaran, @JsonKey(name: 'no_hp_penerima')  String noHpPenerima, @JsonKey(name: 'biaya_antar', fromJson: _toDouble)  double biayaAntar, @JsonKey(name: 'delivery_status')  String deliveryStatus, @JsonKey(name: 'waktu_ditugaskan')  DateTime? waktuDitugaskan, @JsonKey(name: 'waktu_terkirim')  DateTime? waktuTerkirim, @JsonKey(name: 'catatan_pengantaran')  String? catatanPengantaran,  OrderModel? order,  UserModel? kurir)  $default,) {final _that = this;
switch (_that) {
case _DeliveryModel():
return $default(_that.deliveryId,_that.orderId,_that.kurirUserId,_that.namaKurirEksternal,_that.alamatPengantaran,_that.noHpPenerima,_that.biayaAntar,_that.deliveryStatus,_that.waktuDitugaskan,_that.waktuTerkirim,_that.catatanPengantaran,_that.order,_that.kurir);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'delivery_id')  int deliveryId, @JsonKey(name: 'order_id')  int orderId, @JsonKey(name: 'kurir_user_id')  int? kurirUserId, @JsonKey(name: 'nama_kurir_eksternal')  String? namaKurirEksternal, @JsonKey(name: 'alamat_pengantaran')  String alamatPengantaran, @JsonKey(name: 'no_hp_penerima')  String noHpPenerima, @JsonKey(name: 'biaya_antar', fromJson: _toDouble)  double biayaAntar, @JsonKey(name: 'delivery_status')  String deliveryStatus, @JsonKey(name: 'waktu_ditugaskan')  DateTime? waktuDitugaskan, @JsonKey(name: 'waktu_terkirim')  DateTime? waktuTerkirim, @JsonKey(name: 'catatan_pengantaran')  String? catatanPengantaran,  OrderModel? order,  UserModel? kurir)?  $default,) {final _that = this;
switch (_that) {
case _DeliveryModel() when $default != null:
return $default(_that.deliveryId,_that.orderId,_that.kurirUserId,_that.namaKurirEksternal,_that.alamatPengantaran,_that.noHpPenerima,_that.biayaAntar,_that.deliveryStatus,_that.waktuDitugaskan,_that.waktuTerkirim,_that.catatanPengantaran,_that.order,_that.kurir);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeliveryModel implements DeliveryModel {
  const _DeliveryModel({@JsonKey(name: 'delivery_id') required this.deliveryId, @JsonKey(name: 'order_id') required this.orderId, @JsonKey(name: 'kurir_user_id') this.kurirUserId, @JsonKey(name: 'nama_kurir_eksternal') this.namaKurirEksternal, @JsonKey(name: 'alamat_pengantaran') required this.alamatPengantaran, @JsonKey(name: 'no_hp_penerima') required this.noHpPenerima, @JsonKey(name: 'biaya_antar', fromJson: _toDouble) this.biayaAntar = 0, @JsonKey(name: 'delivery_status') required this.deliveryStatus, @JsonKey(name: 'waktu_ditugaskan') this.waktuDitugaskan, @JsonKey(name: 'waktu_terkirim') this.waktuTerkirim, @JsonKey(name: 'catatan_pengantaran') this.catatanPengantaran, this.order, this.kurir});
  factory _DeliveryModel.fromJson(Map<String, dynamic> json) => _$DeliveryModelFromJson(json);

@override@JsonKey(name: 'delivery_id') final  int deliveryId;
@override@JsonKey(name: 'order_id') final  int orderId;
@override@JsonKey(name: 'kurir_user_id') final  int? kurirUserId;
@override@JsonKey(name: 'nama_kurir_eksternal') final  String? namaKurirEksternal;
@override@JsonKey(name: 'alamat_pengantaran') final  String alamatPengantaran;
@override@JsonKey(name: 'no_hp_penerima') final  String noHpPenerima;
@override@JsonKey(name: 'biaya_antar', fromJson: _toDouble) final  double biayaAntar;
@override@JsonKey(name: 'delivery_status') final  String deliveryStatus;
@override@JsonKey(name: 'waktu_ditugaskan') final  DateTime? waktuDitugaskan;
@override@JsonKey(name: 'waktu_terkirim') final  DateTime? waktuTerkirim;
@override@JsonKey(name: 'catatan_pengantaran') final  String? catatanPengantaran;
@override final  OrderModel? order;
@override final  UserModel? kurir;

/// Create a copy of DeliveryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeliveryModelCopyWith<_DeliveryModel> get copyWith => __$DeliveryModelCopyWithImpl<_DeliveryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeliveryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeliveryModel&&(identical(other.deliveryId, deliveryId) || other.deliveryId == deliveryId)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.kurirUserId, kurirUserId) || other.kurirUserId == kurirUserId)&&(identical(other.namaKurirEksternal, namaKurirEksternal) || other.namaKurirEksternal == namaKurirEksternal)&&(identical(other.alamatPengantaran, alamatPengantaran) || other.alamatPengantaran == alamatPengantaran)&&(identical(other.noHpPenerima, noHpPenerima) || other.noHpPenerima == noHpPenerima)&&(identical(other.biayaAntar, biayaAntar) || other.biayaAntar == biayaAntar)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus)&&(identical(other.waktuDitugaskan, waktuDitugaskan) || other.waktuDitugaskan == waktuDitugaskan)&&(identical(other.waktuTerkirim, waktuTerkirim) || other.waktuTerkirim == waktuTerkirim)&&(identical(other.catatanPengantaran, catatanPengantaran) || other.catatanPengantaran == catatanPengantaran)&&(identical(other.order, order) || other.order == order)&&(identical(other.kurir, kurir) || other.kurir == kurir));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,deliveryId,orderId,kurirUserId,namaKurirEksternal,alamatPengantaran,noHpPenerima,biayaAntar,deliveryStatus,waktuDitugaskan,waktuTerkirim,catatanPengantaran,order,kurir);

@override
String toString() {
  return 'DeliveryModel(deliveryId: $deliveryId, orderId: $orderId, kurirUserId: $kurirUserId, namaKurirEksternal: $namaKurirEksternal, alamatPengantaran: $alamatPengantaran, noHpPenerima: $noHpPenerima, biayaAntar: $biayaAntar, deliveryStatus: $deliveryStatus, waktuDitugaskan: $waktuDitugaskan, waktuTerkirim: $waktuTerkirim, catatanPengantaran: $catatanPengantaran, order: $order, kurir: $kurir)';
}


}

/// @nodoc
abstract mixin class _$DeliveryModelCopyWith<$Res> implements $DeliveryModelCopyWith<$Res> {
  factory _$DeliveryModelCopyWith(_DeliveryModel value, $Res Function(_DeliveryModel) _then) = __$DeliveryModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'delivery_id') int deliveryId,@JsonKey(name: 'order_id') int orderId,@JsonKey(name: 'kurir_user_id') int? kurirUserId,@JsonKey(name: 'nama_kurir_eksternal') String? namaKurirEksternal,@JsonKey(name: 'alamat_pengantaran') String alamatPengantaran,@JsonKey(name: 'no_hp_penerima') String noHpPenerima,@JsonKey(name: 'biaya_antar', fromJson: _toDouble) double biayaAntar,@JsonKey(name: 'delivery_status') String deliveryStatus,@JsonKey(name: 'waktu_ditugaskan') DateTime? waktuDitugaskan,@JsonKey(name: 'waktu_terkirim') DateTime? waktuTerkirim,@JsonKey(name: 'catatan_pengantaran') String? catatanPengantaran, OrderModel? order, UserModel? kurir
});


@override $OrderModelCopyWith<$Res>? get order;@override $UserModelCopyWith<$Res>? get kurir;

}
/// @nodoc
class __$DeliveryModelCopyWithImpl<$Res>
    implements _$DeliveryModelCopyWith<$Res> {
  __$DeliveryModelCopyWithImpl(this._self, this._then);

  final _DeliveryModel _self;
  final $Res Function(_DeliveryModel) _then;

/// Create a copy of DeliveryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deliveryId = null,Object? orderId = null,Object? kurirUserId = freezed,Object? namaKurirEksternal = freezed,Object? alamatPengantaran = null,Object? noHpPenerima = null,Object? biayaAntar = null,Object? deliveryStatus = null,Object? waktuDitugaskan = freezed,Object? waktuTerkirim = freezed,Object? catatanPengantaran = freezed,Object? order = freezed,Object? kurir = freezed,}) {
  return _then(_DeliveryModel(
deliveryId: null == deliveryId ? _self.deliveryId : deliveryId // ignore: cast_nullable_to_non_nullable
as int,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,kurirUserId: freezed == kurirUserId ? _self.kurirUserId : kurirUserId // ignore: cast_nullable_to_non_nullable
as int?,namaKurirEksternal: freezed == namaKurirEksternal ? _self.namaKurirEksternal : namaKurirEksternal // ignore: cast_nullable_to_non_nullable
as String?,alamatPengantaran: null == alamatPengantaran ? _self.alamatPengantaran : alamatPengantaran // ignore: cast_nullable_to_non_nullable
as String,noHpPenerima: null == noHpPenerima ? _self.noHpPenerima : noHpPenerima // ignore: cast_nullable_to_non_nullable
as String,biayaAntar: null == biayaAntar ? _self.biayaAntar : biayaAntar // ignore: cast_nullable_to_non_nullable
as double,deliveryStatus: null == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as String,waktuDitugaskan: freezed == waktuDitugaskan ? _self.waktuDitugaskan : waktuDitugaskan // ignore: cast_nullable_to_non_nullable
as DateTime?,waktuTerkirim: freezed == waktuTerkirim ? _self.waktuTerkirim : waktuTerkirim // ignore: cast_nullable_to_non_nullable
as DateTime?,catatanPengantaran: freezed == catatanPengantaran ? _self.catatanPengantaran : catatanPengantaran // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as OrderModel?,kurir: freezed == kurir ? _self.kurir : kurir // ignore: cast_nullable_to_non_nullable
as UserModel?,
  ));
}

/// Create a copy of DeliveryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderModelCopyWith<$Res>? get order {
    if (_self.order == null) {
    return null;
  }

  return $OrderModelCopyWith<$Res>(_self.order!, (value) {
    return _then(_self.copyWith(order: value));
  });
}/// Create a copy of DeliveryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get kurir {
    if (_self.kurir == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.kurir!, (value) {
    return _then(_self.copyWith(kurir: value));
  });
}
}


/// @nodoc
mixin _$OrderModel {

@JsonKey(name: 'order_id') int get orderId;@JsonKey(name: 'nomor_order') String get nomorOrder;@JsonKey(name: 'client_order_uuid') String get clientOrderUuid;@JsonKey(name: 'external_order_ref') String? get externalOrderRef;@JsonKey(name: 'order_channel') String get orderChannel;@JsonKey(name: 'fulfillment_method') String get fulfillmentMethod;@JsonKey(name: 'order_status') String get orderStatus;@JsonKey(name: 'meja_id') int? get mejaId;@JsonKey(name: 'pelanggan_id') int? get pelangganId;@JsonKey(name: 'kasir_user_id') int? get kasirUserId;@JsonKey(name: 'waktu_pesan') DateTime? get waktuPesan;@JsonKey(name: 'waktu_selesai_dapur') DateTime? get waktuSelesaiDapur;@JsonKey(name: 'gross_amount', fromJson: _toDouble) double get grossAmount;@JsonKey(name: 'diskon_amount', fromJson: _toDouble) double get diskonAmount;@JsonKey(name: 'platform_fee', fromJson: _toDouble) double get platformFee;@JsonKey(name: 'payout_amount', fromJson: _toDouble) double get payoutAmount;@JsonKey(name: 'catatan_umum') String? get catatanUmum; MejaModel? get meja; PelangganModel? get pelanggan; List<OrderItemModel> get items; List<PaymentModel> get payments; DeliveryModel? get delivery;
/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderModelCopyWith<OrderModel> get copyWith => _$OrderModelCopyWithImpl<OrderModel>(this as OrderModel, _$identity);

  /// Serializes this OrderModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderModel&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.nomorOrder, nomorOrder) || other.nomorOrder == nomorOrder)&&(identical(other.clientOrderUuid, clientOrderUuid) || other.clientOrderUuid == clientOrderUuid)&&(identical(other.externalOrderRef, externalOrderRef) || other.externalOrderRef == externalOrderRef)&&(identical(other.orderChannel, orderChannel) || other.orderChannel == orderChannel)&&(identical(other.fulfillmentMethod, fulfillmentMethod) || other.fulfillmentMethod == fulfillmentMethod)&&(identical(other.orderStatus, orderStatus) || other.orderStatus == orderStatus)&&(identical(other.mejaId, mejaId) || other.mejaId == mejaId)&&(identical(other.pelangganId, pelangganId) || other.pelangganId == pelangganId)&&(identical(other.kasirUserId, kasirUserId) || other.kasirUserId == kasirUserId)&&(identical(other.waktuPesan, waktuPesan) || other.waktuPesan == waktuPesan)&&(identical(other.waktuSelesaiDapur, waktuSelesaiDapur) || other.waktuSelesaiDapur == waktuSelesaiDapur)&&(identical(other.grossAmount, grossAmount) || other.grossAmount == grossAmount)&&(identical(other.diskonAmount, diskonAmount) || other.diskonAmount == diskonAmount)&&(identical(other.platformFee, platformFee) || other.platformFee == platformFee)&&(identical(other.payoutAmount, payoutAmount) || other.payoutAmount == payoutAmount)&&(identical(other.catatanUmum, catatanUmum) || other.catatanUmum == catatanUmum)&&(identical(other.meja, meja) || other.meja == meja)&&(identical(other.pelanggan, pelanggan) || other.pelanggan == pelanggan)&&const DeepCollectionEquality().equals(other.items, items)&&const DeepCollectionEquality().equals(other.payments, payments)&&(identical(other.delivery, delivery) || other.delivery == delivery));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,orderId,nomorOrder,clientOrderUuid,externalOrderRef,orderChannel,fulfillmentMethod,orderStatus,mejaId,pelangganId,kasirUserId,waktuPesan,waktuSelesaiDapur,grossAmount,diskonAmount,platformFee,payoutAmount,catatanUmum,meja,pelanggan,const DeepCollectionEquality().hash(items),const DeepCollectionEquality().hash(payments),delivery]);

@override
String toString() {
  return 'OrderModel(orderId: $orderId, nomorOrder: $nomorOrder, clientOrderUuid: $clientOrderUuid, externalOrderRef: $externalOrderRef, orderChannel: $orderChannel, fulfillmentMethod: $fulfillmentMethod, orderStatus: $orderStatus, mejaId: $mejaId, pelangganId: $pelangganId, kasirUserId: $kasirUserId, waktuPesan: $waktuPesan, waktuSelesaiDapur: $waktuSelesaiDapur, grossAmount: $grossAmount, diskonAmount: $diskonAmount, platformFee: $platformFee, payoutAmount: $payoutAmount, catatanUmum: $catatanUmum, meja: $meja, pelanggan: $pelanggan, items: $items, payments: $payments, delivery: $delivery)';
}


}

/// @nodoc
abstract mixin class $OrderModelCopyWith<$Res>  {
  factory $OrderModelCopyWith(OrderModel value, $Res Function(OrderModel) _then) = _$OrderModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'order_id') int orderId,@JsonKey(name: 'nomor_order') String nomorOrder,@JsonKey(name: 'client_order_uuid') String clientOrderUuid,@JsonKey(name: 'external_order_ref') String? externalOrderRef,@JsonKey(name: 'order_channel') String orderChannel,@JsonKey(name: 'fulfillment_method') String fulfillmentMethod,@JsonKey(name: 'order_status') String orderStatus,@JsonKey(name: 'meja_id') int? mejaId,@JsonKey(name: 'pelanggan_id') int? pelangganId,@JsonKey(name: 'kasir_user_id') int? kasirUserId,@JsonKey(name: 'waktu_pesan') DateTime? waktuPesan,@JsonKey(name: 'waktu_selesai_dapur') DateTime? waktuSelesaiDapur,@JsonKey(name: 'gross_amount', fromJson: _toDouble) double grossAmount,@JsonKey(name: 'diskon_amount', fromJson: _toDouble) double diskonAmount,@JsonKey(name: 'platform_fee', fromJson: _toDouble) double platformFee,@JsonKey(name: 'payout_amount', fromJson: _toDouble) double payoutAmount,@JsonKey(name: 'catatan_umum') String? catatanUmum, MejaModel? meja, PelangganModel? pelanggan, List<OrderItemModel> items, List<PaymentModel> payments, DeliveryModel? delivery
});


$MejaModelCopyWith<$Res>? get meja;$PelangganModelCopyWith<$Res>? get pelanggan;$DeliveryModelCopyWith<$Res>? get delivery;

}
/// @nodoc
class _$OrderModelCopyWithImpl<$Res>
    implements $OrderModelCopyWith<$Res> {
  _$OrderModelCopyWithImpl(this._self, this._then);

  final OrderModel _self;
  final $Res Function(OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? nomorOrder = null,Object? clientOrderUuid = null,Object? externalOrderRef = freezed,Object? orderChannel = null,Object? fulfillmentMethod = null,Object? orderStatus = null,Object? mejaId = freezed,Object? pelangganId = freezed,Object? kasirUserId = freezed,Object? waktuPesan = freezed,Object? waktuSelesaiDapur = freezed,Object? grossAmount = null,Object? diskonAmount = null,Object? platformFee = null,Object? payoutAmount = null,Object? catatanUmum = freezed,Object? meja = freezed,Object? pelanggan = freezed,Object? items = null,Object? payments = null,Object? delivery = freezed,}) {
  return _then(_self.copyWith(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,nomorOrder: null == nomorOrder ? _self.nomorOrder : nomorOrder // ignore: cast_nullable_to_non_nullable
as String,clientOrderUuid: null == clientOrderUuid ? _self.clientOrderUuid : clientOrderUuid // ignore: cast_nullable_to_non_nullable
as String,externalOrderRef: freezed == externalOrderRef ? _self.externalOrderRef : externalOrderRef // ignore: cast_nullable_to_non_nullable
as String?,orderChannel: null == orderChannel ? _self.orderChannel : orderChannel // ignore: cast_nullable_to_non_nullable
as String,fulfillmentMethod: null == fulfillmentMethod ? _self.fulfillmentMethod : fulfillmentMethod // ignore: cast_nullable_to_non_nullable
as String,orderStatus: null == orderStatus ? _self.orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as String,mejaId: freezed == mejaId ? _self.mejaId : mejaId // ignore: cast_nullable_to_non_nullable
as int?,pelangganId: freezed == pelangganId ? _self.pelangganId : pelangganId // ignore: cast_nullable_to_non_nullable
as int?,kasirUserId: freezed == kasirUserId ? _self.kasirUserId : kasirUserId // ignore: cast_nullable_to_non_nullable
as int?,waktuPesan: freezed == waktuPesan ? _self.waktuPesan : waktuPesan // ignore: cast_nullable_to_non_nullable
as DateTime?,waktuSelesaiDapur: freezed == waktuSelesaiDapur ? _self.waktuSelesaiDapur : waktuSelesaiDapur // ignore: cast_nullable_to_non_nullable
as DateTime?,grossAmount: null == grossAmount ? _self.grossAmount : grossAmount // ignore: cast_nullable_to_non_nullable
as double,diskonAmount: null == diskonAmount ? _self.diskonAmount : diskonAmount // ignore: cast_nullable_to_non_nullable
as double,platformFee: null == platformFee ? _self.platformFee : platformFee // ignore: cast_nullable_to_non_nullable
as double,payoutAmount: null == payoutAmount ? _self.payoutAmount : payoutAmount // ignore: cast_nullable_to_non_nullable
as double,catatanUmum: freezed == catatanUmum ? _self.catatanUmum : catatanUmum // ignore: cast_nullable_to_non_nullable
as String?,meja: freezed == meja ? _self.meja : meja // ignore: cast_nullable_to_non_nullable
as MejaModel?,pelanggan: freezed == pelanggan ? _self.pelanggan : pelanggan // ignore: cast_nullable_to_non_nullable
as PelangganModel?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItemModel>,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as List<PaymentModel>,delivery: freezed == delivery ? _self.delivery : delivery // ignore: cast_nullable_to_non_nullable
as DeliveryModel?,
  ));
}
/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MejaModelCopyWith<$Res>? get meja {
    if (_self.meja == null) {
    return null;
  }

  return $MejaModelCopyWith<$Res>(_self.meja!, (value) {
    return _then(_self.copyWith(meja: value));
  });
}/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PelangganModelCopyWith<$Res>? get pelanggan {
    if (_self.pelanggan == null) {
    return null;
  }

  return $PelangganModelCopyWith<$Res>(_self.pelanggan!, (value) {
    return _then(_self.copyWith(pelanggan: value));
  });
}/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeliveryModelCopyWith<$Res>? get delivery {
    if (_self.delivery == null) {
    return null;
  }

  return $DeliveryModelCopyWith<$Res>(_self.delivery!, (value) {
    return _then(_self.copyWith(delivery: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderModel].
extension OrderModelPatterns on OrderModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'order_id')  int orderId, @JsonKey(name: 'nomor_order')  String nomorOrder, @JsonKey(name: 'client_order_uuid')  String clientOrderUuid, @JsonKey(name: 'external_order_ref')  String? externalOrderRef, @JsonKey(name: 'order_channel')  String orderChannel, @JsonKey(name: 'fulfillment_method')  String fulfillmentMethod, @JsonKey(name: 'order_status')  String orderStatus, @JsonKey(name: 'meja_id')  int? mejaId, @JsonKey(name: 'pelanggan_id')  int? pelangganId, @JsonKey(name: 'kasir_user_id')  int? kasirUserId, @JsonKey(name: 'waktu_pesan')  DateTime? waktuPesan, @JsonKey(name: 'waktu_selesai_dapur')  DateTime? waktuSelesaiDapur, @JsonKey(name: 'gross_amount', fromJson: _toDouble)  double grossAmount, @JsonKey(name: 'diskon_amount', fromJson: _toDouble)  double diskonAmount, @JsonKey(name: 'platform_fee', fromJson: _toDouble)  double platformFee, @JsonKey(name: 'payout_amount', fromJson: _toDouble)  double payoutAmount, @JsonKey(name: 'catatan_umum')  String? catatanUmum,  MejaModel? meja,  PelangganModel? pelanggan,  List<OrderItemModel> items,  List<PaymentModel> payments,  DeliveryModel? delivery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.orderId,_that.nomorOrder,_that.clientOrderUuid,_that.externalOrderRef,_that.orderChannel,_that.fulfillmentMethod,_that.orderStatus,_that.mejaId,_that.pelangganId,_that.kasirUserId,_that.waktuPesan,_that.waktuSelesaiDapur,_that.grossAmount,_that.diskonAmount,_that.platformFee,_that.payoutAmount,_that.catatanUmum,_that.meja,_that.pelanggan,_that.items,_that.payments,_that.delivery);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'order_id')  int orderId, @JsonKey(name: 'nomor_order')  String nomorOrder, @JsonKey(name: 'client_order_uuid')  String clientOrderUuid, @JsonKey(name: 'external_order_ref')  String? externalOrderRef, @JsonKey(name: 'order_channel')  String orderChannel, @JsonKey(name: 'fulfillment_method')  String fulfillmentMethod, @JsonKey(name: 'order_status')  String orderStatus, @JsonKey(name: 'meja_id')  int? mejaId, @JsonKey(name: 'pelanggan_id')  int? pelangganId, @JsonKey(name: 'kasir_user_id')  int? kasirUserId, @JsonKey(name: 'waktu_pesan')  DateTime? waktuPesan, @JsonKey(name: 'waktu_selesai_dapur')  DateTime? waktuSelesaiDapur, @JsonKey(name: 'gross_amount', fromJson: _toDouble)  double grossAmount, @JsonKey(name: 'diskon_amount', fromJson: _toDouble)  double diskonAmount, @JsonKey(name: 'platform_fee', fromJson: _toDouble)  double platformFee, @JsonKey(name: 'payout_amount', fromJson: _toDouble)  double payoutAmount, @JsonKey(name: 'catatan_umum')  String? catatanUmum,  MejaModel? meja,  PelangganModel? pelanggan,  List<OrderItemModel> items,  List<PaymentModel> payments,  DeliveryModel? delivery)  $default,) {final _that = this;
switch (_that) {
case _OrderModel():
return $default(_that.orderId,_that.nomorOrder,_that.clientOrderUuid,_that.externalOrderRef,_that.orderChannel,_that.fulfillmentMethod,_that.orderStatus,_that.mejaId,_that.pelangganId,_that.kasirUserId,_that.waktuPesan,_that.waktuSelesaiDapur,_that.grossAmount,_that.diskonAmount,_that.platformFee,_that.payoutAmount,_that.catatanUmum,_that.meja,_that.pelanggan,_that.items,_that.payments,_that.delivery);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'order_id')  int orderId, @JsonKey(name: 'nomor_order')  String nomorOrder, @JsonKey(name: 'client_order_uuid')  String clientOrderUuid, @JsonKey(name: 'external_order_ref')  String? externalOrderRef, @JsonKey(name: 'order_channel')  String orderChannel, @JsonKey(name: 'fulfillment_method')  String fulfillmentMethod, @JsonKey(name: 'order_status')  String orderStatus, @JsonKey(name: 'meja_id')  int? mejaId, @JsonKey(name: 'pelanggan_id')  int? pelangganId, @JsonKey(name: 'kasir_user_id')  int? kasirUserId, @JsonKey(name: 'waktu_pesan')  DateTime? waktuPesan, @JsonKey(name: 'waktu_selesai_dapur')  DateTime? waktuSelesaiDapur, @JsonKey(name: 'gross_amount', fromJson: _toDouble)  double grossAmount, @JsonKey(name: 'diskon_amount', fromJson: _toDouble)  double diskonAmount, @JsonKey(name: 'platform_fee', fromJson: _toDouble)  double platformFee, @JsonKey(name: 'payout_amount', fromJson: _toDouble)  double payoutAmount, @JsonKey(name: 'catatan_umum')  String? catatanUmum,  MejaModel? meja,  PelangganModel? pelanggan,  List<OrderItemModel> items,  List<PaymentModel> payments,  DeliveryModel? delivery)?  $default,) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.orderId,_that.nomorOrder,_that.clientOrderUuid,_that.externalOrderRef,_that.orderChannel,_that.fulfillmentMethod,_that.orderStatus,_that.mejaId,_that.pelangganId,_that.kasirUserId,_that.waktuPesan,_that.waktuSelesaiDapur,_that.grossAmount,_that.diskonAmount,_that.platformFee,_that.payoutAmount,_that.catatanUmum,_that.meja,_that.pelanggan,_that.items,_that.payments,_that.delivery);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderModel implements OrderModel {
  const _OrderModel({@JsonKey(name: 'order_id') required this.orderId, @JsonKey(name: 'nomor_order') required this.nomorOrder, @JsonKey(name: 'client_order_uuid') required this.clientOrderUuid, @JsonKey(name: 'external_order_ref') this.externalOrderRef, @JsonKey(name: 'order_channel') required this.orderChannel, @JsonKey(name: 'fulfillment_method') required this.fulfillmentMethod, @JsonKey(name: 'order_status') required this.orderStatus, @JsonKey(name: 'meja_id') this.mejaId, @JsonKey(name: 'pelanggan_id') this.pelangganId, @JsonKey(name: 'kasir_user_id') this.kasirUserId, @JsonKey(name: 'waktu_pesan') this.waktuPesan, @JsonKey(name: 'waktu_selesai_dapur') this.waktuSelesaiDapur, @JsonKey(name: 'gross_amount', fromJson: _toDouble) this.grossAmount = 0, @JsonKey(name: 'diskon_amount', fromJson: _toDouble) this.diskonAmount = 0, @JsonKey(name: 'platform_fee', fromJson: _toDouble) this.platformFee = 0, @JsonKey(name: 'payout_amount', fromJson: _toDouble) this.payoutAmount = 0, @JsonKey(name: 'catatan_umum') this.catatanUmum, this.meja, this.pelanggan, final  List<OrderItemModel> items = const [], final  List<PaymentModel> payments = const [], this.delivery}): _items = items,_payments = payments;
  factory _OrderModel.fromJson(Map<String, dynamic> json) => _$OrderModelFromJson(json);

@override@JsonKey(name: 'order_id') final  int orderId;
@override@JsonKey(name: 'nomor_order') final  String nomorOrder;
@override@JsonKey(name: 'client_order_uuid') final  String clientOrderUuid;
@override@JsonKey(name: 'external_order_ref') final  String? externalOrderRef;
@override@JsonKey(name: 'order_channel') final  String orderChannel;
@override@JsonKey(name: 'fulfillment_method') final  String fulfillmentMethod;
@override@JsonKey(name: 'order_status') final  String orderStatus;
@override@JsonKey(name: 'meja_id') final  int? mejaId;
@override@JsonKey(name: 'pelanggan_id') final  int? pelangganId;
@override@JsonKey(name: 'kasir_user_id') final  int? kasirUserId;
@override@JsonKey(name: 'waktu_pesan') final  DateTime? waktuPesan;
@override@JsonKey(name: 'waktu_selesai_dapur') final  DateTime? waktuSelesaiDapur;
@override@JsonKey(name: 'gross_amount', fromJson: _toDouble) final  double grossAmount;
@override@JsonKey(name: 'diskon_amount', fromJson: _toDouble) final  double diskonAmount;
@override@JsonKey(name: 'platform_fee', fromJson: _toDouble) final  double platformFee;
@override@JsonKey(name: 'payout_amount', fromJson: _toDouble) final  double payoutAmount;
@override@JsonKey(name: 'catatan_umum') final  String? catatanUmum;
@override final  MejaModel? meja;
@override final  PelangganModel? pelanggan;
 final  List<OrderItemModel> _items;
@override@JsonKey() List<OrderItemModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<PaymentModel> _payments;
@override@JsonKey() List<PaymentModel> get payments {
  if (_payments is EqualUnmodifiableListView) return _payments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_payments);
}

@override final  DeliveryModel? delivery;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderModelCopyWith<_OrderModel> get copyWith => __$OrderModelCopyWithImpl<_OrderModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderModel&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.nomorOrder, nomorOrder) || other.nomorOrder == nomorOrder)&&(identical(other.clientOrderUuid, clientOrderUuid) || other.clientOrderUuid == clientOrderUuid)&&(identical(other.externalOrderRef, externalOrderRef) || other.externalOrderRef == externalOrderRef)&&(identical(other.orderChannel, orderChannel) || other.orderChannel == orderChannel)&&(identical(other.fulfillmentMethod, fulfillmentMethod) || other.fulfillmentMethod == fulfillmentMethod)&&(identical(other.orderStatus, orderStatus) || other.orderStatus == orderStatus)&&(identical(other.mejaId, mejaId) || other.mejaId == mejaId)&&(identical(other.pelangganId, pelangganId) || other.pelangganId == pelangganId)&&(identical(other.kasirUserId, kasirUserId) || other.kasirUserId == kasirUserId)&&(identical(other.waktuPesan, waktuPesan) || other.waktuPesan == waktuPesan)&&(identical(other.waktuSelesaiDapur, waktuSelesaiDapur) || other.waktuSelesaiDapur == waktuSelesaiDapur)&&(identical(other.grossAmount, grossAmount) || other.grossAmount == grossAmount)&&(identical(other.diskonAmount, diskonAmount) || other.diskonAmount == diskonAmount)&&(identical(other.platformFee, platformFee) || other.platformFee == platformFee)&&(identical(other.payoutAmount, payoutAmount) || other.payoutAmount == payoutAmount)&&(identical(other.catatanUmum, catatanUmum) || other.catatanUmum == catatanUmum)&&(identical(other.meja, meja) || other.meja == meja)&&(identical(other.pelanggan, pelanggan) || other.pelanggan == pelanggan)&&const DeepCollectionEquality().equals(other._items, _items)&&const DeepCollectionEquality().equals(other._payments, _payments)&&(identical(other.delivery, delivery) || other.delivery == delivery));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,orderId,nomorOrder,clientOrderUuid,externalOrderRef,orderChannel,fulfillmentMethod,orderStatus,mejaId,pelangganId,kasirUserId,waktuPesan,waktuSelesaiDapur,grossAmount,diskonAmount,platformFee,payoutAmount,catatanUmum,meja,pelanggan,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_payments),delivery]);

@override
String toString() {
  return 'OrderModel(orderId: $orderId, nomorOrder: $nomorOrder, clientOrderUuid: $clientOrderUuid, externalOrderRef: $externalOrderRef, orderChannel: $orderChannel, fulfillmentMethod: $fulfillmentMethod, orderStatus: $orderStatus, mejaId: $mejaId, pelangganId: $pelangganId, kasirUserId: $kasirUserId, waktuPesan: $waktuPesan, waktuSelesaiDapur: $waktuSelesaiDapur, grossAmount: $grossAmount, diskonAmount: $diskonAmount, platformFee: $platformFee, payoutAmount: $payoutAmount, catatanUmum: $catatanUmum, meja: $meja, pelanggan: $pelanggan, items: $items, payments: $payments, delivery: $delivery)';
}


}

/// @nodoc
abstract mixin class _$OrderModelCopyWith<$Res> implements $OrderModelCopyWith<$Res> {
  factory _$OrderModelCopyWith(_OrderModel value, $Res Function(_OrderModel) _then) = __$OrderModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'order_id') int orderId,@JsonKey(name: 'nomor_order') String nomorOrder,@JsonKey(name: 'client_order_uuid') String clientOrderUuid,@JsonKey(name: 'external_order_ref') String? externalOrderRef,@JsonKey(name: 'order_channel') String orderChannel,@JsonKey(name: 'fulfillment_method') String fulfillmentMethod,@JsonKey(name: 'order_status') String orderStatus,@JsonKey(name: 'meja_id') int? mejaId,@JsonKey(name: 'pelanggan_id') int? pelangganId,@JsonKey(name: 'kasir_user_id') int? kasirUserId,@JsonKey(name: 'waktu_pesan') DateTime? waktuPesan,@JsonKey(name: 'waktu_selesai_dapur') DateTime? waktuSelesaiDapur,@JsonKey(name: 'gross_amount', fromJson: _toDouble) double grossAmount,@JsonKey(name: 'diskon_amount', fromJson: _toDouble) double diskonAmount,@JsonKey(name: 'platform_fee', fromJson: _toDouble) double platformFee,@JsonKey(name: 'payout_amount', fromJson: _toDouble) double payoutAmount,@JsonKey(name: 'catatan_umum') String? catatanUmum, MejaModel? meja, PelangganModel? pelanggan, List<OrderItemModel> items, List<PaymentModel> payments, DeliveryModel? delivery
});


@override $MejaModelCopyWith<$Res>? get meja;@override $PelangganModelCopyWith<$Res>? get pelanggan;@override $DeliveryModelCopyWith<$Res>? get delivery;

}
/// @nodoc
class __$OrderModelCopyWithImpl<$Res>
    implements _$OrderModelCopyWith<$Res> {
  __$OrderModelCopyWithImpl(this._self, this._then);

  final _OrderModel _self;
  final $Res Function(_OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? nomorOrder = null,Object? clientOrderUuid = null,Object? externalOrderRef = freezed,Object? orderChannel = null,Object? fulfillmentMethod = null,Object? orderStatus = null,Object? mejaId = freezed,Object? pelangganId = freezed,Object? kasirUserId = freezed,Object? waktuPesan = freezed,Object? waktuSelesaiDapur = freezed,Object? grossAmount = null,Object? diskonAmount = null,Object? platformFee = null,Object? payoutAmount = null,Object? catatanUmum = freezed,Object? meja = freezed,Object? pelanggan = freezed,Object? items = null,Object? payments = null,Object? delivery = freezed,}) {
  return _then(_OrderModel(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,nomorOrder: null == nomorOrder ? _self.nomorOrder : nomorOrder // ignore: cast_nullable_to_non_nullable
as String,clientOrderUuid: null == clientOrderUuid ? _self.clientOrderUuid : clientOrderUuid // ignore: cast_nullable_to_non_nullable
as String,externalOrderRef: freezed == externalOrderRef ? _self.externalOrderRef : externalOrderRef // ignore: cast_nullable_to_non_nullable
as String?,orderChannel: null == orderChannel ? _self.orderChannel : orderChannel // ignore: cast_nullable_to_non_nullable
as String,fulfillmentMethod: null == fulfillmentMethod ? _self.fulfillmentMethod : fulfillmentMethod // ignore: cast_nullable_to_non_nullable
as String,orderStatus: null == orderStatus ? _self.orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as String,mejaId: freezed == mejaId ? _self.mejaId : mejaId // ignore: cast_nullable_to_non_nullable
as int?,pelangganId: freezed == pelangganId ? _self.pelangganId : pelangganId // ignore: cast_nullable_to_non_nullable
as int?,kasirUserId: freezed == kasirUserId ? _self.kasirUserId : kasirUserId // ignore: cast_nullable_to_non_nullable
as int?,waktuPesan: freezed == waktuPesan ? _self.waktuPesan : waktuPesan // ignore: cast_nullable_to_non_nullable
as DateTime?,waktuSelesaiDapur: freezed == waktuSelesaiDapur ? _self.waktuSelesaiDapur : waktuSelesaiDapur // ignore: cast_nullable_to_non_nullable
as DateTime?,grossAmount: null == grossAmount ? _self.grossAmount : grossAmount // ignore: cast_nullable_to_non_nullable
as double,diskonAmount: null == diskonAmount ? _self.diskonAmount : diskonAmount // ignore: cast_nullable_to_non_nullable
as double,platformFee: null == platformFee ? _self.platformFee : platformFee // ignore: cast_nullable_to_non_nullable
as double,payoutAmount: null == payoutAmount ? _self.payoutAmount : payoutAmount // ignore: cast_nullable_to_non_nullable
as double,catatanUmum: freezed == catatanUmum ? _self.catatanUmum : catatanUmum // ignore: cast_nullable_to_non_nullable
as String?,meja: freezed == meja ? _self.meja : meja // ignore: cast_nullable_to_non_nullable
as MejaModel?,pelanggan: freezed == pelanggan ? _self.pelanggan : pelanggan // ignore: cast_nullable_to_non_nullable
as PelangganModel?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItemModel>,payments: null == payments ? _self._payments : payments // ignore: cast_nullable_to_non_nullable
as List<PaymentModel>,delivery: freezed == delivery ? _self.delivery : delivery // ignore: cast_nullable_to_non_nullable
as DeliveryModel?,
  ));
}

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MejaModelCopyWith<$Res>? get meja {
    if (_self.meja == null) {
    return null;
  }

  return $MejaModelCopyWith<$Res>(_self.meja!, (value) {
    return _then(_self.copyWith(meja: value));
  });
}/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PelangganModelCopyWith<$Res>? get pelanggan {
    if (_self.pelanggan == null) {
    return null;
  }

  return $PelangganModelCopyWith<$Res>(_self.pelanggan!, (value) {
    return _then(_self.copyWith(pelanggan: value));
  });
}/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeliveryModelCopyWith<$Res>? get delivery {
    if (_self.delivery == null) {
    return null;
  }

  return $DeliveryModelCopyWith<$Res>(_self.delivery!, (value) {
    return _then(_self.copyWith(delivery: value));
  });
}
}


/// @nodoc
mixin _$KasirShiftModel {

@JsonKey(name: 'shift_id') int get shiftId;@JsonKey(name: 'user_id') int get userId;@JsonKey(name: 'waktu_buka') DateTime? get waktuBuka;@JsonKey(name: 'waktu_tutup') DateTime? get waktuTutup;@JsonKey(name: 'kas_awal', fromJson: _toDouble) double get kasAwal;@JsonKey(name: 'kas_akhir_sistem', fromJson: _toDoubleNullable) double? get kasAkhirSistem;@JsonKey(name: 'kas_akhir_aktual', fromJson: _toDoubleNullable) double? get kasAkhirAktual;@JsonKey(name: 'selisih_kas', fromJson: _toDoubleNullable) double? get selisihKas;@JsonKey(name: 'status_shift') String get statusShift; String? get catatan;@JsonKey(name: 'total_tunai_paid', fromJson: _toDoubleNullable) double? get totalTunaiPaid;@JsonKey(name: 'kas_akhir_sistem_sementara', fromJson: _toDoubleNullable) double? get kasAkhirSistemSementara; UserModel? get user;
/// Create a copy of KasirShiftModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KasirShiftModelCopyWith<KasirShiftModel> get copyWith => _$KasirShiftModelCopyWithImpl<KasirShiftModel>(this as KasirShiftModel, _$identity);

  /// Serializes this KasirShiftModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KasirShiftModel&&(identical(other.shiftId, shiftId) || other.shiftId == shiftId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.waktuBuka, waktuBuka) || other.waktuBuka == waktuBuka)&&(identical(other.waktuTutup, waktuTutup) || other.waktuTutup == waktuTutup)&&(identical(other.kasAwal, kasAwal) || other.kasAwal == kasAwal)&&(identical(other.kasAkhirSistem, kasAkhirSistem) || other.kasAkhirSistem == kasAkhirSistem)&&(identical(other.kasAkhirAktual, kasAkhirAktual) || other.kasAkhirAktual == kasAkhirAktual)&&(identical(other.selisihKas, selisihKas) || other.selisihKas == selisihKas)&&(identical(other.statusShift, statusShift) || other.statusShift == statusShift)&&(identical(other.catatan, catatan) || other.catatan == catatan)&&(identical(other.totalTunaiPaid, totalTunaiPaid) || other.totalTunaiPaid == totalTunaiPaid)&&(identical(other.kasAkhirSistemSementara, kasAkhirSistemSementara) || other.kasAkhirSistemSementara == kasAkhirSistemSementara)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shiftId,userId,waktuBuka,waktuTutup,kasAwal,kasAkhirSistem,kasAkhirAktual,selisihKas,statusShift,catatan,totalTunaiPaid,kasAkhirSistemSementara,user);

@override
String toString() {
  return 'KasirShiftModel(shiftId: $shiftId, userId: $userId, waktuBuka: $waktuBuka, waktuTutup: $waktuTutup, kasAwal: $kasAwal, kasAkhirSistem: $kasAkhirSistem, kasAkhirAktual: $kasAkhirAktual, selisihKas: $selisihKas, statusShift: $statusShift, catatan: $catatan, totalTunaiPaid: $totalTunaiPaid, kasAkhirSistemSementara: $kasAkhirSistemSementara, user: $user)';
}


}

/// @nodoc
abstract mixin class $KasirShiftModelCopyWith<$Res>  {
  factory $KasirShiftModelCopyWith(KasirShiftModel value, $Res Function(KasirShiftModel) _then) = _$KasirShiftModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'shift_id') int shiftId,@JsonKey(name: 'user_id') int userId,@JsonKey(name: 'waktu_buka') DateTime? waktuBuka,@JsonKey(name: 'waktu_tutup') DateTime? waktuTutup,@JsonKey(name: 'kas_awal', fromJson: _toDouble) double kasAwal,@JsonKey(name: 'kas_akhir_sistem', fromJson: _toDoubleNullable) double? kasAkhirSistem,@JsonKey(name: 'kas_akhir_aktual', fromJson: _toDoubleNullable) double? kasAkhirAktual,@JsonKey(name: 'selisih_kas', fromJson: _toDoubleNullable) double? selisihKas,@JsonKey(name: 'status_shift') String statusShift, String? catatan,@JsonKey(name: 'total_tunai_paid', fromJson: _toDoubleNullable) double? totalTunaiPaid,@JsonKey(name: 'kas_akhir_sistem_sementara', fromJson: _toDoubleNullable) double? kasAkhirSistemSementara, UserModel? user
});


$UserModelCopyWith<$Res>? get user;

}
/// @nodoc
class _$KasirShiftModelCopyWithImpl<$Res>
    implements $KasirShiftModelCopyWith<$Res> {
  _$KasirShiftModelCopyWithImpl(this._self, this._then);

  final KasirShiftModel _self;
  final $Res Function(KasirShiftModel) _then;

/// Create a copy of KasirShiftModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shiftId = null,Object? userId = null,Object? waktuBuka = freezed,Object? waktuTutup = freezed,Object? kasAwal = null,Object? kasAkhirSistem = freezed,Object? kasAkhirAktual = freezed,Object? selisihKas = freezed,Object? statusShift = null,Object? catatan = freezed,Object? totalTunaiPaid = freezed,Object? kasAkhirSistemSementara = freezed,Object? user = freezed,}) {
  return _then(_self.copyWith(
shiftId: null == shiftId ? _self.shiftId : shiftId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,waktuBuka: freezed == waktuBuka ? _self.waktuBuka : waktuBuka // ignore: cast_nullable_to_non_nullable
as DateTime?,waktuTutup: freezed == waktuTutup ? _self.waktuTutup : waktuTutup // ignore: cast_nullable_to_non_nullable
as DateTime?,kasAwal: null == kasAwal ? _self.kasAwal : kasAwal // ignore: cast_nullable_to_non_nullable
as double,kasAkhirSistem: freezed == kasAkhirSistem ? _self.kasAkhirSistem : kasAkhirSistem // ignore: cast_nullable_to_non_nullable
as double?,kasAkhirAktual: freezed == kasAkhirAktual ? _self.kasAkhirAktual : kasAkhirAktual // ignore: cast_nullable_to_non_nullable
as double?,selisihKas: freezed == selisihKas ? _self.selisihKas : selisihKas // ignore: cast_nullable_to_non_nullable
as double?,statusShift: null == statusShift ? _self.statusShift : statusShift // ignore: cast_nullable_to_non_nullable
as String,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,totalTunaiPaid: freezed == totalTunaiPaid ? _self.totalTunaiPaid : totalTunaiPaid // ignore: cast_nullable_to_non_nullable
as double?,kasAkhirSistemSementara: freezed == kasAkhirSistemSementara ? _self.kasAkhirSistemSementara : kasAkhirSistemSementara // ignore: cast_nullable_to_non_nullable
as double?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel?,
  ));
}
/// Create a copy of KasirShiftModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [KasirShiftModel].
extension KasirShiftModelPatterns on KasirShiftModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KasirShiftModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KasirShiftModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KasirShiftModel value)  $default,){
final _that = this;
switch (_that) {
case _KasirShiftModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KasirShiftModel value)?  $default,){
final _that = this;
switch (_that) {
case _KasirShiftModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'shift_id')  int shiftId, @JsonKey(name: 'user_id')  int userId, @JsonKey(name: 'waktu_buka')  DateTime? waktuBuka, @JsonKey(name: 'waktu_tutup')  DateTime? waktuTutup, @JsonKey(name: 'kas_awal', fromJson: _toDouble)  double kasAwal, @JsonKey(name: 'kas_akhir_sistem', fromJson: _toDoubleNullable)  double? kasAkhirSistem, @JsonKey(name: 'kas_akhir_aktual', fromJson: _toDoubleNullable)  double? kasAkhirAktual, @JsonKey(name: 'selisih_kas', fromJson: _toDoubleNullable)  double? selisihKas, @JsonKey(name: 'status_shift')  String statusShift,  String? catatan, @JsonKey(name: 'total_tunai_paid', fromJson: _toDoubleNullable)  double? totalTunaiPaid, @JsonKey(name: 'kas_akhir_sistem_sementara', fromJson: _toDoubleNullable)  double? kasAkhirSistemSementara,  UserModel? user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KasirShiftModel() when $default != null:
return $default(_that.shiftId,_that.userId,_that.waktuBuka,_that.waktuTutup,_that.kasAwal,_that.kasAkhirSistem,_that.kasAkhirAktual,_that.selisihKas,_that.statusShift,_that.catatan,_that.totalTunaiPaid,_that.kasAkhirSistemSementara,_that.user);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'shift_id')  int shiftId, @JsonKey(name: 'user_id')  int userId, @JsonKey(name: 'waktu_buka')  DateTime? waktuBuka, @JsonKey(name: 'waktu_tutup')  DateTime? waktuTutup, @JsonKey(name: 'kas_awal', fromJson: _toDouble)  double kasAwal, @JsonKey(name: 'kas_akhir_sistem', fromJson: _toDoubleNullable)  double? kasAkhirSistem, @JsonKey(name: 'kas_akhir_aktual', fromJson: _toDoubleNullable)  double? kasAkhirAktual, @JsonKey(name: 'selisih_kas', fromJson: _toDoubleNullable)  double? selisihKas, @JsonKey(name: 'status_shift')  String statusShift,  String? catatan, @JsonKey(name: 'total_tunai_paid', fromJson: _toDoubleNullable)  double? totalTunaiPaid, @JsonKey(name: 'kas_akhir_sistem_sementara', fromJson: _toDoubleNullable)  double? kasAkhirSistemSementara,  UserModel? user)  $default,) {final _that = this;
switch (_that) {
case _KasirShiftModel():
return $default(_that.shiftId,_that.userId,_that.waktuBuka,_that.waktuTutup,_that.kasAwal,_that.kasAkhirSistem,_that.kasAkhirAktual,_that.selisihKas,_that.statusShift,_that.catatan,_that.totalTunaiPaid,_that.kasAkhirSistemSementara,_that.user);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'shift_id')  int shiftId, @JsonKey(name: 'user_id')  int userId, @JsonKey(name: 'waktu_buka')  DateTime? waktuBuka, @JsonKey(name: 'waktu_tutup')  DateTime? waktuTutup, @JsonKey(name: 'kas_awal', fromJson: _toDouble)  double kasAwal, @JsonKey(name: 'kas_akhir_sistem', fromJson: _toDoubleNullable)  double? kasAkhirSistem, @JsonKey(name: 'kas_akhir_aktual', fromJson: _toDoubleNullable)  double? kasAkhirAktual, @JsonKey(name: 'selisih_kas', fromJson: _toDoubleNullable)  double? selisihKas, @JsonKey(name: 'status_shift')  String statusShift,  String? catatan, @JsonKey(name: 'total_tunai_paid', fromJson: _toDoubleNullable)  double? totalTunaiPaid, @JsonKey(name: 'kas_akhir_sistem_sementara', fromJson: _toDoubleNullable)  double? kasAkhirSistemSementara,  UserModel? user)?  $default,) {final _that = this;
switch (_that) {
case _KasirShiftModel() when $default != null:
return $default(_that.shiftId,_that.userId,_that.waktuBuka,_that.waktuTutup,_that.kasAwal,_that.kasAkhirSistem,_that.kasAkhirAktual,_that.selisihKas,_that.statusShift,_that.catatan,_that.totalTunaiPaid,_that.kasAkhirSistemSementara,_that.user);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KasirShiftModel implements KasirShiftModel {
  const _KasirShiftModel({@JsonKey(name: 'shift_id') required this.shiftId, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'waktu_buka') this.waktuBuka, @JsonKey(name: 'waktu_tutup') this.waktuTutup, @JsonKey(name: 'kas_awal', fromJson: _toDouble) this.kasAwal = 0, @JsonKey(name: 'kas_akhir_sistem', fromJson: _toDoubleNullable) this.kasAkhirSistem, @JsonKey(name: 'kas_akhir_aktual', fromJson: _toDoubleNullable) this.kasAkhirAktual, @JsonKey(name: 'selisih_kas', fromJson: _toDoubleNullable) this.selisihKas, @JsonKey(name: 'status_shift') required this.statusShift, this.catatan, @JsonKey(name: 'total_tunai_paid', fromJson: _toDoubleNullable) this.totalTunaiPaid, @JsonKey(name: 'kas_akhir_sistem_sementara', fromJson: _toDoubleNullable) this.kasAkhirSistemSementara, this.user});
  factory _KasirShiftModel.fromJson(Map<String, dynamic> json) => _$KasirShiftModelFromJson(json);

@override@JsonKey(name: 'shift_id') final  int shiftId;
@override@JsonKey(name: 'user_id') final  int userId;
@override@JsonKey(name: 'waktu_buka') final  DateTime? waktuBuka;
@override@JsonKey(name: 'waktu_tutup') final  DateTime? waktuTutup;
@override@JsonKey(name: 'kas_awal', fromJson: _toDouble) final  double kasAwal;
@override@JsonKey(name: 'kas_akhir_sistem', fromJson: _toDoubleNullable) final  double? kasAkhirSistem;
@override@JsonKey(name: 'kas_akhir_aktual', fromJson: _toDoubleNullable) final  double? kasAkhirAktual;
@override@JsonKey(name: 'selisih_kas', fromJson: _toDoubleNullable) final  double? selisihKas;
@override@JsonKey(name: 'status_shift') final  String statusShift;
@override final  String? catatan;
@override@JsonKey(name: 'total_tunai_paid', fromJson: _toDoubleNullable) final  double? totalTunaiPaid;
@override@JsonKey(name: 'kas_akhir_sistem_sementara', fromJson: _toDoubleNullable) final  double? kasAkhirSistemSementara;
@override final  UserModel? user;

/// Create a copy of KasirShiftModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KasirShiftModelCopyWith<_KasirShiftModel> get copyWith => __$KasirShiftModelCopyWithImpl<_KasirShiftModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KasirShiftModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KasirShiftModel&&(identical(other.shiftId, shiftId) || other.shiftId == shiftId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.waktuBuka, waktuBuka) || other.waktuBuka == waktuBuka)&&(identical(other.waktuTutup, waktuTutup) || other.waktuTutup == waktuTutup)&&(identical(other.kasAwal, kasAwal) || other.kasAwal == kasAwal)&&(identical(other.kasAkhirSistem, kasAkhirSistem) || other.kasAkhirSistem == kasAkhirSistem)&&(identical(other.kasAkhirAktual, kasAkhirAktual) || other.kasAkhirAktual == kasAkhirAktual)&&(identical(other.selisihKas, selisihKas) || other.selisihKas == selisihKas)&&(identical(other.statusShift, statusShift) || other.statusShift == statusShift)&&(identical(other.catatan, catatan) || other.catatan == catatan)&&(identical(other.totalTunaiPaid, totalTunaiPaid) || other.totalTunaiPaid == totalTunaiPaid)&&(identical(other.kasAkhirSistemSementara, kasAkhirSistemSementara) || other.kasAkhirSistemSementara == kasAkhirSistemSementara)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shiftId,userId,waktuBuka,waktuTutup,kasAwal,kasAkhirSistem,kasAkhirAktual,selisihKas,statusShift,catatan,totalTunaiPaid,kasAkhirSistemSementara,user);

@override
String toString() {
  return 'KasirShiftModel(shiftId: $shiftId, userId: $userId, waktuBuka: $waktuBuka, waktuTutup: $waktuTutup, kasAwal: $kasAwal, kasAkhirSistem: $kasAkhirSistem, kasAkhirAktual: $kasAkhirAktual, selisihKas: $selisihKas, statusShift: $statusShift, catatan: $catatan, totalTunaiPaid: $totalTunaiPaid, kasAkhirSistemSementara: $kasAkhirSistemSementara, user: $user)';
}


}

/// @nodoc
abstract mixin class _$KasirShiftModelCopyWith<$Res> implements $KasirShiftModelCopyWith<$Res> {
  factory _$KasirShiftModelCopyWith(_KasirShiftModel value, $Res Function(_KasirShiftModel) _then) = __$KasirShiftModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'shift_id') int shiftId,@JsonKey(name: 'user_id') int userId,@JsonKey(name: 'waktu_buka') DateTime? waktuBuka,@JsonKey(name: 'waktu_tutup') DateTime? waktuTutup,@JsonKey(name: 'kas_awal', fromJson: _toDouble) double kasAwal,@JsonKey(name: 'kas_akhir_sistem', fromJson: _toDoubleNullable) double? kasAkhirSistem,@JsonKey(name: 'kas_akhir_aktual', fromJson: _toDoubleNullable) double? kasAkhirAktual,@JsonKey(name: 'selisih_kas', fromJson: _toDoubleNullable) double? selisihKas,@JsonKey(name: 'status_shift') String statusShift, String? catatan,@JsonKey(name: 'total_tunai_paid', fromJson: _toDoubleNullable) double? totalTunaiPaid,@JsonKey(name: 'kas_akhir_sistem_sementara', fromJson: _toDoubleNullable) double? kasAkhirSistemSementara, UserModel? user
});


@override $UserModelCopyWith<$Res>? get user;

}
/// @nodoc
class __$KasirShiftModelCopyWithImpl<$Res>
    implements _$KasirShiftModelCopyWith<$Res> {
  __$KasirShiftModelCopyWithImpl(this._self, this._then);

  final _KasirShiftModel _self;
  final $Res Function(_KasirShiftModel) _then;

/// Create a copy of KasirShiftModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shiftId = null,Object? userId = null,Object? waktuBuka = freezed,Object? waktuTutup = freezed,Object? kasAwal = null,Object? kasAkhirSistem = freezed,Object? kasAkhirAktual = freezed,Object? selisihKas = freezed,Object? statusShift = null,Object? catatan = freezed,Object? totalTunaiPaid = freezed,Object? kasAkhirSistemSementara = freezed,Object? user = freezed,}) {
  return _then(_KasirShiftModel(
shiftId: null == shiftId ? _self.shiftId : shiftId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,waktuBuka: freezed == waktuBuka ? _self.waktuBuka : waktuBuka // ignore: cast_nullable_to_non_nullable
as DateTime?,waktuTutup: freezed == waktuTutup ? _self.waktuTutup : waktuTutup // ignore: cast_nullable_to_non_nullable
as DateTime?,kasAwal: null == kasAwal ? _self.kasAwal : kasAwal // ignore: cast_nullable_to_non_nullable
as double,kasAkhirSistem: freezed == kasAkhirSistem ? _self.kasAkhirSistem : kasAkhirSistem // ignore: cast_nullable_to_non_nullable
as double?,kasAkhirAktual: freezed == kasAkhirAktual ? _self.kasAkhirAktual : kasAkhirAktual // ignore: cast_nullable_to_non_nullable
as double?,selisihKas: freezed == selisihKas ? _self.selisihKas : selisihKas // ignore: cast_nullable_to_non_nullable
as double?,statusShift: null == statusShift ? _self.statusShift : statusShift // ignore: cast_nullable_to_non_nullable
as String,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,totalTunaiPaid: freezed == totalTunaiPaid ? _self.totalTunaiPaid : totalTunaiPaid // ignore: cast_nullable_to_non_nullable
as double?,kasAkhirSistemSementara: freezed == kasAkhirSistemSementara ? _self.kasAkhirSistemSementara : kasAkhirSistemSementara // ignore: cast_nullable_to_non_nullable
as double?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel?,
  ));
}

/// Create a copy of KasirShiftModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$PeringatanMarginModel {

@JsonKey(name: 'alert_id') int get alertId;@JsonKey(name: 'bahan_id') int get bahanId;@JsonKey(name: 'menu_id') int get menuId;@JsonKey(name: 'persentase_kenaikan', fromJson: _toDouble) double get persentaseKenaikan;@JsonKey(name: 'hpp_lama', fromJson: _toDouble) double get hppLama;@JsonKey(name: 'hpp_simulasi_baru', fromJson: _toDouble) double get hppSimulasiBaru;@JsonKey(name: 'margin_lama', fromJson: _toDouble) double get marginLama;@JsonKey(name: 'margin_simulasi_baru', fromJson: _toDouble) double get marginSimulasiBaru;@JsonKey(name: 'rekomendasi_tindakan') String get rekomendasiTindakan;@JsonKey(name: 'status_alert') String get statusAlert;@JsonKey(name: 'created_at') DateTime? get createdAt; BahanBakuModel? get bahan; MenuItemModel? get menu;
/// Create a copy of PeringatanMarginModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeringatanMarginModelCopyWith<PeringatanMarginModel> get copyWith => _$PeringatanMarginModelCopyWithImpl<PeringatanMarginModel>(this as PeringatanMarginModel, _$identity);

  /// Serializes this PeringatanMarginModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeringatanMarginModel&&(identical(other.alertId, alertId) || other.alertId == alertId)&&(identical(other.bahanId, bahanId) || other.bahanId == bahanId)&&(identical(other.menuId, menuId) || other.menuId == menuId)&&(identical(other.persentaseKenaikan, persentaseKenaikan) || other.persentaseKenaikan == persentaseKenaikan)&&(identical(other.hppLama, hppLama) || other.hppLama == hppLama)&&(identical(other.hppSimulasiBaru, hppSimulasiBaru) || other.hppSimulasiBaru == hppSimulasiBaru)&&(identical(other.marginLama, marginLama) || other.marginLama == marginLama)&&(identical(other.marginSimulasiBaru, marginSimulasiBaru) || other.marginSimulasiBaru == marginSimulasiBaru)&&(identical(other.rekomendasiTindakan, rekomendasiTindakan) || other.rekomendasiTindakan == rekomendasiTindakan)&&(identical(other.statusAlert, statusAlert) || other.statusAlert == statusAlert)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.bahan, bahan) || other.bahan == bahan)&&(identical(other.menu, menu) || other.menu == menu));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,alertId,bahanId,menuId,persentaseKenaikan,hppLama,hppSimulasiBaru,marginLama,marginSimulasiBaru,rekomendasiTindakan,statusAlert,createdAt,bahan,menu);

@override
String toString() {
  return 'PeringatanMarginModel(alertId: $alertId, bahanId: $bahanId, menuId: $menuId, persentaseKenaikan: $persentaseKenaikan, hppLama: $hppLama, hppSimulasiBaru: $hppSimulasiBaru, marginLama: $marginLama, marginSimulasiBaru: $marginSimulasiBaru, rekomendasiTindakan: $rekomendasiTindakan, statusAlert: $statusAlert, createdAt: $createdAt, bahan: $bahan, menu: $menu)';
}


}

/// @nodoc
abstract mixin class $PeringatanMarginModelCopyWith<$Res>  {
  factory $PeringatanMarginModelCopyWith(PeringatanMarginModel value, $Res Function(PeringatanMarginModel) _then) = _$PeringatanMarginModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'alert_id') int alertId,@JsonKey(name: 'bahan_id') int bahanId,@JsonKey(name: 'menu_id') int menuId,@JsonKey(name: 'persentase_kenaikan', fromJson: _toDouble) double persentaseKenaikan,@JsonKey(name: 'hpp_lama', fromJson: _toDouble) double hppLama,@JsonKey(name: 'hpp_simulasi_baru', fromJson: _toDouble) double hppSimulasiBaru,@JsonKey(name: 'margin_lama', fromJson: _toDouble) double marginLama,@JsonKey(name: 'margin_simulasi_baru', fromJson: _toDouble) double marginSimulasiBaru,@JsonKey(name: 'rekomendasi_tindakan') String rekomendasiTindakan,@JsonKey(name: 'status_alert') String statusAlert,@JsonKey(name: 'created_at') DateTime? createdAt, BahanBakuModel? bahan, MenuItemModel? menu
});


$BahanBakuModelCopyWith<$Res>? get bahan;$MenuItemModelCopyWith<$Res>? get menu;

}
/// @nodoc
class _$PeringatanMarginModelCopyWithImpl<$Res>
    implements $PeringatanMarginModelCopyWith<$Res> {
  _$PeringatanMarginModelCopyWithImpl(this._self, this._then);

  final PeringatanMarginModel _self;
  final $Res Function(PeringatanMarginModel) _then;

/// Create a copy of PeringatanMarginModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? alertId = null,Object? bahanId = null,Object? menuId = null,Object? persentaseKenaikan = null,Object? hppLama = null,Object? hppSimulasiBaru = null,Object? marginLama = null,Object? marginSimulasiBaru = null,Object? rekomendasiTindakan = null,Object? statusAlert = null,Object? createdAt = freezed,Object? bahan = freezed,Object? menu = freezed,}) {
  return _then(_self.copyWith(
alertId: null == alertId ? _self.alertId : alertId // ignore: cast_nullable_to_non_nullable
as int,bahanId: null == bahanId ? _self.bahanId : bahanId // ignore: cast_nullable_to_non_nullable
as int,menuId: null == menuId ? _self.menuId : menuId // ignore: cast_nullable_to_non_nullable
as int,persentaseKenaikan: null == persentaseKenaikan ? _self.persentaseKenaikan : persentaseKenaikan // ignore: cast_nullable_to_non_nullable
as double,hppLama: null == hppLama ? _self.hppLama : hppLama // ignore: cast_nullable_to_non_nullable
as double,hppSimulasiBaru: null == hppSimulasiBaru ? _self.hppSimulasiBaru : hppSimulasiBaru // ignore: cast_nullable_to_non_nullable
as double,marginLama: null == marginLama ? _self.marginLama : marginLama // ignore: cast_nullable_to_non_nullable
as double,marginSimulasiBaru: null == marginSimulasiBaru ? _self.marginSimulasiBaru : marginSimulasiBaru // ignore: cast_nullable_to_non_nullable
as double,rekomendasiTindakan: null == rekomendasiTindakan ? _self.rekomendasiTindakan : rekomendasiTindakan // ignore: cast_nullable_to_non_nullable
as String,statusAlert: null == statusAlert ? _self.statusAlert : statusAlert // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,bahan: freezed == bahan ? _self.bahan : bahan // ignore: cast_nullable_to_non_nullable
as BahanBakuModel?,menu: freezed == menu ? _self.menu : menu // ignore: cast_nullable_to_non_nullable
as MenuItemModel?,
  ));
}
/// Create a copy of PeringatanMarginModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BahanBakuModelCopyWith<$Res>? get bahan {
    if (_self.bahan == null) {
    return null;
  }

  return $BahanBakuModelCopyWith<$Res>(_self.bahan!, (value) {
    return _then(_self.copyWith(bahan: value));
  });
}/// Create a copy of PeringatanMarginModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MenuItemModelCopyWith<$Res>? get menu {
    if (_self.menu == null) {
    return null;
  }

  return $MenuItemModelCopyWith<$Res>(_self.menu!, (value) {
    return _then(_self.copyWith(menu: value));
  });
}
}


/// Adds pattern-matching-related methods to [PeringatanMarginModel].
extension PeringatanMarginModelPatterns on PeringatanMarginModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeringatanMarginModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeringatanMarginModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeringatanMarginModel value)  $default,){
final _that = this;
switch (_that) {
case _PeringatanMarginModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeringatanMarginModel value)?  $default,){
final _that = this;
switch (_that) {
case _PeringatanMarginModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'alert_id')  int alertId, @JsonKey(name: 'bahan_id')  int bahanId, @JsonKey(name: 'menu_id')  int menuId, @JsonKey(name: 'persentase_kenaikan', fromJson: _toDouble)  double persentaseKenaikan, @JsonKey(name: 'hpp_lama', fromJson: _toDouble)  double hppLama, @JsonKey(name: 'hpp_simulasi_baru', fromJson: _toDouble)  double hppSimulasiBaru, @JsonKey(name: 'margin_lama', fromJson: _toDouble)  double marginLama, @JsonKey(name: 'margin_simulasi_baru', fromJson: _toDouble)  double marginSimulasiBaru, @JsonKey(name: 'rekomendasi_tindakan')  String rekomendasiTindakan, @JsonKey(name: 'status_alert')  String statusAlert, @JsonKey(name: 'created_at')  DateTime? createdAt,  BahanBakuModel? bahan,  MenuItemModel? menu)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeringatanMarginModel() when $default != null:
return $default(_that.alertId,_that.bahanId,_that.menuId,_that.persentaseKenaikan,_that.hppLama,_that.hppSimulasiBaru,_that.marginLama,_that.marginSimulasiBaru,_that.rekomendasiTindakan,_that.statusAlert,_that.createdAt,_that.bahan,_that.menu);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'alert_id')  int alertId, @JsonKey(name: 'bahan_id')  int bahanId, @JsonKey(name: 'menu_id')  int menuId, @JsonKey(name: 'persentase_kenaikan', fromJson: _toDouble)  double persentaseKenaikan, @JsonKey(name: 'hpp_lama', fromJson: _toDouble)  double hppLama, @JsonKey(name: 'hpp_simulasi_baru', fromJson: _toDouble)  double hppSimulasiBaru, @JsonKey(name: 'margin_lama', fromJson: _toDouble)  double marginLama, @JsonKey(name: 'margin_simulasi_baru', fromJson: _toDouble)  double marginSimulasiBaru, @JsonKey(name: 'rekomendasi_tindakan')  String rekomendasiTindakan, @JsonKey(name: 'status_alert')  String statusAlert, @JsonKey(name: 'created_at')  DateTime? createdAt,  BahanBakuModel? bahan,  MenuItemModel? menu)  $default,) {final _that = this;
switch (_that) {
case _PeringatanMarginModel():
return $default(_that.alertId,_that.bahanId,_that.menuId,_that.persentaseKenaikan,_that.hppLama,_that.hppSimulasiBaru,_that.marginLama,_that.marginSimulasiBaru,_that.rekomendasiTindakan,_that.statusAlert,_that.createdAt,_that.bahan,_that.menu);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'alert_id')  int alertId, @JsonKey(name: 'bahan_id')  int bahanId, @JsonKey(name: 'menu_id')  int menuId, @JsonKey(name: 'persentase_kenaikan', fromJson: _toDouble)  double persentaseKenaikan, @JsonKey(name: 'hpp_lama', fromJson: _toDouble)  double hppLama, @JsonKey(name: 'hpp_simulasi_baru', fromJson: _toDouble)  double hppSimulasiBaru, @JsonKey(name: 'margin_lama', fromJson: _toDouble)  double marginLama, @JsonKey(name: 'margin_simulasi_baru', fromJson: _toDouble)  double marginSimulasiBaru, @JsonKey(name: 'rekomendasi_tindakan')  String rekomendasiTindakan, @JsonKey(name: 'status_alert')  String statusAlert, @JsonKey(name: 'created_at')  DateTime? createdAt,  BahanBakuModel? bahan,  MenuItemModel? menu)?  $default,) {final _that = this;
switch (_that) {
case _PeringatanMarginModel() when $default != null:
return $default(_that.alertId,_that.bahanId,_that.menuId,_that.persentaseKenaikan,_that.hppLama,_that.hppSimulasiBaru,_that.marginLama,_that.marginSimulasiBaru,_that.rekomendasiTindakan,_that.statusAlert,_that.createdAt,_that.bahan,_that.menu);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PeringatanMarginModel implements PeringatanMarginModel {
  const _PeringatanMarginModel({@JsonKey(name: 'alert_id') required this.alertId, @JsonKey(name: 'bahan_id') required this.bahanId, @JsonKey(name: 'menu_id') required this.menuId, @JsonKey(name: 'persentase_kenaikan', fromJson: _toDouble) required this.persentaseKenaikan, @JsonKey(name: 'hpp_lama', fromJson: _toDouble) required this.hppLama, @JsonKey(name: 'hpp_simulasi_baru', fromJson: _toDouble) required this.hppSimulasiBaru, @JsonKey(name: 'margin_lama', fromJson: _toDouble) required this.marginLama, @JsonKey(name: 'margin_simulasi_baru', fromJson: _toDouble) required this.marginSimulasiBaru, @JsonKey(name: 'rekomendasi_tindakan') required this.rekomendasiTindakan, @JsonKey(name: 'status_alert') required this.statusAlert, @JsonKey(name: 'created_at') this.createdAt, this.bahan, this.menu});
  factory _PeringatanMarginModel.fromJson(Map<String, dynamic> json) => _$PeringatanMarginModelFromJson(json);

@override@JsonKey(name: 'alert_id') final  int alertId;
@override@JsonKey(name: 'bahan_id') final  int bahanId;
@override@JsonKey(name: 'menu_id') final  int menuId;
@override@JsonKey(name: 'persentase_kenaikan', fromJson: _toDouble) final  double persentaseKenaikan;
@override@JsonKey(name: 'hpp_lama', fromJson: _toDouble) final  double hppLama;
@override@JsonKey(name: 'hpp_simulasi_baru', fromJson: _toDouble) final  double hppSimulasiBaru;
@override@JsonKey(name: 'margin_lama', fromJson: _toDouble) final  double marginLama;
@override@JsonKey(name: 'margin_simulasi_baru', fromJson: _toDouble) final  double marginSimulasiBaru;
@override@JsonKey(name: 'rekomendasi_tindakan') final  String rekomendasiTindakan;
@override@JsonKey(name: 'status_alert') final  String statusAlert;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override final  BahanBakuModel? bahan;
@override final  MenuItemModel? menu;

/// Create a copy of PeringatanMarginModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeringatanMarginModelCopyWith<_PeringatanMarginModel> get copyWith => __$PeringatanMarginModelCopyWithImpl<_PeringatanMarginModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PeringatanMarginModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeringatanMarginModel&&(identical(other.alertId, alertId) || other.alertId == alertId)&&(identical(other.bahanId, bahanId) || other.bahanId == bahanId)&&(identical(other.menuId, menuId) || other.menuId == menuId)&&(identical(other.persentaseKenaikan, persentaseKenaikan) || other.persentaseKenaikan == persentaseKenaikan)&&(identical(other.hppLama, hppLama) || other.hppLama == hppLama)&&(identical(other.hppSimulasiBaru, hppSimulasiBaru) || other.hppSimulasiBaru == hppSimulasiBaru)&&(identical(other.marginLama, marginLama) || other.marginLama == marginLama)&&(identical(other.marginSimulasiBaru, marginSimulasiBaru) || other.marginSimulasiBaru == marginSimulasiBaru)&&(identical(other.rekomendasiTindakan, rekomendasiTindakan) || other.rekomendasiTindakan == rekomendasiTindakan)&&(identical(other.statusAlert, statusAlert) || other.statusAlert == statusAlert)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.bahan, bahan) || other.bahan == bahan)&&(identical(other.menu, menu) || other.menu == menu));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,alertId,bahanId,menuId,persentaseKenaikan,hppLama,hppSimulasiBaru,marginLama,marginSimulasiBaru,rekomendasiTindakan,statusAlert,createdAt,bahan,menu);

@override
String toString() {
  return 'PeringatanMarginModel(alertId: $alertId, bahanId: $bahanId, menuId: $menuId, persentaseKenaikan: $persentaseKenaikan, hppLama: $hppLama, hppSimulasiBaru: $hppSimulasiBaru, marginLama: $marginLama, marginSimulasiBaru: $marginSimulasiBaru, rekomendasiTindakan: $rekomendasiTindakan, statusAlert: $statusAlert, createdAt: $createdAt, bahan: $bahan, menu: $menu)';
}


}

/// @nodoc
abstract mixin class _$PeringatanMarginModelCopyWith<$Res> implements $PeringatanMarginModelCopyWith<$Res> {
  factory _$PeringatanMarginModelCopyWith(_PeringatanMarginModel value, $Res Function(_PeringatanMarginModel) _then) = __$PeringatanMarginModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'alert_id') int alertId,@JsonKey(name: 'bahan_id') int bahanId,@JsonKey(name: 'menu_id') int menuId,@JsonKey(name: 'persentase_kenaikan', fromJson: _toDouble) double persentaseKenaikan,@JsonKey(name: 'hpp_lama', fromJson: _toDouble) double hppLama,@JsonKey(name: 'hpp_simulasi_baru', fromJson: _toDouble) double hppSimulasiBaru,@JsonKey(name: 'margin_lama', fromJson: _toDouble) double marginLama,@JsonKey(name: 'margin_simulasi_baru', fromJson: _toDouble) double marginSimulasiBaru,@JsonKey(name: 'rekomendasi_tindakan') String rekomendasiTindakan,@JsonKey(name: 'status_alert') String statusAlert,@JsonKey(name: 'created_at') DateTime? createdAt, BahanBakuModel? bahan, MenuItemModel? menu
});


@override $BahanBakuModelCopyWith<$Res>? get bahan;@override $MenuItemModelCopyWith<$Res>? get menu;

}
/// @nodoc
class __$PeringatanMarginModelCopyWithImpl<$Res>
    implements _$PeringatanMarginModelCopyWith<$Res> {
  __$PeringatanMarginModelCopyWithImpl(this._self, this._then);

  final _PeringatanMarginModel _self;
  final $Res Function(_PeringatanMarginModel) _then;

/// Create a copy of PeringatanMarginModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? alertId = null,Object? bahanId = null,Object? menuId = null,Object? persentaseKenaikan = null,Object? hppLama = null,Object? hppSimulasiBaru = null,Object? marginLama = null,Object? marginSimulasiBaru = null,Object? rekomendasiTindakan = null,Object? statusAlert = null,Object? createdAt = freezed,Object? bahan = freezed,Object? menu = freezed,}) {
  return _then(_PeringatanMarginModel(
alertId: null == alertId ? _self.alertId : alertId // ignore: cast_nullable_to_non_nullable
as int,bahanId: null == bahanId ? _self.bahanId : bahanId // ignore: cast_nullable_to_non_nullable
as int,menuId: null == menuId ? _self.menuId : menuId // ignore: cast_nullable_to_non_nullable
as int,persentaseKenaikan: null == persentaseKenaikan ? _self.persentaseKenaikan : persentaseKenaikan // ignore: cast_nullable_to_non_nullable
as double,hppLama: null == hppLama ? _self.hppLama : hppLama // ignore: cast_nullable_to_non_nullable
as double,hppSimulasiBaru: null == hppSimulasiBaru ? _self.hppSimulasiBaru : hppSimulasiBaru // ignore: cast_nullable_to_non_nullable
as double,marginLama: null == marginLama ? _self.marginLama : marginLama // ignore: cast_nullable_to_non_nullable
as double,marginSimulasiBaru: null == marginSimulasiBaru ? _self.marginSimulasiBaru : marginSimulasiBaru // ignore: cast_nullable_to_non_nullable
as double,rekomendasiTindakan: null == rekomendasiTindakan ? _self.rekomendasiTindakan : rekomendasiTindakan // ignore: cast_nullable_to_non_nullable
as String,statusAlert: null == statusAlert ? _self.statusAlert : statusAlert // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,bahan: freezed == bahan ? _self.bahan : bahan // ignore: cast_nullable_to_non_nullable
as BahanBakuModel?,menu: freezed == menu ? _self.menu : menu // ignore: cast_nullable_to_non_nullable
as MenuItemModel?,
  ));
}

/// Create a copy of PeringatanMarginModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BahanBakuModelCopyWith<$Res>? get bahan {
    if (_self.bahan == null) {
    return null;
  }

  return $BahanBakuModelCopyWith<$Res>(_self.bahan!, (value) {
    return _then(_self.copyWith(bahan: value));
  });
}/// Create a copy of PeringatanMarginModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MenuItemModelCopyWith<$Res>? get menu {
    if (_self.menu == null) {
    return null;
  }

  return $MenuItemModelCopyWith<$Res>(_self.menu!, (value) {
    return _then(_self.copyWith(menu: value));
  });
}
}


/// @nodoc
mixin _$RekomendasiModel {

@JsonKey(name: 'rekomendasi_id') int get rekomendasiId;@JsonKey(name: 'menu_utama_id') int get menuUtamaId;@JsonKey(name: 'menu_pasangan_id') int? get menuPasanganId;@JsonKey(name: 'periode_mulai') String get periodeMulai;@JsonKey(name: 'periode_selesai') String get periodeSelesai;@JsonKey(name: 'jenis_rekomendasi') String get jenisRekomendasi;@JsonKey(name: 'jam_puncak') String? get jamPuncak;@JsonKey(name: 'skor_kepercayaan', fromJson: _toDoubleNullable) double? get skorKepercayaan;@JsonKey(name: 'deskripsi_rekomendasi') String get deskripsiRekomendasi; String get status;@JsonKey(name: 'menu_utama') MenuItemModel? get menuUtama;@JsonKey(name: 'menu_pasangan') MenuItemModel? get menuPasangan;
/// Create a copy of RekomendasiModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RekomendasiModelCopyWith<RekomendasiModel> get copyWith => _$RekomendasiModelCopyWithImpl<RekomendasiModel>(this as RekomendasiModel, _$identity);

  /// Serializes this RekomendasiModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RekomendasiModel&&(identical(other.rekomendasiId, rekomendasiId) || other.rekomendasiId == rekomendasiId)&&(identical(other.menuUtamaId, menuUtamaId) || other.menuUtamaId == menuUtamaId)&&(identical(other.menuPasanganId, menuPasanganId) || other.menuPasanganId == menuPasanganId)&&(identical(other.periodeMulai, periodeMulai) || other.periodeMulai == periodeMulai)&&(identical(other.periodeSelesai, periodeSelesai) || other.periodeSelesai == periodeSelesai)&&(identical(other.jenisRekomendasi, jenisRekomendasi) || other.jenisRekomendasi == jenisRekomendasi)&&(identical(other.jamPuncak, jamPuncak) || other.jamPuncak == jamPuncak)&&(identical(other.skorKepercayaan, skorKepercayaan) || other.skorKepercayaan == skorKepercayaan)&&(identical(other.deskripsiRekomendasi, deskripsiRekomendasi) || other.deskripsiRekomendasi == deskripsiRekomendasi)&&(identical(other.status, status) || other.status == status)&&(identical(other.menuUtama, menuUtama) || other.menuUtama == menuUtama)&&(identical(other.menuPasangan, menuPasangan) || other.menuPasangan == menuPasangan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rekomendasiId,menuUtamaId,menuPasanganId,periodeMulai,periodeSelesai,jenisRekomendasi,jamPuncak,skorKepercayaan,deskripsiRekomendasi,status,menuUtama,menuPasangan);

@override
String toString() {
  return 'RekomendasiModel(rekomendasiId: $rekomendasiId, menuUtamaId: $menuUtamaId, menuPasanganId: $menuPasanganId, periodeMulai: $periodeMulai, periodeSelesai: $periodeSelesai, jenisRekomendasi: $jenisRekomendasi, jamPuncak: $jamPuncak, skorKepercayaan: $skorKepercayaan, deskripsiRekomendasi: $deskripsiRekomendasi, status: $status, menuUtama: $menuUtama, menuPasangan: $menuPasangan)';
}


}

/// @nodoc
abstract mixin class $RekomendasiModelCopyWith<$Res>  {
  factory $RekomendasiModelCopyWith(RekomendasiModel value, $Res Function(RekomendasiModel) _then) = _$RekomendasiModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'rekomendasi_id') int rekomendasiId,@JsonKey(name: 'menu_utama_id') int menuUtamaId,@JsonKey(name: 'menu_pasangan_id') int? menuPasanganId,@JsonKey(name: 'periode_mulai') String periodeMulai,@JsonKey(name: 'periode_selesai') String periodeSelesai,@JsonKey(name: 'jenis_rekomendasi') String jenisRekomendasi,@JsonKey(name: 'jam_puncak') String? jamPuncak,@JsonKey(name: 'skor_kepercayaan', fromJson: _toDoubleNullable) double? skorKepercayaan,@JsonKey(name: 'deskripsi_rekomendasi') String deskripsiRekomendasi, String status,@JsonKey(name: 'menu_utama') MenuItemModel? menuUtama,@JsonKey(name: 'menu_pasangan') MenuItemModel? menuPasangan
});


$MenuItemModelCopyWith<$Res>? get menuUtama;$MenuItemModelCopyWith<$Res>? get menuPasangan;

}
/// @nodoc
class _$RekomendasiModelCopyWithImpl<$Res>
    implements $RekomendasiModelCopyWith<$Res> {
  _$RekomendasiModelCopyWithImpl(this._self, this._then);

  final RekomendasiModel _self;
  final $Res Function(RekomendasiModel) _then;

/// Create a copy of RekomendasiModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rekomendasiId = null,Object? menuUtamaId = null,Object? menuPasanganId = freezed,Object? periodeMulai = null,Object? periodeSelesai = null,Object? jenisRekomendasi = null,Object? jamPuncak = freezed,Object? skorKepercayaan = freezed,Object? deskripsiRekomendasi = null,Object? status = null,Object? menuUtama = freezed,Object? menuPasangan = freezed,}) {
  return _then(_self.copyWith(
rekomendasiId: null == rekomendasiId ? _self.rekomendasiId : rekomendasiId // ignore: cast_nullable_to_non_nullable
as int,menuUtamaId: null == menuUtamaId ? _self.menuUtamaId : menuUtamaId // ignore: cast_nullable_to_non_nullable
as int,menuPasanganId: freezed == menuPasanganId ? _self.menuPasanganId : menuPasanganId // ignore: cast_nullable_to_non_nullable
as int?,periodeMulai: null == periodeMulai ? _self.periodeMulai : periodeMulai // ignore: cast_nullable_to_non_nullable
as String,periodeSelesai: null == periodeSelesai ? _self.periodeSelesai : periodeSelesai // ignore: cast_nullable_to_non_nullable
as String,jenisRekomendasi: null == jenisRekomendasi ? _self.jenisRekomendasi : jenisRekomendasi // ignore: cast_nullable_to_non_nullable
as String,jamPuncak: freezed == jamPuncak ? _self.jamPuncak : jamPuncak // ignore: cast_nullable_to_non_nullable
as String?,skorKepercayaan: freezed == skorKepercayaan ? _self.skorKepercayaan : skorKepercayaan // ignore: cast_nullable_to_non_nullable
as double?,deskripsiRekomendasi: null == deskripsiRekomendasi ? _self.deskripsiRekomendasi : deskripsiRekomendasi // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,menuUtama: freezed == menuUtama ? _self.menuUtama : menuUtama // ignore: cast_nullable_to_non_nullable
as MenuItemModel?,menuPasangan: freezed == menuPasangan ? _self.menuPasangan : menuPasangan // ignore: cast_nullable_to_non_nullable
as MenuItemModel?,
  ));
}
/// Create a copy of RekomendasiModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MenuItemModelCopyWith<$Res>? get menuUtama {
    if (_self.menuUtama == null) {
    return null;
  }

  return $MenuItemModelCopyWith<$Res>(_self.menuUtama!, (value) {
    return _then(_self.copyWith(menuUtama: value));
  });
}/// Create a copy of RekomendasiModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MenuItemModelCopyWith<$Res>? get menuPasangan {
    if (_self.menuPasangan == null) {
    return null;
  }

  return $MenuItemModelCopyWith<$Res>(_self.menuPasangan!, (value) {
    return _then(_self.copyWith(menuPasangan: value));
  });
}
}


/// Adds pattern-matching-related methods to [RekomendasiModel].
extension RekomendasiModelPatterns on RekomendasiModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RekomendasiModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RekomendasiModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RekomendasiModel value)  $default,){
final _that = this;
switch (_that) {
case _RekomendasiModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RekomendasiModel value)?  $default,){
final _that = this;
switch (_that) {
case _RekomendasiModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'rekomendasi_id')  int rekomendasiId, @JsonKey(name: 'menu_utama_id')  int menuUtamaId, @JsonKey(name: 'menu_pasangan_id')  int? menuPasanganId, @JsonKey(name: 'periode_mulai')  String periodeMulai, @JsonKey(name: 'periode_selesai')  String periodeSelesai, @JsonKey(name: 'jenis_rekomendasi')  String jenisRekomendasi, @JsonKey(name: 'jam_puncak')  String? jamPuncak, @JsonKey(name: 'skor_kepercayaan', fromJson: _toDoubleNullable)  double? skorKepercayaan, @JsonKey(name: 'deskripsi_rekomendasi')  String deskripsiRekomendasi,  String status, @JsonKey(name: 'menu_utama')  MenuItemModel? menuUtama, @JsonKey(name: 'menu_pasangan')  MenuItemModel? menuPasangan)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RekomendasiModel() when $default != null:
return $default(_that.rekomendasiId,_that.menuUtamaId,_that.menuPasanganId,_that.periodeMulai,_that.periodeSelesai,_that.jenisRekomendasi,_that.jamPuncak,_that.skorKepercayaan,_that.deskripsiRekomendasi,_that.status,_that.menuUtama,_that.menuPasangan);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'rekomendasi_id')  int rekomendasiId, @JsonKey(name: 'menu_utama_id')  int menuUtamaId, @JsonKey(name: 'menu_pasangan_id')  int? menuPasanganId, @JsonKey(name: 'periode_mulai')  String periodeMulai, @JsonKey(name: 'periode_selesai')  String periodeSelesai, @JsonKey(name: 'jenis_rekomendasi')  String jenisRekomendasi, @JsonKey(name: 'jam_puncak')  String? jamPuncak, @JsonKey(name: 'skor_kepercayaan', fromJson: _toDoubleNullable)  double? skorKepercayaan, @JsonKey(name: 'deskripsi_rekomendasi')  String deskripsiRekomendasi,  String status, @JsonKey(name: 'menu_utama')  MenuItemModel? menuUtama, @JsonKey(name: 'menu_pasangan')  MenuItemModel? menuPasangan)  $default,) {final _that = this;
switch (_that) {
case _RekomendasiModel():
return $default(_that.rekomendasiId,_that.menuUtamaId,_that.menuPasanganId,_that.periodeMulai,_that.periodeSelesai,_that.jenisRekomendasi,_that.jamPuncak,_that.skorKepercayaan,_that.deskripsiRekomendasi,_that.status,_that.menuUtama,_that.menuPasangan);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'rekomendasi_id')  int rekomendasiId, @JsonKey(name: 'menu_utama_id')  int menuUtamaId, @JsonKey(name: 'menu_pasangan_id')  int? menuPasanganId, @JsonKey(name: 'periode_mulai')  String periodeMulai, @JsonKey(name: 'periode_selesai')  String periodeSelesai, @JsonKey(name: 'jenis_rekomendasi')  String jenisRekomendasi, @JsonKey(name: 'jam_puncak')  String? jamPuncak, @JsonKey(name: 'skor_kepercayaan', fromJson: _toDoubleNullable)  double? skorKepercayaan, @JsonKey(name: 'deskripsi_rekomendasi')  String deskripsiRekomendasi,  String status, @JsonKey(name: 'menu_utama')  MenuItemModel? menuUtama, @JsonKey(name: 'menu_pasangan')  MenuItemModel? menuPasangan)?  $default,) {final _that = this;
switch (_that) {
case _RekomendasiModel() when $default != null:
return $default(_that.rekomendasiId,_that.menuUtamaId,_that.menuPasanganId,_that.periodeMulai,_that.periodeSelesai,_that.jenisRekomendasi,_that.jamPuncak,_that.skorKepercayaan,_that.deskripsiRekomendasi,_that.status,_that.menuUtama,_that.menuPasangan);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RekomendasiModel implements RekomendasiModel {
  const _RekomendasiModel({@JsonKey(name: 'rekomendasi_id') required this.rekomendasiId, @JsonKey(name: 'menu_utama_id') required this.menuUtamaId, @JsonKey(name: 'menu_pasangan_id') this.menuPasanganId, @JsonKey(name: 'periode_mulai') required this.periodeMulai, @JsonKey(name: 'periode_selesai') required this.periodeSelesai, @JsonKey(name: 'jenis_rekomendasi') required this.jenisRekomendasi, @JsonKey(name: 'jam_puncak') this.jamPuncak, @JsonKey(name: 'skor_kepercayaan', fromJson: _toDoubleNullable) this.skorKepercayaan, @JsonKey(name: 'deskripsi_rekomendasi') required this.deskripsiRekomendasi, required this.status, @JsonKey(name: 'menu_utama') this.menuUtama, @JsonKey(name: 'menu_pasangan') this.menuPasangan});
  factory _RekomendasiModel.fromJson(Map<String, dynamic> json) => _$RekomendasiModelFromJson(json);

@override@JsonKey(name: 'rekomendasi_id') final  int rekomendasiId;
@override@JsonKey(name: 'menu_utama_id') final  int menuUtamaId;
@override@JsonKey(name: 'menu_pasangan_id') final  int? menuPasanganId;
@override@JsonKey(name: 'periode_mulai') final  String periodeMulai;
@override@JsonKey(name: 'periode_selesai') final  String periodeSelesai;
@override@JsonKey(name: 'jenis_rekomendasi') final  String jenisRekomendasi;
@override@JsonKey(name: 'jam_puncak') final  String? jamPuncak;
@override@JsonKey(name: 'skor_kepercayaan', fromJson: _toDoubleNullable) final  double? skorKepercayaan;
@override@JsonKey(name: 'deskripsi_rekomendasi') final  String deskripsiRekomendasi;
@override final  String status;
@override@JsonKey(name: 'menu_utama') final  MenuItemModel? menuUtama;
@override@JsonKey(name: 'menu_pasangan') final  MenuItemModel? menuPasangan;

/// Create a copy of RekomendasiModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RekomendasiModelCopyWith<_RekomendasiModel> get copyWith => __$RekomendasiModelCopyWithImpl<_RekomendasiModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RekomendasiModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RekomendasiModel&&(identical(other.rekomendasiId, rekomendasiId) || other.rekomendasiId == rekomendasiId)&&(identical(other.menuUtamaId, menuUtamaId) || other.menuUtamaId == menuUtamaId)&&(identical(other.menuPasanganId, menuPasanganId) || other.menuPasanganId == menuPasanganId)&&(identical(other.periodeMulai, periodeMulai) || other.periodeMulai == periodeMulai)&&(identical(other.periodeSelesai, periodeSelesai) || other.periodeSelesai == periodeSelesai)&&(identical(other.jenisRekomendasi, jenisRekomendasi) || other.jenisRekomendasi == jenisRekomendasi)&&(identical(other.jamPuncak, jamPuncak) || other.jamPuncak == jamPuncak)&&(identical(other.skorKepercayaan, skorKepercayaan) || other.skorKepercayaan == skorKepercayaan)&&(identical(other.deskripsiRekomendasi, deskripsiRekomendasi) || other.deskripsiRekomendasi == deskripsiRekomendasi)&&(identical(other.status, status) || other.status == status)&&(identical(other.menuUtama, menuUtama) || other.menuUtama == menuUtama)&&(identical(other.menuPasangan, menuPasangan) || other.menuPasangan == menuPasangan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rekomendasiId,menuUtamaId,menuPasanganId,periodeMulai,periodeSelesai,jenisRekomendasi,jamPuncak,skorKepercayaan,deskripsiRekomendasi,status,menuUtama,menuPasangan);

@override
String toString() {
  return 'RekomendasiModel(rekomendasiId: $rekomendasiId, menuUtamaId: $menuUtamaId, menuPasanganId: $menuPasanganId, periodeMulai: $periodeMulai, periodeSelesai: $periodeSelesai, jenisRekomendasi: $jenisRekomendasi, jamPuncak: $jamPuncak, skorKepercayaan: $skorKepercayaan, deskripsiRekomendasi: $deskripsiRekomendasi, status: $status, menuUtama: $menuUtama, menuPasangan: $menuPasangan)';
}


}

/// @nodoc
abstract mixin class _$RekomendasiModelCopyWith<$Res> implements $RekomendasiModelCopyWith<$Res> {
  factory _$RekomendasiModelCopyWith(_RekomendasiModel value, $Res Function(_RekomendasiModel) _then) = __$RekomendasiModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'rekomendasi_id') int rekomendasiId,@JsonKey(name: 'menu_utama_id') int menuUtamaId,@JsonKey(name: 'menu_pasangan_id') int? menuPasanganId,@JsonKey(name: 'periode_mulai') String periodeMulai,@JsonKey(name: 'periode_selesai') String periodeSelesai,@JsonKey(name: 'jenis_rekomendasi') String jenisRekomendasi,@JsonKey(name: 'jam_puncak') String? jamPuncak,@JsonKey(name: 'skor_kepercayaan', fromJson: _toDoubleNullable) double? skorKepercayaan,@JsonKey(name: 'deskripsi_rekomendasi') String deskripsiRekomendasi, String status,@JsonKey(name: 'menu_utama') MenuItemModel? menuUtama,@JsonKey(name: 'menu_pasangan') MenuItemModel? menuPasangan
});


@override $MenuItemModelCopyWith<$Res>? get menuUtama;@override $MenuItemModelCopyWith<$Res>? get menuPasangan;

}
/// @nodoc
class __$RekomendasiModelCopyWithImpl<$Res>
    implements _$RekomendasiModelCopyWith<$Res> {
  __$RekomendasiModelCopyWithImpl(this._self, this._then);

  final _RekomendasiModel _self;
  final $Res Function(_RekomendasiModel) _then;

/// Create a copy of RekomendasiModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rekomendasiId = null,Object? menuUtamaId = null,Object? menuPasanganId = freezed,Object? periodeMulai = null,Object? periodeSelesai = null,Object? jenisRekomendasi = null,Object? jamPuncak = freezed,Object? skorKepercayaan = freezed,Object? deskripsiRekomendasi = null,Object? status = null,Object? menuUtama = freezed,Object? menuPasangan = freezed,}) {
  return _then(_RekomendasiModel(
rekomendasiId: null == rekomendasiId ? _self.rekomendasiId : rekomendasiId // ignore: cast_nullable_to_non_nullable
as int,menuUtamaId: null == menuUtamaId ? _self.menuUtamaId : menuUtamaId // ignore: cast_nullable_to_non_nullable
as int,menuPasanganId: freezed == menuPasanganId ? _self.menuPasanganId : menuPasanganId // ignore: cast_nullable_to_non_nullable
as int?,periodeMulai: null == periodeMulai ? _self.periodeMulai : periodeMulai // ignore: cast_nullable_to_non_nullable
as String,periodeSelesai: null == periodeSelesai ? _self.periodeSelesai : periodeSelesai // ignore: cast_nullable_to_non_nullable
as String,jenisRekomendasi: null == jenisRekomendasi ? _self.jenisRekomendasi : jenisRekomendasi // ignore: cast_nullable_to_non_nullable
as String,jamPuncak: freezed == jamPuncak ? _self.jamPuncak : jamPuncak // ignore: cast_nullable_to_non_nullable
as String?,skorKepercayaan: freezed == skorKepercayaan ? _self.skorKepercayaan : skorKepercayaan // ignore: cast_nullable_to_non_nullable
as double?,deskripsiRekomendasi: null == deskripsiRekomendasi ? _self.deskripsiRekomendasi : deskripsiRekomendasi // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,menuUtama: freezed == menuUtama ? _self.menuUtama : menuUtama // ignore: cast_nullable_to_non_nullable
as MenuItemModel?,menuPasangan: freezed == menuPasangan ? _self.menuPasangan : menuPasangan // ignore: cast_nullable_to_non_nullable
as MenuItemModel?,
  ));
}

/// Create a copy of RekomendasiModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MenuItemModelCopyWith<$Res>? get menuUtama {
    if (_self.menuUtama == null) {
    return null;
  }

  return $MenuItemModelCopyWith<$Res>(_self.menuUtama!, (value) {
    return _then(_self.copyWith(menuUtama: value));
  });
}/// Create a copy of RekomendasiModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MenuItemModelCopyWith<$Res>? get menuPasangan {
    if (_self.menuPasangan == null) {
    return null;
  }

  return $MenuItemModelCopyWith<$Res>(_self.menuPasangan!, (value) {
    return _then(_self.copyWith(menuPasangan: value));
  });
}
}

// dart format on
