import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/error/exceptions.dart';

abstract class GoalUpdateRemoteDataSource {
  /// Every row of the server's `feeling` table, in its order.
  Future<List<Map<String, dynamic>>> fetchFeelings();
}

@LazySingleton(as: GoalUpdateRemoteDataSource)
class GoalUpdateRemoteDataSourceImpl implements GoalUpdateRemoteDataSource {
  final SupabaseClient client;

  GoalUpdateRemoteDataSourceImpl(this.client);

  @override
  Future<List<Map<String, dynamic>>> fetchFeelings() async {
    try {
      return await client
          .from('feeling')
          .select()
          .order('sort_order', ascending: true)
          .order('id', ascending: true);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
