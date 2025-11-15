import 'dart:io';

import 'package:fruit_dashboard/constants.dart';
import 'package:fruit_dashboard/core/services/storage_service.dart';
import 'package:fruit_dashboard/core/utils/backend_endpoint.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path/path.dart' as b;

class SupbabaseStorageService implements StorageService {
  static late Supabase _supabase;

  static createBuckets(String bucktName) async {
    var bucket = await _supabase.client.storage.listBuckets();
    bool isBucketExits = false;

    for (var buck in bucket) {
      if (buck.id == bucktName) {
        isBucketExits = true;
        break;
      }
    }
    if (!isBucketExits) {
      await _supabase.client.storage.createBucket(bucktName);
    }
  }

  static initSupabase() async {
    _supabase = await Supabase.initialize(
      url: kSupabaseUrl,
      anonKey: kSupabaseKey,
    );
  }

  @override
  Future<String> uploadFile(File file, String path) {
    String fileName = b.basename(file.path);
    String extensionNamemn = b.basename(file.path);
    var result = _supabase.client.storage
        .from(BackendEndpoint.fuitImagesSupabase)
        .upload('$path/$fileName.$extensionNamemn', file);

    final String publicUrl = _supabase.client.storage
        .from(BackendEndpoint.fuitImagesSupabase)
        .getPublicUrl('$path/$fileName.$extensionNamemn');
    return result;
  }
}
