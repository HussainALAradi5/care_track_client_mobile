/// Who answers for the data of an Organization.
class PrivacyContact {
  const PrivacyContact({required this.legalName, required this.address, required this.email, this.phoneNumber});

  final String legalName;
  final String address;
  final String email;
  final String? phoneNumber;

  /// Null until the Organization filled it in.
  static PrivacyContact? fromJson(Map<String, dynamic> json) => json['legalName'] == null
      ? null
      : PrivacyContact(
          legalName: json['legalName'] as String,
          address: json['address'] as String,
          email: json['email'] as String,
          phoneNumber: json['phoneNumber'] as String?,
        );
}
