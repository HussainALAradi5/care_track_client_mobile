class HomeTexts {
  const HomeTexts._();

  static String greeting(String name) => name.isEmpty ? 'Hello' : 'Hello, $name';
  static const subtitle = 'Here is where things stand today.';
  static const openRequests = 'Waiting';
  static const upcoming = 'Upcoming';
  static const completed = 'Completed';
  static const nextVisit = 'Next visit';
  static const noNextVisit = 'No visit booked';
  static const noNextVisitHint = 'Request a time with the care team and it will appear here once confirmed.';
  static const journey = 'Visit journey';
}
