/// One alert the phone will show. Its words can appear on a locked screen, so they name nobody.
class PhoneAlert {
  const PhoneAlert({
    required this.id,
    required this.title,
    required this.body,
    required this.showAt,
    required this.isQuiet,
    required this.payload,
  });

  final int id;
  final String title;
  final String body;
  final DateTime showAt;

  /// In the person's quiet hours: without a sound.
  final bool isQuiet;

  /// What the app gets back when it is tapped.
  final String payload;
}
