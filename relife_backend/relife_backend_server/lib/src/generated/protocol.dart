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
import 'package:relife_backend_server/src/generated/connection_detail_dto.dart'
    as _is6zfhw4;
import 'package:relife_backend_server/src/generated/electronics_category.dart'
    as _i5rg1xqr;
import 'package:relife_backend_server/src/generated/listing_card_dto.dart'
    as _igc66i0o;
import 'package:relife_backend_server/src/generated/moderation_report.dart'
    as _i8726swu;
import 'package:relife_backend_server/src/generated/public_user_dto.dart'
    as _ig8eunrd;
import 'package:relife_backend_server/src/generated/spec_input_dto.dart'
    as _i9nmr71v;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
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
import 'relife_user.dart' as _iggx6m8i;
import 'review_dto.dart' as _ivbsl9rf;
import 'scan_suggestion_dto.dart' as _irw1fz87;
import 'search_result_dto.dart' as _io771ld1;
import 'spec_input_dto.dart' as _i04zipd1;
import 'user_session.dart' as _i83vr064;
import 'user_verification.dart' as _id4qi1wo;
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
export 'relife_user.dart';
export 'review_dto.dart';
export 'scan_suggestion_dto.dart';
export 'search_result_dto.dart';
export 'spec_input_dto.dart';
export 'user_session.dart';
export 'user_verification.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i4tqxxfn.AuthResponseDto>,
          _is.getType<_ij6czaod.BlockedUser>,
          _is.getType<_iq5m01pi.ComponentListing>,
          _is.getType<_i89dh8cn.ComponentPhoto>,
          _is.getType<_ikq41oks.ComponentSpec>,
          _is.getType<_il0dh9hz.ConnectionDetailDto>,
          _is.getType<_i6b19ode.ConnectionMessage>,
          _is.getType<_iz5lkuxs.ConnectionRequest>,
          _is.getType<_ibzrr7pf.ElectronicsCategory>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_i0d98nmf.ListingCardDto>,
          _is.getType<_izh061lv.ModerationReport>,
          _is.getType<_iddtlttq.PhotoUploadResultDto>,
          _is.getType<_i1nh7dfs.ProviderProfileDto>,
          _is.getType<_igtjw4q2.ProviderReview>,
          _is.getType<_i1ofubxa.PublicUserDto>,
          _is.getType<_ip7itxql.RelifeException>,
          _is.getType<_iggx6m8i.RelifeUser>,
          _is.getType<_ivbsl9rf.ReviewDto>,
          _is.getType<_irw1fz87.ScanSuggestionDto>,
          _is.getType<_io771ld1.SearchResultDto>,
          _is.getType<_i04zipd1.SpecInputDto>,
          _is.getType<_i83vr064.UserSession>,
          _is.getType<_id4qi1wo.UserVerification>,
          _is.getType<_i4tqxxfn.AuthResponseDto?>,
          _is.getType<_ij6czaod.BlockedUser?>,
          _is.getType<_iq5m01pi.ComponentListing?>,
          _is.getType<_i89dh8cn.ComponentPhoto?>,
          _is.getType<_ikq41oks.ComponentSpec?>,
          _is.getType<_il0dh9hz.ConnectionDetailDto?>,
          _is.getType<_i6b19ode.ConnectionMessage?>,
          _is.getType<_iz5lkuxs.ConnectionRequest?>,
          _is.getType<_ibzrr7pf.ElectronicsCategory?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_i0d98nmf.ListingCardDto?>,
          _is.getType<_izh061lv.ModerationReport?>,
          _is.getType<_iddtlttq.PhotoUploadResultDto?>,
          _is.getType<_i1nh7dfs.ProviderProfileDto?>,
          _is.getType<_igtjw4q2.ProviderReview?>,
          _is.getType<_i1ofubxa.PublicUserDto?>,
          _is.getType<_ip7itxql.RelifeException?>,
          _is.getType<_iggx6m8i.RelifeUser?>,
          _is.getType<_ivbsl9rf.ReviewDto?>,
          _is.getType<_irw1fz87.ScanSuggestionDto?>,
          _is.getType<_io771ld1.SearchResultDto?>,
          _is.getType<_i04zipd1.SpecInputDto?>,
          _is.getType<_i83vr064.UserSession?>,
          _is.getType<_id4qi1wo.UserVerification?>,
          _is.getType<List<_i6b19ode.ConnectionMessage>>,
          _is.getType<List<_ikq41oks.ComponentSpec>>,
          _is.getType<List<String>>,
          _is.getType<List<_ivbsl9rf.ReviewDto>>,
          _is.getType<List<_i0d98nmf.ListingCardDto>>,
          _is.getType<Map<String, String>>,
          _is.getType<List<_is6zfhw4.ConnectionDetailDto>>,
          _is.getType<List<_i5rg1xqr.ElectronicsCategory>>,
          _is.getType<List<_i9nmr71v.SpecInputDto>>,
          _is.getType<List<String>>,
          _is.getType<List<_igc66i0o.ListingCardDto>>,
          _is.getType<Map<String, String>>,
          _is.getType<Map<String, String>?>,
          _is.getType<List<_ig8eunrd.PublicUserDto>>,
          _is.getType<List<_i8726swu.ModerationReport>>,
        ],
        modules: const [_isp.Protocol.new],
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
          'RelifeUser',
          'ReviewDto',
          'ScanSuggestionDto',
          'SearchResultDto',
          'SpecInputDto',
          'UserSession',
          'UserVerification',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'blocked_user',
      dartName: 'BlockedUser',
      schema: 'public',
      module: 'relife_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'blockerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'blockedUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'blocked_user_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'blockerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'blockedUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'component_listing',
      dartName: 'ComponentListing',
      schema: 'public',
      module: 'relife_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'listingType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'categoryKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'condition',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'quantity',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'unit',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pricingType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'priceInr',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'locality',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'city',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'pickupNotes',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'tagsCsv',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'primaryPhotoPath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'component_listing_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'component_listing_category_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'categoryKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'component_listing_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'component_photo',
      dartName: 'ComponentPhoto',
      schema: 'public',
      module: 'relife_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'listingId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'storagePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'fileName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mimeType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sizeBytes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'displayOrder',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'component_photo_listing_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'listingId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'component_spec',
      dartName: 'ComponentSpec',
      schema: 'public',
      module: 'relife_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'listingId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'specKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'specLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'specValue',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'numericValue',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'unit',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'component_spec_listing_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'listingId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'component_spec_key_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'specKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'connection_message',
      dartName: 'ConnectionMessage',
      schema: 'public',
      module: 'relife_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'connectionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'senderId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'senderName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isSystem',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'sentAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'connection_message_conn_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'connectionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'connection_request',
      dartName: 'ConnectionRequest',
      schema: 'public',
      module: 'relife_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'listingId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'providerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'requesterId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pickupWindow',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'initialMessage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'providerConfirmedComplete',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'requesterConfirmedComplete',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'connection_listing_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'listingId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'connection_provider_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'providerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'connection_requester_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'requesterId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'electronics_category',
      dartName: 'ElectronicsCategory',
      schema: 'public',
      module: 'relife_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'key',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'label',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'shortLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'displayOrder',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'electronics_category_key_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'key',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'moderation_report',
      dartName: 'ModerationReport',
      schema: 'public',
      module: 'relife_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'reporterId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'targetUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'targetListingId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'details',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'resolutionNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedByUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'moderation_report_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'provider_review',
      dartName: 'ProviderReview',
      schema: 'public',
      module: 'relife_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'connectionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'listingId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'reviewerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'revieweeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'rating',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'feedback',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'provider_review_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'connectionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reviewerId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'provider_review_reviewee_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'revieweeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'relife_user',
      dartName: 'RelifeUser',
      schema: 'public',
      module: 'relife_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'phone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'passwordHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'passwordSalt',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'bio',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organization',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'accountIntent',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'locality',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'city',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'interestsCsv',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isContactVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'isIdentityVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'averageRating',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'reviewCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'completedExchanges',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isSuspended',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'relife_user_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_session',
      dartName: 'UserSession',
      schema: 'public',
      module: 'relife_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'tokenHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_session_token_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tokenHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_session_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_verification',
      dartName: 'UserVerification',
      schema: 'public',
      module: 'relife_backend',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'channel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'target',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'codeHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'attempts',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_verification_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _iggx6m8i.RelifeUser) {
      return _iggx6m8i.RelifeUser.fromJson(data) as T;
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
    if (t == _i83vr064.UserSession) {
      return _i83vr064.UserSession.fromJson(data) as T;
    }
    if (t == _id4qi1wo.UserVerification) {
      return _id4qi1wo.UserVerification.fromJson(data) as T;
    }
    if (t == _is.getType<_i4tqxxfn.AuthResponseDto?>()) {
      return (data != null ? _i4tqxxfn.AuthResponseDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ij6czaod.BlockedUser?>()) {
      return (data != null ? _ij6czaod.BlockedUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iq5m01pi.ComponentListing?>()) {
      return (data != null ? _iq5m01pi.ComponentListing.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i89dh8cn.ComponentPhoto?>()) {
      return (data != null ? _i89dh8cn.ComponentPhoto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikq41oks.ComponentSpec?>()) {
      return (data != null ? _ikq41oks.ComponentSpec.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_il0dh9hz.ConnectionDetailDto?>()) {
      return (data != null
              ? _il0dh9hz.ConnectionDetailDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6b19ode.ConnectionMessage?>()) {
      return (data != null ? _i6b19ode.ConnectionMessage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iz5lkuxs.ConnectionRequest?>()) {
      return (data != null ? _iz5lkuxs.ConnectionRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibzrr7pf.ElectronicsCategory?>()) {
      return (data != null
              ? _ibzrr7pf.ElectronicsCategory.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0d98nmf.ListingCardDto?>()) {
      return (data != null ? _i0d98nmf.ListingCardDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izh061lv.ModerationReport?>()) {
      return (data != null ? _izh061lv.ModerationReport.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iddtlttq.PhotoUploadResultDto?>()) {
      return (data != null
              ? _iddtlttq.PhotoUploadResultDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i1nh7dfs.ProviderProfileDto?>()) {
      return (data != null ? _i1nh7dfs.ProviderProfileDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igtjw4q2.ProviderReview?>()) {
      return (data != null ? _igtjw4q2.ProviderReview.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i1ofubxa.PublicUserDto?>()) {
      return (data != null ? _i1ofubxa.PublicUserDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ip7itxql.RelifeException?>()) {
      return (data != null ? _ip7itxql.RelifeException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iggx6m8i.RelifeUser?>()) {
      return (data != null ? _iggx6m8i.RelifeUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivbsl9rf.ReviewDto?>()) {
      return (data != null ? _ivbsl9rf.ReviewDto.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_irw1fz87.ScanSuggestionDto?>()) {
      return (data != null ? _irw1fz87.ScanSuggestionDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_io771ld1.SearchResultDto?>()) {
      return (data != null ? _io771ld1.SearchResultDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i04zipd1.SpecInputDto?>()) {
      return (data != null ? _i04zipd1.SpecInputDto.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i83vr064.UserSession?>()) {
      return (data != null ? _i83vr064.UserSession.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_id4qi1wo.UserVerification?>()) {
      return (data != null ? _id4qi1wo.UserVerification.fromJson(data) : null)
          as T;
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
    if (t == List<_is6zfhw4.ConnectionDetailDto>) {
      return (data as List)
              .map((e) => deserialize<_is6zfhw4.ConnectionDetailDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i5rg1xqr.ElectronicsCategory>) {
      return (data as List)
              .map((e) => deserialize<_i5rg1xqr.ElectronicsCategory>(e))
              .toList()
          as T;
    }
    if (t == List<_i9nmr71v.SpecInputDto>) {
      return (data as List)
              .map((e) => deserialize<_i9nmr71v.SpecInputDto>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_igc66i0o.ListingCardDto>) {
      return (data as List)
              .map((e) => deserialize<_igc66i0o.ListingCardDto>(e))
              .toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == _is.getType<Map<String, String>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<String>(v)),
                )
              : null)
          as T;
    }
    if (t == List<_ig8eunrd.PublicUserDto>) {
      return (data as List)
              .map((e) => deserialize<_ig8eunrd.PublicUserDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i8726swu.ModerationReport>) {
      return (data as List)
              .map((e) => deserialize<_i8726swu.ModerationReport>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
      _iggx6m8i.RelifeUser => 'RelifeUser',
      _ivbsl9rf.ReviewDto => 'ReviewDto',
      _irw1fz87.ScanSuggestionDto => 'ScanSuggestionDto',
      _io771ld1.SearchResultDto => 'SearchResultDto',
      _i04zipd1.SpecInputDto => 'SpecInputDto',
      _i83vr064.UserSession => 'UserSession',
      _id4qi1wo.UserVerification => 'UserVerification',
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
      case _iggx6m8i.RelifeUser():
        return 'RelifeUser';
      case _ivbsl9rf.ReviewDto():
        return 'ReviewDto';
      case _irw1fz87.ScanSuggestionDto():
        return 'ScanSuggestionDto';
      case _io771ld1.SearchResultDto():
        return 'SearchResultDto';
      case _i04zipd1.SpecInputDto():
        return 'SpecInputDto';
      case _i83vr064.UserSession():
        return 'UserSession';
      case _id4qi1wo.UserVerification():
        return 'UserVerification';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName == 'RelifeUser') {
      return deserialize<_iggx6m8i.RelifeUser>(data['data']);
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
    if (dataClassName == 'UserSession') {
      return deserialize<_i83vr064.UserSession>(data['data']);
    }
    if (dataClassName == 'UserVerification') {
      return deserialize<_id4qi1wo.UserVerification>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ij6czaod.BlockedUser:
        return _ij6czaod.BlockedUser.t;
      case _iq5m01pi.ComponentListing:
        return _iq5m01pi.ComponentListing.t;
      case _i89dh8cn.ComponentPhoto:
        return _i89dh8cn.ComponentPhoto.t;
      case _ikq41oks.ComponentSpec:
        return _ikq41oks.ComponentSpec.t;
      case _i6b19ode.ConnectionMessage:
        return _i6b19ode.ConnectionMessage.t;
      case _iz5lkuxs.ConnectionRequest:
        return _iz5lkuxs.ConnectionRequest.t;
      case _ibzrr7pf.ElectronicsCategory:
        return _ibzrr7pf.ElectronicsCategory.t;
      case _izh061lv.ModerationReport:
        return _izh061lv.ModerationReport.t;
      case _igtjw4q2.ProviderReview:
        return _igtjw4q2.ProviderReview.t;
      case _iggx6m8i.RelifeUser:
        return _iggx6m8i.RelifeUser.t;
      case _i83vr064.UserSession:
        return _i83vr064.UserSession.t;
      case _id4qi1wo.UserVerification:
        return _id4qi1wo.UserVerification.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
