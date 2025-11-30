import 'package:vrone_realtor/features/projects/data/project_model.dart';
import 'package:vrone_realtor/features/projects/domain/project_notifier.dart';
import 'package:vrone_realtor/features/projects/data/project_repository.dart';

// A fake repository for ProjectRepository, to satisfy the ProjectListNotifier dependency.
class FakeProjectRepository implements ProjectRepository {
  final List<Project> _projectsToReturn;

  FakeProjectRepository({List<Project>? projects})
    : _projectsToReturn = projects ?? [];

  @override
  Future<List<Project>> getProjects() async {
    return Future.value(_projectsToReturn);
  }
}

// A mock ProjectListNotifier that allows us to set the state directly in tests.
class MockProjectListNotifier extends ProjectListNotifier {
  // Pass a FakeProjectRepository to the super constructor.
  // The super constructor calls _fetchProjects, which will use the fake repo.
  // Then immediately set the desired initial state.
  MockProjectListNotifier(ProjectListState initialState)
    : super(FakeProjectRepository()) {
    state = initialState; // Overwrite the state set by super()
  }

  @override
  Future<void> refreshProjects() async {
    return; // Do nothing in the mock
  }

  // Allow tests to directly set the state
  void setState(ProjectListState newState) {
    state = newState;
  }
}
