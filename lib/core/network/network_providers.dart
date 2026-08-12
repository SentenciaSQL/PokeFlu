import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import 'dio_client.dart';

final dioClientProvider = Provider<DioClient>((ref) => DioClient());

final connectivityProvider = StreamProvider<List<ConnectivityResult>>((ref) {
  return Connectivity().onConnectivityChanged;
});

final isOnlineProvider = Provider<bool>((ref) {
  final connectivity = ref.watch(connectivityProvider);
  return connectivity.maybeWhen(
    data: (results) =>
        results.isNotEmpty && !results.every((r) => r == ConnectivityResult.none),
    orElse: () => true,
  );
});
