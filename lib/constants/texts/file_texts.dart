/// Text of files and pictures, in chat and in results.
class FileTexts {
  const FileTexts._();

  static String picture(int number, int count) => 'Picture $number of $count';
  static const loading = 'Loading the picture';
  static const broken = 'This picture cannot be shown.';
  static const savePdf = 'Save PDF';
  static const save = 'Save';
  static const saved = 'File saved.';
}
