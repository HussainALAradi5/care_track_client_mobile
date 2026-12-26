/// Whether a time can be booked, and why not when it is the patient's own.
enum SlotState {
  free,
  myVisit,
  myRequest,

  /// Where the visit being moved is now.
  current,
  unavailable,
}
