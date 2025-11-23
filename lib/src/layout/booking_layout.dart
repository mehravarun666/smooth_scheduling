import 'dart:ui';
import '../models/scheduler_booking.dart';

/// Represents the visual layout information for a single booking.
///
/// Contains the booking data along with its calculated position and size
/// in the scheduler grid. This is the output of the layout calculation engine.
///
/// The [rect] defines where the booking should be drawn on the canvas,
/// and [resourceIndex] indicates which resource column it belongs to.
class BookingLayout {
  /// The booking data
  final SchedulerBooking booking;

  /// The calculated rectangle for rendering this booking
  ///
  /// Coordinates are in logical pixels relative to the scheduler grid.
  final Rect rect;

  /// The index of the resource this booking belongs to (0-based)
  ///
  /// Used for determining the horizontal column position.
  final int resourceIndex;

  /// Creates a new [BookingLayout] instance.
  const BookingLayout({
    required this.booking,
    required this.rect,
    required this.resourceIndex,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookingLayout &&
          runtimeType == other.runtimeType &&
          booking == other.booking &&
          rect == other.rect &&
          resourceIndex == other.resourceIndex;

  @override
  int get hashCode =>
      booking.hashCode ^ rect.hashCode ^ resourceIndex.hashCode;

  @override
  String toString() {
    return 'BookingLayout(booking: ${booking.id}, rect: $rect, resourceIndex: $resourceIndex)';
  }
}
