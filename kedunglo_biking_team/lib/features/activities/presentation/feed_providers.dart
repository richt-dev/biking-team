import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_activity_repository.dart';
import '../domain/activity.dart';

final activityRepositoryProvider = Provider<MockActivityRepository>((ref) {
  return MockActivityRepository();
});

final feedActivitiesProvider = FutureProvider<List<Activity>>((ref) {
  final repo = ref.watch(activityRepositoryProvider);
  return repo.getFeed();
});
