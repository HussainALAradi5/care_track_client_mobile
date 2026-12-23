import '../../config/endpoints.dart';
import '../../models/chat/chat_message.dart';
import '../../models/diagnostics/test_order.dart';
import '../../models/diagnostics/test_result.dart';
import '../../models/files/stored_file.dart';
import '../chat/attachment_files.dart';

/// The route of one file of a test, by its id: staff and the patient each have their own.
typedef FilePath = String Function(String fileId);

FilePath staffFilePath(TestOrder order) =>
    (fileId) => Endpoints.testFile(order.hospitalId, order.id, fileId);

FilePath patientFilePath(TestOrder order) =>
    (fileId) => Endpoints.myTestFile(order.id, fileId);

List<StoredFile> filesOfMessage(ChatMessage message) => [
  for (final a in message.attachments)
    StoredFile(
      path: Endpoints.chatAttachmentDownload(message.conversationId, a.assetId),
      name: downloadName(a.assetId, a.contentType),
      contentType: a.contentType,
      status: a.status,
    ),
];

List<StoredFile> filesOfResult(TestResult result, FilePath pathOf) => [
  for (final f in result.files)
    StoredFile(
      path: pathOf(f.id),
      name: downloadName(f.id, f.contentType),
      contentType: f.contentType,
      status: f.status,
    ),
];
