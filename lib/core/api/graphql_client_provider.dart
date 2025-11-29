import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:vrone_realtor/features/auth/data/auth_model.dart';
import 'package:vrone_realtor/features/auth/domain/auth_notifier.dart';

const String _graphqlEndpoint = 'https://api.vron.stage.motorenflug.at/graphql';

final graphqlClientProvider = Provider<GraphQLClient>((ref) {
  final authState = ref.watch(authNotifierProvider);

  // HttpLink for queries and mutations with base headers
  final HttpLink httpLink = HttpLink(
    _graphqlEndpoint,
    defaultHeaders: {
      'X-VRon-Platform': 'merchants', // Add static header here
    },
  );

  final AuthLink authLink = AuthLink(
    getToken: () async {
      if (authState.status == AuthStatus.authenticated &&
          authState.authToken != null) {
        final authCode = AuthToken.toBase64(authState.authToken!);
        return 'Bearer $authCode';
      }
      return null;
    },
  );

  final Link link = Link.from([
    authLink, // AuthLink comes first to add Authorization header
    httpLink, // HttpLink with defaultHeaders
  ]);

  return GraphQLClient(cache: GraphQLCache(), link: link);
});
