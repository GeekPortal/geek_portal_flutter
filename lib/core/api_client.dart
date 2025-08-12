import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:dio_cache_interceptor_hive_store/dio_cache_interceptor_hive_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

final apiClientProvider = FutureProvider<Dio>((ref) async {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.geekportal.org',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      headers: {
        HttpHeaders.acceptHeader: 'application/json',
        HttpHeaders.contentTypeHeader: 'application/json',
      },
    ),
  );

  final dir = await getApplicationSupportDirectory();
  final cacheStore = HiveCacheStore(dir.path, hiveBoxName: 'http_cache');
  dio.interceptors.add(
    DioCacheInterceptor(
      options: CacheOptions(
        store: cacheStore,
        priority: CachePriority.high,
        policy: CachePolicy.refreshForceCache,
        maxStale: const Duration(days: 7),
        hitCacheOnErrorExcept: [401, 403],
      ),
    ),
  );

  return dio;
});
