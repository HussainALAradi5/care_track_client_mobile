import 'package:flutter/widgets.dart';

/// Icons with an arrow along the text that Flutter doesn't turn around by itself in Arabic.
abstract final class DirectionIcons {
  /// `Icons.login_rounded`
  static const signIn = IconData(0xf88a, fontFamily: 'MaterialIcons', matchTextDirection: true);

  /// `Icons.logout_rounded`
  static const signOut = IconData(0xf88b, fontFamily: 'MaterialIcons', matchTextDirection: true);
}
