import '../../config/endpoints.dart';
import '../../constants/permission_codes.dart';
import '../../dtos/care/create_booking_request.dart';
import '../../dtos/care/move_visit_request.dart';
import '../../dtos/common/page_request.dart';
import '../../dtos/common/versioned_reason_request.dart';
import '../../models/care/appointment.dart';
import '../../models/care/bookable_doctor.dart';
import '../../models/care/booking.dart';
import '../../models/care/booking_options.dart';
import '../../models/care/free_times.dart';
import '../../models/care/move_request.dart';
import '../../models/common/page_result.dart';
import '../api/api_client.dart';

class BookingService {
  BookingService(this._api);

  final ApiClient _api;

  /// The price, the coming days and the open times at a hospital the patient has joined.
  Future<BookingOptions> options(String hospitalId) async =>
      BookingOptions.fromJson(await _api.get(Endpoints.bookingOptions(hospitalId)));

  /// When the doctor can be booked; the time of the visit being moved counts as free.
  Future<FreeTimes> freeTimes(String hospitalId, String doctorId, {String? movedId}) async => FreeTimes.fromJson(
    await _api.get(Endpoints.freeTimes(hospitalId, doctorId), query: {'movedAppointmentId': ?movedId}),
  );

  /// The hospital's doctors, the patient's own first.
  Future<PageResult<BookableDoctor>> doctors(String hospitalId, PageRequest request, String search) async =>
      PageResult.fromJson(
        await _api.get(
          Endpoints.bookableDoctors(hospitalId),
          query: {...request.toQuery(), if (search.isNotEmpty) 'q': search},
        ),
        BookableDoctor.fromJson,
      );

  Future<PageResult<Booking>> mine(String hospitalId, PageRequest request) async =>
      PageResult.fromJson(await _api.get(Endpoints.myBookings(hospitalId), query: request.toQuery()), Booking.fromJson);

  Future<Booking> create(String hospitalId, CreateBookingRequest request) async =>
      Booking.fromJson(await _api.post(Endpoints.createBooking(hospitalId), body: request.toJson()));

  /// Patient withdraws a request that is still waiting for a decision.
  Future<void> cancel(Booking booking) => _withdraw(booking.hospitalId, booking.id, booking.version);

  /// Asks for another time for a visit, which stays until the hospital confirms.
  Future<Booking> move(Appointment visit, MoveVisitRequest request) async =>
      Booking.fromJson(await _api.post(Endpoints.moveAppointment(visit.hospitalId, visit.id), body: request.toJson()));

  /// Withdraws the open request for another time; the visit stays as it is.
  Future<void> withdrawMove(Appointment visit, MoveRequest move) =>
      _withdraw(visit.hospitalId, move.bookingId, move.version);

  Future<void> _withdraw(String hospitalId, String bookingId, int version) =>
      _api.post(Endpoints.cancelBooking(hospitalId, bookingId), query: {'expectedVersion': version});

  /// Staff: the hospital's requests (the queue asks for `status=REQUESTED`, oldest first).
  Future<PageResult<Booking>> list(String hospitalId, PageRequest request) async => PageResult.fromJson(
    await _api.get(Endpoints.hospitalBookings(hospitalId), query: request.toQuery()),
    Booking.fromJson,
  );

  /// Confirms into an appointment. A retried tap on the same version sends the same key, so it never books
  /// twice: the server answers with the appointment it already made.
  Future<void> confirm(Booking booking) => _api.post(
    Endpoints.confirmBooking(booking.hospitalId, booking.id),
    query: {'expectedVersion': booking.version},
    headers: {PermissionCodes.idempotencyHeader: 'confirm-${booking.id}-v${booking.version}'},
  );

  Future<Booking> reject(Booking booking, String reason) async => Booking.fromJson(
    await _api.post(
      Endpoints.rejectBooking(booking.hospitalId, booking.id),
      body: VersionedReasonRequest(expectedVersion: booking.version, reason: reason).toJson(),
    ),
  );
}
