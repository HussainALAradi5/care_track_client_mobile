import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../models/files/stored_file.dart';
import '../api/api_client.dart';

/// Reads the bytes of files the server keeps.
class StoredFileService {
  StoredFileService(this._api);

  final ApiClient _api;

  /// [path] is a [StoredFile]'s; [stop] ends the download early.
  Future<Uint8List> open(String path, {CancelToken? stop}) => _api.getBytes(path, stop: stop);
}
