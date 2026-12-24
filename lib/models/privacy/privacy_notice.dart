import 'privacy_contact.dart';
import 'privacy_notice_text.dart';

/// Server PrivacyNoticeDto: one of the person's Organizations, and its hospitals where they are a patient.
class PrivacyNotice {
  const PrivacyNotice({
    required this.organizationId,
    required this.organizationName,
    required this.hospitals,
    required this.contact,
    required this.version,
    required this.english,
    required this.arabic,
  });

  final String organizationId;
  final String organizationName;
  final List<({String id, String name})> hospitals;
  final PrivacyContact? contact;
  final int version;
  final PrivacyNoticeText english;
  final PrivacyNoticeText arabic;

  factory PrivacyNotice.fromJson(Map<String, dynamic> json) {
    final notice = json['notice'] as Map<String, dynamic>;
    return PrivacyNotice(
      organizationId: json['organizationId'] as String,
      organizationName: json['organizationName'] as String,
      hospitals: [
        for (final hospital in (json['hospitals'] as List).cast<Map<String, dynamic>>())
          (id: hospital['id'] as String, name: hospital['name'] as String),
      ],
      contact: PrivacyContact.fromJson(json['contact'] as Map<String, dynamic>),
      version: (notice['version'] as num).toInt(),
      english: PrivacyNoticeText.fromJson(notice['english'] as Map<String, dynamic>),
      arabic: PrivacyNoticeText.fromJson(notice['arabic'] as Map<String, dynamic>),
    );
  }
}
