import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vrone_realtor/features/projects/data/project_model.dart';
import 'package:vrone_realtor/features/projects/domain/project_notifier.dart';
import 'package:vrone_realtor/features/projects/presentation/project_list_screen.dart';
import 'mock_project_notifier.dart';

void main() {
  group('ProjectListScreen', () {
    testWidgets('shows loading indicator when projects are loading', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            projectListNotifierProvider.overrideWith(
              (ref) => MockProjectListNotifier(
                ProjectListState(projects: const AsyncValue.loading()),
              ),
            ),
          ],
          child: const MaterialApp(home: ProjectListScreen()),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows error message when projects fail to load', (
      WidgetTester tester,
    ) async {
      final Exception error = Exception('Failed to fetch projects');
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            projectListNotifierProvider.overrideWith(
              (ref) => MockProjectListNotifier(
                ProjectListState(
                  projects: AsyncValue.error(error, StackTrace.empty),
                ),
              ),
            ),
          ],
          child: const MaterialApp(home: ProjectListScreen()),
        ),
      );

      expect(
        find.text('Error: Exception: Failed to fetch projects'),
        findsOneWidget,
      );
    });

    testWidgets('shows "No projects found" when project list is empty', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            projectListNotifierProvider.overrideWith(
              (ref) => MockProjectListNotifier(
                ProjectListState(projects: AsyncValue.data(const [])),
              ),
            ),
          ],
          child: const MaterialApp(home: ProjectListScreen()),
        ),
      );

      expect(find.text('No projects found.'), findsOneWidget);
    });

    testWidgets('shows list of projects when projects are available', (
      WidgetTester tester,
    ) async {
      final projects = [
        Project(
          id: '1',
          name: 'Project Alpha',
          description: 'Description 1',
          status: 'Active',
        ),
        Project(
          id: '2',
          name: 'Project Beta',
          description: 'Description 2',
          status: 'Inactive',
        ),
      ];

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            projectListNotifierProvider.overrideWith(
              (ref) => MockProjectListNotifier(
                ProjectListState(projects: AsyncValue.data(projects)),
              ),
            ),
          ],
          child: const MaterialApp(home: ProjectListScreen()),
        ),
      );

      expect(find.text('Project Alpha'), findsOneWidget);
      expect(find.text('Description 1'), findsOneWidget);
      expect(find.text('Project Beta'), findsOneWidget);
      expect(find.text('Description 2'), findsOneWidget);
      expect(find.byType(Card), findsNWidgets(projects.length));
    });
  });
}
