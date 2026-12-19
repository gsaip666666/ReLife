/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:typed_data' as _idt;
import 'package:relife_backend_server/src/generated/spec_input_dto.dart'
    as _i9nmr71v;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/auth_endpoint.dart' as _iyggisn2;
import '../endpoints/connection_endpoint.dart' as _id27oo01;
import '../endpoints/listing_endpoint.dart' as _ivghyawr;
import '../endpoints/trust_endpoint.dart' as _iz12wmdk;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'auth': _iyggisn2.AuthEndpoint()
        ..initialize(
          server,
          'auth',
          null,
        ),
      'connection': _id27oo01.ConnectionEndpoint()
        ..initialize(
          server,
          'connection',
          null,
        ),
      'listing': _ivghyawr.ListingEndpoint()
        ..initialize(
          server,
          'listing',
          null,
        ),
      'trust': _iz12wmdk.TrustEndpoint()
        ..initialize(
          server,
          'trust',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['auth'] = _is.EndpointConnector(
      name: 'auth',
      endpoint: endpoints['auth']!,
      methodConnectors: {
        'register': _is.MethodConnector(
          name: 'register',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'accountIntent': _is.ParameterDescription(
              name: 'accountIntent',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'locality': _is.ParameterDescription(
              name: 'locality',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'city': _is.ParameterDescription(
              name: 'city',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'interestsCsv': _is.ParameterDescription(
              name: 'interestsCsv',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bio': _is.ParameterDescription(
              name: 'bio',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'organization': _is.ParameterDescription(
              name: 'organization',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).register(
                session,
                name: params['name'],
                email: params['email'],
                phone: params['phone'],
                password: params['password'],
                accountIntent: params['accountIntent'],
                locality: params['locality'],
                city: params['city'],
                latitude: params['latitude'],
                longitude: params['longitude'],
                interestsCsv: params['interestsCsv'],
                bio: params['bio'],
                organization: params['organization'],
              ),
        ),
        'signIn': _is.MethodConnector(
          name: 'signIn',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).signIn(
                session,
                email: params['email'],
                password: params['password'],
              ),
        ),
        'signOut': _is.MethodConnector(
          name: 'signOut',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).signOut(
                session,
                params['token'],
              ),
        ),
        'me': _is.MethodConnector(
          name: 'me',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).me(
                session,
                params['token'],
              ),
        ),
        'requestVerificationCode': _is.MethodConnector(
          name: 'requestVerificationCode',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'channel': _is.ParameterDescription(
              name: 'channel',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint)
                  .requestVerificationCode(
                    session,
                    token: params['token'],
                    channel: params['channel'],
                  ),
        ),
        'verifyContactCode': _is.MethodConnector(
          name: 'verifyContactCode',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint)
                  .verifyContactCode(
                    session,
                    token: params['token'],
                    code: params['code'],
                  ),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bio': _is.ParameterDescription(
              name: 'bio',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'organization': _is.ParameterDescription(
              name: 'organization',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'accountIntent': _is.ParameterDescription(
              name: 'accountIntent',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'locality': _is.ParameterDescription(
              name: 'locality',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'city': _is.ParameterDescription(
              name: 'city',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'interestsCsv': _is.ParameterDescription(
              name: 'interestsCsv',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['auth'] as _iyggisn2.AuthEndpoint).updateProfile(
                    session,
                    token: params['token'],
                    name: params['name'],
                    bio: params['bio'],
                    organization: params['organization'],
                    accountIntent: params['accountIntent'],
                    locality: params['locality'],
                    city: params['city'],
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    interestsCsv: params['interestsCsv'],
                    phone: params['phone'],
                  ),
        ),
      },
    );
    connectors['connection'] = _is.EndpointConnector(
      name: 'connection',
      endpoint: endpoints['connection']!,
      methodConnectors: {
        'createConnectionRequest': _is.MethodConnector(
          name: 'createConnectionRequest',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'listingId': _is.ParameterDescription(
              name: 'listingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pickupWindow': _is.ParameterDescription(
              name: 'pickupWindow',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'initialMessage': _is.ParameterDescription(
              name: 'initialMessage',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['connection'] as _id27oo01.ConnectionEndpoint)
                      .createConnectionRequest(
                        session,
                        token: params['token'],
                        listingId: params['listingId'],
                        pickupWindow: params['pickupWindow'],
                        initialMessage: params['initialMessage'],
                      ),
        ),
        'listConnections': _is.MethodConnector(
          name: 'listConnections',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['connection'] as _id27oo01.ConnectionEndpoint)
                      .listConnections(
                        session,
                        token: params['token'],
                      ),
        ),
        'getConnectionDetail': _is.MethodConnector(
          name: 'getConnectionDetail',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'connectionId': _is.ParameterDescription(
              name: 'connectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['connection'] as _id27oo01.ConnectionEndpoint)
                      .getConnectionDetail(
                        session,
                        token: params['token'],
                        connectionId: params['connectionId'],
                      ),
        ),
        'respondToRequest': _is.MethodConnector(
          name: 'respondToRequest',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'connectionId': _is.ParameterDescription(
              name: 'connectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'accept': _is.ParameterDescription(
              name: 'accept',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['connection'] as _id27oo01.ConnectionEndpoint)
                      .respondToRequest(
                        session,
                        token: params['token'],
                        connectionId: params['connectionId'],
                        accept: params['accept'],
                      ),
        ),
        'sendMessage': _is.MethodConnector(
          name: 'sendMessage',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'connectionId': _is.ParameterDescription(
              name: 'connectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'body': _is.ParameterDescription(
              name: 'body',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['connection'] as _id27oo01.ConnectionEndpoint)
                      .sendMessage(
                        session,
                        token: params['token'],
                        connectionId: params['connectionId'],
                        body: params['body'],
                      ),
        ),
        'confirmCompletion': _is.MethodConnector(
          name: 'confirmCompletion',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'connectionId': _is.ParameterDescription(
              name: 'connectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['connection'] as _id27oo01.ConnectionEndpoint)
                      .confirmCompletion(
                        session,
                        token: params['token'],
                        connectionId: params['connectionId'],
                      ),
        ),
        'cancelConnection': _is.MethodConnector(
          name: 'cancelConnection',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'connectionId': _is.ParameterDescription(
              name: 'connectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['connection'] as _id27oo01.ConnectionEndpoint)
                      .cancelConnection(
                        session,
                        token: params['token'],
                        connectionId: params['connectionId'],
                      ),
        ),
      },
    );
    connectors['listing'] = _is.EndpointConnector(
      name: 'listing',
      endpoint: endpoints['listing']!,
      methodConnectors: {
        'getCategories': _is.MethodConnector(
          name: 'getCategories',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['listing'] as _ivghyawr.ListingEndpoint)
                  .getCategories(session),
        ),
        'uploadPhoto': _is.MethodConnector(
          name: 'uploadPhoto',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'mimeType': _is.ParameterDescription(
              name: 'mimeType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bytes': _is.ParameterDescription(
              name: 'bytes',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['listing'] as _ivghyawr.ListingEndpoint)
                  .uploadPhoto(
                    session,
                    token: params['token'],
                    fileName: params['fileName'],
                    mimeType: params['mimeType'],
                    bytes: params['bytes'],
                  ),
        ),
        'getPhotoBytes': _is.MethodConnector(
          name: 'getPhotoBytes',
          params: {
            'storagePath': _is.ParameterDescription(
              name: 'storagePath',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['listing'] as _ivghyawr.ListingEndpoint)
                  .getPhotoBytes(
                    session,
                    params['storagePath'],
                  ),
        ),
        'analyzeScannedComponent': _is.MethodConnector(
          name: 'analyzeScannedComponent',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'hintText': _is.ParameterDescription(
              name: 'hintText',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['listing'] as _ivghyawr.ListingEndpoint)
                  .analyzeScannedComponent(
                    session,
                    token: params['token'],
                    fileName: params['fileName'],
                    hintText: params['hintText'],
                  ),
        ),
        'createListing': _is.MethodConnector(
          name: 'createListing',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'listingType': _is.ParameterDescription(
              name: 'listingType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'categoryKey': _is.ParameterDescription(
              name: 'categoryKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'condition': _is.ParameterDescription(
              name: 'condition',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'quantity': _is.ParameterDescription(
              name: 'quantity',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'unit': _is.ParameterDescription(
              name: 'unit',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'pricingType': _is.ParameterDescription(
              name: 'pricingType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'priceInr': _is.ParameterDescription(
              name: 'priceInr',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'locality': _is.ParameterDescription(
              name: 'locality',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'city': _is.ParameterDescription(
              name: 'city',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'pickupNotes': _is.ParameterDescription(
              name: 'pickupNotes',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'tagsCsv': _is.ParameterDescription(
              name: 'tagsCsv',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'specs': _is.ParameterDescription(
              name: 'specs',
              type: _is.getType<List<_i9nmr71v.SpecInputDto>>(),
              nullable: false,
            ),
            'photoStoragePaths': _is.ParameterDescription(
              name: 'photoStoragePaths',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['listing'] as _ivghyawr.ListingEndpoint)
                  .createListing(
                    session,
                    token: params['token'],
                    listingType: params['listingType'],
                    title: params['title'],
                    description: params['description'],
                    categoryKey: params['categoryKey'],
                    condition: params['condition'],
                    quantity: params['quantity'],
                    unit: params['unit'],
                    pricingType: params['pricingType'],
                    priceInr: params['priceInr'],
                    locality: params['locality'],
                    city: params['city'],
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    pickupNotes: params['pickupNotes'],
                    tagsCsv: params['tagsCsv'],
                    specs: params['specs'],
                    photoStoragePaths: params['photoStoragePaths'],
                  ),
        ),
        'updateListingStatus': _is.MethodConnector(
          name: 'updateListingStatus',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'listingId': _is.ParameterDescription(
              name: 'listingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['listing'] as _ivghyawr.ListingEndpoint)
                  .updateListingStatus(
                    session,
                    token: params['token'],
                    listingId: params['listingId'],
                    status: params['status'],
                  ),
        ),
        'deleteListing': _is.MethodConnector(
          name: 'deleteListing',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'listingId': _is.ParameterDescription(
              name: 'listingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['listing'] as _ivghyawr.ListingEndpoint)
                  .deleteListing(
                    session,
                    token: params['token'],
                    listingId: params['listingId'],
                  ),
        ),
        'getMyListings': _is.MethodConnector(
          name: 'getMyListings',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['listing'] as _ivghyawr.ListingEndpoint)
                  .getMyListings(
                    session,
                    token: params['token'],
                  ),
        ),
        'getListingDetail': _is.MethodConnector(
          name: 'getListingDetail',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'listingId': _is.ParameterDescription(
              name: 'listingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userLat': _is.ParameterDescription(
              name: 'userLat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'userLng': _is.ParameterDescription(
              name: 'userLng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'referenceRequestId': _is.ParameterDescription(
              name: 'referenceRequestId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['listing'] as _ivghyawr.ListingEndpoint)
                  .getListingDetail(
                    session,
                    token: params['token'],
                    listingId: params['listingId'],
                    userLat: params['userLat'],
                    userLng: params['userLng'],
                    referenceRequestId: params['referenceRequestId'],
                  ),
        ),
        'searchListings': _is.MethodConnector(
          name: 'searchListings',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'categoryKey': _is.ParameterDescription(
              name: 'categoryKey',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'listingType': _is.ParameterDescription(
              name: 'listingType',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'pricingFilter': _is.ParameterDescription(
              name: 'pricingFilter',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'minPriceInr': _is.ParameterDescription(
              name: 'minPriceInr',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'maxPriceInr': _is.ParameterDescription(
              name: 'maxPriceInr',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'condition': _is.ParameterDescription(
              name: 'condition',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'maxDistanceKm': _is.ParameterDescription(
              name: 'maxDistanceKm',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'userLat': _is.ParameterDescription(
              name: 'userLat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'userLng': _is.ParameterDescription(
              name: 'userLng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'specFilters': _is.ParameterDescription(
              name: 'specFilters',
              type: _is.getType<Map<String, String>?>(),
              nullable: true,
            ),
            'referenceRequestId': _is.ParameterDescription(
              name: 'referenceRequestId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'hideIncompatible': _is.ParameterDescription(
              name: 'hideIncompatible',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'sortBy': _is.ParameterDescription(
              name: 'sortBy',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'page': _is.ParameterDescription(
              name: 'page',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['listing'] as _ivghyawr.ListingEndpoint)
                  .searchListings(
                    session,
                    token: params['token'],
                    query: params['query'],
                    categoryKey: params['categoryKey'],
                    listingType: params['listingType'],
                    pricingFilter: params['pricingFilter'],
                    minPriceInr: params['minPriceInr'],
                    maxPriceInr: params['maxPriceInr'],
                    condition: params['condition'],
                    maxDistanceKm: params['maxDistanceKm'],
                    userLat: params['userLat'],
                    userLng: params['userLng'],
                    specFilters: params['specFilters'],
                    referenceRequestId: params['referenceRequestId'],
                    hideIncompatible: params['hideIncompatible'],
                    sortBy: params['sortBy'],
                    page: params['page'],
                    pageSize: params['pageSize'],
                  ),
        ),
      },
    );
    connectors['trust'] = _is.EndpointConnector(
      name: 'trust',
      endpoint: endpoints['trust']!,
      methodConnectors: {
        'getProviderProfile': _is.MethodConnector(
          name: 'getProviderProfile',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trust'] as _iz12wmdk.TrustEndpoint)
                  .getProviderProfile(
                    session,
                    token: params['token'],
                    userId: params['userId'],
                  ),
        ),
        'submitReview': _is.MethodConnector(
          name: 'submitReview',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'connectionId': _is.ParameterDescription(
              name: 'connectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'rating': _is.ParameterDescription(
              name: 'rating',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'feedback': _is.ParameterDescription(
              name: 'feedback',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trust'] as _iz12wmdk.TrustEndpoint).submitReview(
                    session,
                    token: params['token'],
                    connectionId: params['connectionId'],
                    rating: params['rating'],
                    feedback: params['feedback'],
                  ),
        ),
        'reportEntity': _is.MethodConnector(
          name: 'reportEntity',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetUserId': _is.ParameterDescription(
              name: 'targetUserId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'targetListingId': _is.ParameterDescription(
              name: 'targetListingId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'details': _is.ParameterDescription(
              name: 'details',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trust'] as _iz12wmdk.TrustEndpoint).reportEntity(
                    session,
                    token: params['token'],
                    targetUserId: params['targetUserId'],
                    targetListingId: params['targetListingId'],
                    reason: params['reason'],
                    details: params['details'],
                  ),
        ),
        'blockUser': _is.MethodConnector(
          name: 'blockUser',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetUserId': _is.ParameterDescription(
              name: 'targetUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trust'] as _iz12wmdk.TrustEndpoint).blockUser(
                    session,
                    token: params['token'],
                    targetUserId: params['targetUserId'],
                  ),
        ),
        'unblockUser': _is.MethodConnector(
          name: 'unblockUser',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetUserId': _is.ParameterDescription(
              name: 'targetUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trust'] as _iz12wmdk.TrustEndpoint).unblockUser(
                    session,
                    token: params['token'],
                    targetUserId: params['targetUserId'],
                  ),
        ),
        'getBlockedUsers': _is.MethodConnector(
          name: 'getBlockedUsers',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trust'] as _iz12wmdk.TrustEndpoint)
                  .getBlockedUsers(
                    session,
                    token: params['token'],
                  ),
        ),
        'getModerationQueue': _is.MethodConnector(
          name: 'getModerationQueue',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trust'] as _iz12wmdk.TrustEndpoint)
                  .getModerationQueue(
                    session,
                    token: params['token'],
                  ),
        ),
        'resolveReport': _is.MethodConnector(
          name: 'resolveReport',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'action': _is.ParameterDescription(
              name: 'action',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'resolutionNote': _is.ParameterDescription(
              name: 'resolutionNote',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trust'] as _iz12wmdk.TrustEndpoint).resolveReport(
                    session,
                    token: params['token'],
                    reportId: params['reportId'],
                    action: params['action'],
                    resolutionNote: params['resolutionNote'],
                  ),
        ),
        'setIdentityVerified': _is.MethodConnector(
          name: 'setIdentityVerified',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetUserId': _is.ParameterDescription(
              name: 'targetUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'verified': _is.ParameterDescription(
              name: 'verified',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trust'] as _iz12wmdk.TrustEndpoint)
                  .setIdentityVerified(
                    session,
                    token: params['token'],
                    targetUserId: params['targetUserId'],
                    verified: params['verified'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
