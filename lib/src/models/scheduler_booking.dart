/// A single scheduled booking entry for the scheduler.
///
/// Represents a time-based booking associated with a specific resource.
/// Each booking has a unique identifier, time range, and optional metadata
/// for custom properties.
///
/// Example:
/// ```dart
/// final booking = SchedulerBooking(
///   id: 'booking-1',
///   resourceId: 'room-a',
///   start: DateTime(2024, 1, 15, 9, 0),
///   end: DateTime(2024, 1, 15, 10, 30),
///   metadata: {'title': 'Team Meeting', 'color': '#FF5733'},
/// );
/// ```
class SchedulerBooking {
  /// Unique identifier for this booking
  final String id;

  /// ID of the resource this booking is associated with
  final String resourceId;

  /// Start date and time of the booking
  final DateTime start;

  /// End date and time of the booking
  final DateTime end;

  /// Optional metadata for custom properties (e.g., title, color, attendees)
  final Map<String, dynamic>? metadata;

  /// Creates a new [SchedulerBooking] instance.
  ///
  /// All parameters except [metadata] are required.
  const SchedulerBooking({
    required this.id,
    required this.resourceId,
    required this.start,
    required this.end,
    this.metadata,
  });

  /// Returns the duration of this booking.
  ///
  /// Calculated as the difference between [end] and [start].
  Duration get duration => end.difference(start);

  /// Checks if this booking overlaps with another booking.
  ///
  /// Two bookings overlap if one starts before the other ends.
  ///
  /// Example:
  /// ```dart
  /// final booking1 = SchedulerBooking(
  ///   id: '1',
  ///   resourceId: 'room-a',
  ///   start: DateTime(2024, 1, 15, 9, 0),
  ///   end: DateTime(2024, 1, 15, 10, 0),
  /// );
  ///
  /// final booking2 = SchedulerBooking(
  ///   id: '2',
  ///   resourceId: 'room-a',
  ///   start: DateTime(2024, 1, 15, 9, 30),
  ///   end: DateTime(2024, 1, 15, 11, 0),
  /// );
  ///
  /// print(booking1.overlaps(booking2)); // true
  /// ```
  bool overlaps(SchedulerBooking other) {
    return start.isBefore(other.end) && end.isAfter(other.start);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SchedulerBooking &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          resourceId == other.resourceId &&
          start == other.start &&
          end == other.end;

  @override
  int get hashCode =>
      id.hashCode ^
      resourceId.hashCode ^
      start.hashCode ^
      end.hashCode;

  @override
  String toString() {
    return 'SchedulerBooking(id: $id, resourceId: $resourceId, start: $start, end: $end)';
  }
}
