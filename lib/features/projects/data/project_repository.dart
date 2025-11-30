import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:vrone_realtor/features/projects/data/project_api.dart';
import 'package:vrone_realtor/features/projects/data/project_model.dart';

class ProjectRepository {
  final GraphQLClient _client;

  ProjectRepository({required GraphQLClient client}) : _client = client;

  Future<List<Project>> getProjects() async {
    final QueryOptions options = QueryOptions(
      document: gql(ProjectApi.getProjectsQuery),
    );

    final QueryResult result = await _client.query(options);

    if (result.hasException) {
      throw result.exception!;
    }

    final List<dynamic>? projectsJson = result.data?['projects'];

    if (projectsJson == null) {
      return [];
    }

    return projectsJson.map((json) => Project.fromJson(json)).toList();
  }
}
