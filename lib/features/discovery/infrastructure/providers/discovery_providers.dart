import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/database_provider.dart';
import '../../domain/repositories/i_scholarship_detail_repository.dart';
import '../../domain/repositories/i_scholarship_discovery_repository.dart';
import '../../domain/repositories/i_scholarship_repository.dart';
import '../../domain/repositories/i_user_scholarship_repository.dart';
import '../repositories/scholarship_detail_repository.dart';
import '../repositories/scholarship_discovery_repository.dart';
import '../repositories/scholarship_repository.dart';
import '../repositories/user_scholarship_repository.dart';

part 'discovery_providers.g.dart';

@Riverpod(keepAlive: true)
IScholarshipRepository scholarshipRepository(ScholarshipRepositoryRef ref) {
  return ScholarshipRepository(ref.read(appDatabaseProvider).scholarshipDao);
}

@Riverpod(keepAlive: true)
IScholarshipDetailRepository scholarshipDetailRepository(
    ScholarshipDetailRepositoryRef ref) {
  return ScholarshipDetailRepository(ref.read(appDatabaseProvider).scholarshipDao);
}

@Riverpod(keepAlive: true)
IUserScholarshipRepository userScholarshipRepository(
    UserScholarshipRepositoryRef ref) {
  return UserScholarshipRepository(ref.read(appDatabaseProvider).scholarshipDao);
}

@Riverpod(keepAlive: true)
IScholarshipDiscoveryRepository scholarshipDiscoveryRepository(
    ScholarshipDiscoveryRepositoryRef ref) {
  return ScholarshipDiscoveryRepository(
      ref.read(appDatabaseProvider).scholarshipDao);
}

