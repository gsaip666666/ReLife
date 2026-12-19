/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:relife_backend_client/src/protocol/connection_detail_dto.dart'
    as _id77z27p;
import 'package:relife_backend_client/src/protocol/electronics_category.dart'
    as _i77fgx91;
import 'package:relife_backend_client/src/protocol/listing_card_dto.dart'
    as _i3xfxpgh;
import 'package:relife_backend_client/src/protocol/moderation_report.dart'
    as _ibdr2ucq;
import 'package:relife_backend_client/src/protocol/public_user_dto.dart'
    as _iauncrm2;
import 'package:relife_backend_client/src/protocol/spec_input_dto.dart'
    as _iarkjb1k;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'auth_response_dto.dart' as _i4tqxxfn;
import 'blocked_user.dart' as _ij6czaod;
import 'component_listing.dart' as _iq5m01pi;
import 'component_photo.dart' as _i89dh8cn;
import 'component_spec.dart' as _ikq41oks;
import 'connection_detail_dto.dart' as _il0dh9hz;
import 'connection_message.dart' as _i6b19ode;
import 'connection_request.dart' as _iz5lkuxs;
import 'electronics_category.dart' as _ibzrr7pf;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'listing_card_dto.dart' as _i0d98nmf;
import 'moderation_report.dart' as _izh061lv;
import 'photo_upload_result_dto.dart' as _iddtlttq;
import 'provider_profile_dto.dart' as _i1nh7dfs;
import 'provider_review.dart' as _igtjw4q2;
import 'public_user_dto.dart' as _i1ofubxa;
import 'relife_exception.dart' as _ip7itxql;
import 'review_dto.dart' as _ivbsl9rf;
import 'scan_suggestion_dto.dart' as _irw1fz87;
import 'search_result_dto.dart' as _io771ld1;
import 'spec_input_dto.dart' as _i04zipd1;
export 'auth_response_dto.dart';
export 'blocked_user.dart';
export 'component_listing.dart';
export 'component_photo.dart';
export 'component_spec.dart';
export 'connection_detail_dto.dart';
export 'connection_message.dart';
export 'connection_request.dart';
export 'electronics_category.dart';
export 'greetings/greeting.dart';
export 'listing_card_dto.dart';
export 'moderation_report.dart';
export 'photo_upload_result_dto.dart';
export 'provider_profile_dto.dart';
export 'provider_review.dart';
export 'public_user_dto.dart';
export 'relife_exception.dart';
export 'review_dto.dart';
export 'scan_suggestion_dto.dart';
export 'search_result_dto.dart';
export 'spec_input_dto.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i4tqxxfn.AuthResponseDto>,
          _isc.getType<_ij6czaod.BlockedUser>,
          _isc.getType<_iq5m01pi.ComponentListing>,
          _isc.getType<_i89dh8cn.ComponentPhoto>,
          _isc.getType<_ikq41oks.ComponentSpec>,
          _isc.getType<_il0dh9hz.ConnectionDetailDto>,
          _isc.getType<_i6b19ode.ConnectionMessage>,
          _isc.getType<_iz5lkuxs.ConnectionRequest>,
          _isc.getType<_ibzrr7pf.ElectronicsCategory>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i0d98nmf.ListingCardDto>,
          _isc.getType<_izh061lv.ModerationReport>,
          _isc.getType<_iddtlttq.PhotoUploadResultDto>,
          _isc.getType<_i1nh7dfs.ProviderProfileDto>,
          _isc.getType<_igtjw4q2.ProviderReview>,
          _isc.getType<_i1ofubxa.PublicUserDto>,
          _isc.getType<_ip7itxql.RelifeException>,
          _isc.getType<_ivbsl9rf.ReviewDto>,
          _isc.getType<_irw1fz87.ScanSuggestionDto>,
          _isc.getType<_io771ld1.SearchResultDto>,
          _isc.getType<_i04zipd1.SpecInputDto>,
          _isc.getType<_i4tqxxfn.AuthResponseDto?>,
          _isc.getType<_ij6czaod.BlockedUser?>,
          _isc.getType<_iq5m01pi.ComponentListing?>,
          _isc.getType<_i89dh8cn.ComponentPhoto?>,
          _isc.getType<_ikq41oks.ComponentSpec?>,
          _isc.getType<_il0dh9hz.ConnectionDetailDto?>,
          _isc.getType<_i6b19ode.ConnectionMessage?>,
          _isc.getType<_iz5lkuxs.ConnectionRequest?>,
          _isc.getType<_ibzrr7pf.ElectronicsCategory?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_i0d98nmf.ListingCardDto?>,
          _isc.getType<_izh061lv.ModerationReport?>,
          _isc.getType<_iddtlttq.PhotoUploadResultDto?>,
          _isc.getType<_i1nh7dfs.ProviderProfileDto?>,
          _isc.getType<_igtjw4q2.ProviderReview?>,
          _isc.getType<_i1ofubxa.PublicUserDto?>,
          _isc.getType<_ip7itxql.RelifeException?>,
          _isc.getType<_ivbsl9rf.ReviewDto?>,
          _isc.getType<_irw1fz87.ScanSuggestionDto?>,
          _isc.getType<_io771ld1.SearchResultDto?>,
          _isc.getType<_i04zipd1.SpecInputDto?>,
          _isc.getType<List<_i6b19ode.ConnectionMessage>>,
          _isc.getType<List<_ikq41oks.ComponentSpec>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ivbsl9rf.ReviewDto>>,
          _isc.getType<List<_i0d98nmf.ListingCardDto>>,
          _isc.getType<Map<String, String>>,
          _isc.getType<List<_id77z27p.ConnectionDetailDto>>,
          _isc.getType<List<_i77fgx91.ElectronicsCategory>>,
          _isc.getType<List<_iarkjb1k.SpecInputDto>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_i3xfxpgh.ListingCardDto>>,
          _isc.getType<Map<String, String>>,
          _isc.getType<Map<String, String>?>,
          _isc.getType<List<_iauncrm2.PublicUserDto>>,
          _isc.getType<List<_ibdr2ucq.ModerationReport>>,
        ],
        modules: const [],
        classNames: const [
          'AuthResponseDto',
          'BlockedUser',
          'ComponentListing',
          'ComponentPhoto',
          'ComponentSpec',
          'ConnectionDetailDto',
          'ConnectionMessage',
          'ConnectionRequest',
          'ElectronicsCategory',
          'Greeting',
          'ListingCardDto',
          'ModerationReport',
          'PhotoUploadResultDto',
          'ProviderProfileDto',
          'ProviderReview',
          'PublicUserDto',
          'RelifeException',
          'ReviewDto',
          'ScanSuggestionDto',
          'SearchResultDto',
          'SpecInputDto',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i4tqxxfn.AuthResponseDto) {
      return _i4tqxxfn.AuthResponseDto.fromJson(data) as T;
    }
    if (t == _ij6czaod.BlockedUser) {
      return _ij6czaod.BlockedUser.fromJson(data) as T;
    }
    if (t == _iq5m01pi.ComponentListing) {
      return _iq5m01pi.ComponentListing.fromJson(data) as T;
    }
    if (t == _i89dh8cn.ComponentPhoto) {
      return _i89dh8cn.ComponentPhoto.fromJson(data) as T;
    }
    if (t == _ikq41oks.ComponentSpec) {
      return _ikq41oks.ComponentSpec.fromJson(data) as T;
    }
    if (t == _il0dh9hz.ConnectionDetailDto) {
      return _il0dh9hz.ConnectionDetailDto.fromJson(data) as T;
    }
    if (t == _i6b19ode.ConnectionMessage) {
      return _i6b19ode.ConnectionMessage.fromJson(data) as T;
    }
    if (t == _iz5lkuxs.ConnectionRequest) {
      return _iz5lkuxs.ConnectionRequest.fromJson(data) as T;
    }
    if (t == _ibzrr7pf.ElectronicsCategory) {
      return _ibzrr7pf.ElectronicsCategory.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i0d98nmf.ListingCardDto) {
      return _i0d98nmf.ListingCardDto.fromJson(data) as T;
    }
    if (t == _izh061lv.ModerationReport) {
      return _izh061lv.ModerationReport.fromJson(data) as T;
    }
    if (t == _iddtlttq.PhotoUploadResultDto) {
      return _iddtlttq.PhotoUploadResultDto.fromJson(data) as T;
    }
    if (t == _i1nh7dfs.ProviderProfileDto) {
      return _i1nh7dfs.ProviderProfileDto.fromJson(data) as T;
    }
    if (t == _igtjw4q2.ProviderReview) {
      return _igtjw4q2.ProviderReview.fromJson(data) as T;
    }
    if (t == _i1ofubxa.PublicUserDto) {
      return _i1ofubxa.PublicUserDto.fromJson(data) as T;
    }
    if (t == _ip7itxql.RelifeException) {
      return _ip7itxql.RelifeException.fromJson(data) as T;
    }
    if (t == _ivbsl9rf.ReviewDto) {
      return _ivbsl9rf.ReviewDto.fromJson(data) as T;
    }
    if (t == _irw1fz87.ScanSuggestionDto) {
      return _irw1fz87.ScanSuggestionDto.fromJson(data) as T;
    }
    if (t == _io771ld1.SearchResultDto) {
      return _io771ld1.SearchResultDto.fromJson(data) as T;
    }
    if (t == _i04zipd1.SpecInputDto) {
      return _i04zipd1.SpecInputDto.fromJson(data) as T;
    }
    if (t == _isc.getType<_i4tqxxfn.AuthResponseDto?>()) {
      return (data != null ? _i4tqxxfn.AuthResponseDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ij6czaod.BlockedUser?>()) {
      return (data != null ? _ij6czaod.BlockedUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iq5m01pi.ComponentListing?>()) {
      return (data != null ? _iq5m01pi.ComponentListing.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i89dh8cn.ComponentPhoto?>()) {
      return (data != null ? _i89dh8cn.ComponentPhoto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikq41oks.ComponentSpec?>()) {
      return (data != null ? _ikq41oks.ComponentSpec.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_il0dh9hz.ConnectionDetailDto?>()) {
      return (data != null
              ? _il0dh9hz.ConnectionDetailDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6b19ode.ConnectionMessage?>()) {
      return (data != null ? _i6b19ode.ConnectionMessage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iz5lkuxs.ConnectionRequest?>()) {
      return (data != null ? _iz5lkuxs.ConnectionRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ibzrr7pf.ElectronicsCategory?>()) {
      return (data != null
              ? _ibzrr7pf.ElectronicsCategory.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0d98nmf.ListingCardDto?>()) {
      return (data != null ? _i0d98nmf.ListingCardDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izh061lv.ModerationReport?>()) {
      return (data != null ? _izh061lv.ModerationReport.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iddtlttq.PhotoUploadResultDto?>()) {
      return (data != null
              ? _iddtlttq.PhotoUploadResultDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i1nh7dfs.ProviderProfileDto?>()) {
      return (data != null ? _i1nh7dfs.ProviderProfileDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igtjw4q2.ProviderReview?>()) {
      return (data != null ? _igtjw4q2.ProviderReview.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1ofubxa.PublicUserDto?>()) {
      return (data != null ? _i1ofubxa.PublicUserDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ip7itxql.RelifeException?>()) {
      return (data != null ? _ip7itxql.RelifeException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivbsl9rf.ReviewDto?>()) {
      return (data != null ? _ivbsl9rf.ReviewDto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irw1fz87.ScanSuggestionDto?>()) {
      return (data != null ? _irw1fz87.ScanSuggestionDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_io771ld1.SearchResultDto?>()) {
      return (data != null ? _io771ld1.SearchResultDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i04zipd1.SpecInputDto?>()) {
      return (data != null ? _i04zipd1.SpecInputDto.fromJson(data) : null) as T;
    }
    if (t == List<_i6b19ode.ConnectionMessage>) {
      return (data as List)
              .map((e) => deserialize<_i6b19ode.ConnectionMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_ikq41oks.ComponentSpec>) {
      return (data as List)
              .map((e) => deserialize<_ikq41oks.ComponentSpec>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ivbsl9rf.ReviewDto>) {
      return (data as List)
              .map((e) => deserialize<_ivbsl9rf.ReviewDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i0d98nmf.ListingCardDto>) {
      return (data as List)
              .map((e) => deserialize<_i0d98nmf.ListingCardDto>(e))
              .toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == List<_id77z27p.ConnectionDetailDto>) {
      return (data as List)
              .map((e) => deserialize<_id77z27p.ConnectionDetailDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i77fgx91.ElectronicsCategory>) {
      return (data as List)
              .map((e) => deserialize<_i77fgx91.ElectronicsCategory>(e))
              .toList()
          as T;
    }
    if (t == List<_iarkjb1k.SpecInputDto>) {
      return (data as List)
              .map((e) => deserialize<_iarkjb1k.SpecInputDto>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i3xfxpgh.ListingCardDto>) {
      return (data as List)
              .map((e) => deserialize<_i3xfxpgh.ListingCardDto>(e))
              .toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == _isc.getType<Map<String, String>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<String>(v)),
                )
              : null)
          as T;
    }
    if (t == List<_iauncrm2.PublicUserDto>) {
      return (data as List)
              .map((e) => deserialize<_iauncrm2.PublicUserDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ibdr2ucq.ModerationReport>) {
      return (data as List)
              .map((e) => deserialize<_ibdr2ucq.ModerationReport>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i4tqxxfn.AuthResponseDto => 'AuthResponseDto',
      _ij6czaod.BlockedUser => 'BlockedUser',
      _iq5m01pi.ComponentListing => 'ComponentListing',
      _i89dh8cn.ComponentPhoto => 'ComponentPhoto',
      _ikq41oks.ComponentSpec => 'ComponentSpec',
      _il0dh9hz.ConnectionDetailDto => 'ConnectionDetailDto',
      _i6b19ode.ConnectionMessage => 'ConnectionMessage',
      _iz5lkuxs.ConnectionRequest => 'ConnectionRequest',
      _ibzrr7pf.ElectronicsCategory => 'ElectronicsCategory',
      _izw8z7ou.Greeting => 'Greeting',
      _i0d98nmf.ListingCardDto => 'ListingCardDto',
      _izh061lv.ModerationReport => 'ModerationReport',
      _iddtlttq.PhotoUploadResultDto => 'PhotoUploadResultDto',
      _i1nh7dfs.ProviderProfileDto => 'ProviderProfileDto',
      _igtjw4q2.ProviderReview => 'ProviderReview',
      _i1ofubxa.PublicUserDto => 'PublicUserDto',
      _ip7itxql.RelifeException => 'RelifeException',
      _ivbsl9rf.ReviewDto => 'ReviewDto',
      _irw1fz87.ScanSuggestionDto => 'ScanSuggestionDto',
      _io771ld1.SearchResultDto => 'SearchResultDto',
      _i04zipd1.SpecInputDto => 'SpecInputDto',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'relife_backend.',
        '',
      );
    }

    switch (data) {
      case _i4tqxxfn.AuthResponseDto():
        return 'AuthResponseDto';
      case _ij6czaod.BlockedUser():
        return 'BlockedUser';
      case _iq5m01pi.ComponentListing():
        return 'ComponentListing';
      case _i89dh8cn.ComponentPhoto():
        return 'ComponentPhoto';
      case _ikq41oks.ComponentSpec():
        return 'ComponentSpec';
      case _il0dh9hz.ConnectionDetailDto():
        return 'ConnectionDetailDto';
      case _i6b19ode.ConnectionMessage():
        return 'ConnectionMessage';
      case _iz5lkuxs.ConnectionRequest():
        return 'ConnectionRequest';
      case _ibzrr7pf.ElectronicsCategory():
        return 'ElectronicsCategory';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i0d98nmf.ListingCardDto():
        return 'ListingCardDto';
      case _izh061lv.ModerationReport():
        return 'ModerationReport';
      case _iddtlttq.PhotoUploadResultDto():
        return 'PhotoUploadResultDto';
      case _i1nh7dfs.ProviderProfileDto():
        return 'ProviderProfileDto';
      case _igtjw4q2.ProviderReview():
        return 'ProviderReview';
      case _i1ofubxa.PublicUserDto():
        return 'PublicUserDto';
      case _ip7itxql.RelifeException():
        return 'RelifeException';
      case _ivbsl9rf.ReviewDto():
        return 'ReviewDto';
      case _irw1fz87.ScanSuggestionDto():
        return 'ScanSuggestionDto';
      case _io771ld1.SearchResultDto():
        return 'SearchResultDto';
      case _i04zipd1.SpecInputDto():
        return 'SpecInputDto';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AuthResponseDto') {
      return deserialize<_i4tqxxfn.AuthResponseDto>(data['data']);
    }
    if (dataClassName == 'BlockedUser') {
      return deserialize<_ij6czaod.BlockedUser>(data['data']);
    }
    if (dataClassName == 'ComponentListing') {
      return deserialize<_iq5m01pi.ComponentListing>(data['data']);
    }
    if (dataClassName == 'ComponentPhoto') {
      return deserialize<_i89dh8cn.ComponentPhoto>(data['data']);
    }
    if (dataClassName == 'ComponentSpec') {
      return deserialize<_ikq41oks.ComponentSpec>(data['data']);
    }
    if (dataClassName == 'ConnectionDetailDto') {
      return deserialize<_il0dh9hz.ConnectionDetailDto>(data['data']);
    }
    if (dataClassName == 'ConnectionMessage') {
      return deserialize<_i6b19ode.ConnectionMessage>(data['data']);
    }
    if (dataClassName == 'ConnectionRequest') {
      return deserialize<_iz5lkuxs.ConnectionRequest>(data['data']);
    }
    if (dataClassName == 'ElectronicsCategory') {
      return deserialize<_ibzrr7pf.ElectronicsCategory>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'ListingCardDto') {
      return deserialize<_i0d98nmf.ListingCardDto>(data['data']);
    }
    if (dataClassName == 'ModerationReport') {
      return deserialize<_izh061lv.ModerationReport>(data['data']);
    }
    if (dataClassName == 'PhotoUploadResultDto') {
      return deserialize<_iddtlttq.PhotoUploadResultDto>(data['data']);
    }
    if (dataClassName == 'ProviderProfileDto') {
      return deserialize<_i1nh7dfs.ProviderProfileDto>(data['data']);
    }
    if (dataClassName == 'ProviderReview') {
      return deserialize<_igtjw4q2.ProviderReview>(data['data']);
    }
    if (dataClassName == 'PublicUserDto') {
      return deserialize<_i1ofubxa.PublicUserDto>(data['data']);
    }
    if (dataClassName == 'RelifeException') {
      return deserialize<_ip7itxql.RelifeException>(data['data']);
    }
    if (dataClassName == 'ReviewDto') {
      return deserialize<_ivbsl9rf.ReviewDto>(data['data']);
    }
    if (dataClassName == 'ScanSuggestionDto') {
      return deserialize<_irw1fz87.ScanSuggestionDto>(data['data']);
    }
    if (dataClassName == 'SearchResultDto') {
      return deserialize<_io771ld1.SearchResultDto>(data['data']);
    }
    if (dataClassName == 'SpecInputDto') {
      return deserialize<_i04zipd1.SpecInputDto>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'relife_backend';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
