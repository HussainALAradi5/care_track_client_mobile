/// The privacy notice in one language.
class PrivacyNoticeText {
  const PrivacyNoticeText({required this.title, required this.sections});

  final String title;
  final List<({String title, String text})> sections;

  factory PrivacyNoticeText.fromJson(Map<String, dynamic> json) => PrivacyNoticeText(
    title: json['title'] as String,
    sections: [
      for (final section in (json['sections'] as List).cast<Map<String, dynamic>>())
        (title: section['title'] as String, text: section['text'] as String),
    ],
  );
}
