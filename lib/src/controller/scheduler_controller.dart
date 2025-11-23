import 'package:flutter/foundation.dart';
import '../models/scheduler_booking.dart';
import '../models/scheduler_resource.dart';

/// Controller for managing scheduler state and data.
///
/// Extends [ChangeNotifier] to provide reactive updates when bookings,
/// resources, or the anchor date change. Widgets listening to this controller
/// will rebuild automatically when state changes.
///
/// The controller maintains:
/// - A list of bookings to display
/// - A list of resources (columns in the scheduler)
/// - An anchor date (typically Monday of the current week)
///
/// Example:
/// ```dart
/// final controller = SchedulerController(
///   bookings: [
///     SchedulerBooking(
///       id: '1',
///       resourceId: 'room-a',
///       start: DateTime(2024, 1, 15, 9, 0),
///       end: DateTime(2024, 1, 15, 10, 0),
///     ),
///   ],
///   resources: [
///     SchedulerResource(id: 'room-a', label: 'Room A'),
///   ],
///   anchorDate: DateTime(2024, 1, 15), // Monday
/// );
///
/// // Listen to changes
/// controller.addListener(() {
///   print('Controller updated');
/// });
///
/// // Add a booking
/// controller.addBooking(newBooking);
/// ```
class SchedulerController extends ChangeNotifier {
  List<SchedulerBooking> _bookings;
  List<SchedulerResource> _resources;
  DateTime _anchorDate;

  /// Creates a new [SchedulerController] with initial data.
  ///
  /// The [anchorDate] is automatically normalized to Monday if it's not already.
  SchedulerController({
    required List<SchedulerBooking> bookings,
    required List<SchedulerResource> resources,
    required DateTime anchorDate,
  })  : _bookings = bookings,
        _resources = resources,
        _anchorDate = _normalizeToMonday(anchorDate);

  /// Returns an unmodifiable list of bookings.
  ///
  /// External code cannot modify the list directly. Use [addBooking],
  /// [removeBooking], or [updateBookings] to make changes.
  List<SchedulerBooking> get bookings => List.unmodifiable(_bookings);

  /// Returns an unmodifiable list of resources.
  ///
  /// External code cannot modify the list directly.
  List<SchedulerResource> get resources => List.unmodifiable(_resources);

  /// Returns the current anchor date (typically Monday of the displayed week).
  DateTime get anchorDate => _anchorDate;

  /// Changes the displayed week to the week containing [weekStart].
  ///
  /// The date is automatically normalized to Monday. This is useful for
  /// implementing "Previous Week" and "Next Week" navigation.
  ///
  /// Example:
  /// ```dart
  /// // Go to next week
  /// controller.setWeek(controller.anchorDate.add(Duration(days: 7)));
  ///
  /// // Go to previous week
  /// controller.setWeek(controller.anchorDate.subtract(Duration(days: 7)));
  /// ```
  ///
  /// Notifies listeners after updating.
  void setWeek(DateTime weekStart) {
    _anchorDate = _normalizeToMonday(weekStart);
    notifyListeners();
  }

  /// Adds a new booking to the scheduler.
  ///
  /// The booking is validated before being added. If validation fails,
  /// the booking is not added and a debug message is printed.
  ///
  /// Notifies listeners after adding.
  void addBooking(SchedulerBooking booking) {
    if (!_validateBooking(booking)) {
      debugPrint('Invalid booking: ${booking.id}');
      return;
    }
    _bookings = [..._bookings, booking];
    notifyListeners();
  }

  /// Removes a booking by its ID.
  ///
  /// If no booking with the given ID exists, this method does nothing.
  ///
  /// Notifies listeners after removing.
  void removeBooking(String bookingId) {
    _bookings = _bookings.where((b) => b.id != bookingId).toList();
    notifyListeners();
  }

  /// Replaces all bookings with a new list.
  ///
  /// This is useful for bulk updates or refreshing data from a backend.
  ///
  /// Notifies listeners after updating.
  void updateBookings(List<SchedulerBooking> bookings) {
    _bookings = bookings;
    notifyListeners();
  }

  /// Normalizes a date to the Monday of its week.
  ///
  /// If the date is already Monday, returns it unchanged.
  /// Otherwise, subtracts days to get to Monday (weekday 1).
  static DateTime _normalizeToMonday(DateTime date) {
    // DateTime.weekday: Monday = 1, Sunday = 7
    final daysFromMonday = date.weekday - 1;
    return DateTime(date.year, date.month, date.day)
        .subtract(Duration(days: daysFromMonday));
  }

  /// Validates a booking before adding it.
  ///
  /// Returns false if:
  /// - End time is before or equal to start time
  /// - Resource ID doesn't exist in the resources list
  bool _validateBooking(SchedulerBooking booking) {
    // Check time range
    if (booking.end.isBefore(booking.start) ||
        booking.end.isAtSameMomentAs(booking.start)) {
      return false;
    }

    // Check resource exists
    if (!_resources.any((r) => r.id == booking.resourceId)) {
      return false;
    }

    return true;
  }

  @override
  void dispose() {
    super.dispose();
  }
}
