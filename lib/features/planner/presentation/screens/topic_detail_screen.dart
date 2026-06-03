import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/custom_card.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/models/topic_model.dart';

class TopicDetailScreen extends StatelessWidget {
  final TopicModel topic;

  const TopicDetailScreen({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBarTitle: Text(topic.title),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSizes.p16),
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Description',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: AppSizes.p8),
                  Text(
                    topic.description.isEmpty 
                      ? 'No description available for this topic.' 
                      : topic.description,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.p24),
            Text(
              'Learning Resources',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppSizes.p16),
            if (topic.resources.isEmpty)
              const Center(child: Text('No resources linked yet.'))
            else
              ...topic.resources.map((resource) => Card(
                    margin: const EdgeInsets.only(bottom: AppSizes.p12),
                    child: ListTile(
                      leading: const Icon(Icons.link, color: AppColors.secondary),
                      title: Text(resource.title),
                      subtitle: Text(resource.url, maxLines: 1, overflow: TextOverflow.ellipsis),
                      trailing: const Icon(Icons.open_in_new, size: 20),
                      onTap: () {
                        // In a real app, use url_launcher here
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Opening: ${resource.url}')),
                        );
                      },
                    ),
                  )),
            const SizedBox(height: AppSizes.p32),
          ],
        ),
      ),
    );
  }
}
