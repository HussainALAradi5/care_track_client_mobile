/// One file in the composer: uploading ([progress] 0 to 1), ready ([assetId] set) or failed, with why in [error].
class ChatUpload {
  const ChatUpload({required this.id, required this.name, this.progress = 0, this.assetId, this.error});

  final String id;
  final String name;
  final double progress;
  final String? assetId;
  final Object? error;

  bool get failed => error != null;
  bool get isBusy => assetId == null && !failed;

  /// Everything was sent; the server checks the file before it answers.
  bool get isChecking => isBusy && progress >= 1;
}
