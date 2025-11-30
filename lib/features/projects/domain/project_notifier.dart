import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vrone_realtor/core/api/graphql_client_provider.dart';
import 'package:vrone_realtor/features/projects/data/project_model.dart';
import 'package:vrone_realtor/features/projects/data/project_repository.dart';

// Project list state
class ProjectListState {
  final AsyncValue<List<Project>> projects;

  ProjectListState({required this.projects});

  ProjectListState copyWith({AsyncValue<List<Project>>? projects}) {
    return ProjectListState(projects: projects ?? this.projects);
  }
}

// Project list notifier
class ProjectListNotifier extends StateNotifier<ProjectListState> {
  final ProjectRepository _repository;

  ProjectListNotifier(this._repository)
    : super(ProjectListState(projects: const AsyncValue.loading())) {
    _fetchProjects();
  }

  Future<void> _fetchProjects() async {
    try {
      state = state.copyWith(projects: const AsyncValue.loading());
      final projects = await _repository.getProjects();
      state = state.copyWith(projects: AsyncValue.data(projects));
    } catch (e, st) {
      state = state.copyWith(projects: AsyncValue.error(e, st));
    }
  }

  // Refetch method for pull-to-refresh
  Future<void> refreshProjects() => _fetchProjects();
}

// Providers
final projectRepositoryProvider = Provider<ProjectRepository>((ref) {
  final client = ref.watch(graphqlClientProvider);
  return ProjectRepository(client: client);
});

final projectListNotifierProvider =
    StateNotifierProvider<ProjectListNotifier, ProjectListState>((ref) {
      final repository = ref.watch(projectRepositoryProvider);
      return ProjectListNotifier(repository);
    });
