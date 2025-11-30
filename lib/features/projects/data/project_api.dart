// lib/features/projects/data/project_api.dart

class ProjectApi {
  static const String getProjectsQuery = r'''
    query GetProjects {
      projects {
        id
        name
        description
        status
      }
    }
  ''';
}
