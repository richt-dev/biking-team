import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../domain/activity.dart';
import 'feed_providers.dart';
import '../../../core/routing/app_router.dart';

class FeedScreen extends ConsumerWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feedAsync = ref.watch(feedActivitiesProvider);
    final router = ref.watch(routerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Feed Kedunglo'),
      ),
      body: feedAsync.when(
        data: (activities) => ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: activities.length,
          separatorBuilder: (context, index) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final act = activities[index];
            return _ActivityCard(
              activity: act,
              onTap: () {
                router.go('/activities/${act.id}');
              },
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final Activity activity;
  final VoidCallback onTap;

  const _ActivityCard({
    required this.activity,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final timeFmt = DateFormat('dd MMM, HH:mm');
    final started = timeFmt.format(activity.startedAt);

    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                activity.userName,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 4),
              Text(
                '$started • ${activity.duration.inMinutes} menit',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${activity.distanceKm.toStringAsFixed(1)} km • '
                '${activity.avgSpeed.toStringAsFixed(1)} km/j',
                style: const TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
