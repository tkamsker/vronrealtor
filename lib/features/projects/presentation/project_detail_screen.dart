import 'package:flutter/material.dart';

class ProjectDetailScreen extends StatelessWidget {
  final String projectId;

  const ProjectDetailScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Project Details: $projectId')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Project Detail Screen'),
            Text('Details for Project ID: $projectId'),
            // TODO: Implement UI based on Vron_projectdetail.jpg
          ],
        ),
      ),
    );
  }
}
