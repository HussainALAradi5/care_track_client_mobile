import '../../l10n/texts.dart';

/// Text of files and pictures, in chat and in results.
class FileTexts {
  const FileTexts._();

  static String picture(int number, int count) => texts.filePicture(number, count);
  static String get loading => texts.fileLoading;
  static String get broken => texts.fileBroken;
  static String get savePdf => texts.fileSavePdf;
  static String get save => texts.fileSave;
  static String get saved => texts.fileSaved;
}
