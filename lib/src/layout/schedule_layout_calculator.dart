import 'dart:ui';
import '../models/scheduler_booking.dart';
import '../models/scheduler_resource.dart';
import '../models/scheduler_config.dart';
import '../models/scheduler_view_type.dart';
import 'layout_model.dart';
import 'booking_layout.dart';

/// Pure computation engine for calculating booking positions.
///
/// This class contains no Flutter widget dependencies and performs only
/// mathematical calculations to convert bookings and resources into
/// visual coordinates. This separation enables:
/// - Easy unit testing without widget framework
/// - Potential reuse in non-Flutter contexts
/// - Clear separation of concerns
///
/// The calculator takes bookings, resources, configuration, and an anchor date,
/// then returns a [LayoutModel] containing all booking positions as [Rect]s.
///
/// Example:
/// ```dart
/// final layoutModel = ScheduleLayoutCalculator.calculate(
///   bookings: myBookings,
///   resources: myResources,
///   config: SchedulerConfig(),
///   anchorDate: DateTime(2024, 1, 15), // Monday
/// );
///
/// // Use layoutModel for rendering
/// for (final bookingLayout in layoutModel.bookingLayouts) {
///   canvas.drawRect(bookingLayout.rect, paint);
/// }
/// ```
class ScheduleLayoutCalculator {
  /// Calculates the complete layout for all bookings.
  ///
  /// Returns a [LayoutModel] containing:
  /// - Positioned rectangles for each visible booking
  /// - Resource count
  /// - Total grid height
  ///
  /// Bookings outside the view range (based on [anchorDate] and view type)
  /// are filtered out and not included in the result.
  ///
  /// The [columnWidth] parameter specifies the width of each resource column.
  static LayoutModel calculate({
    required List<SchedulerBooking> bookings,
    required List<SchedulerResource> resources,
    required SchedulerConfig config,
    required DateTime anchorDate,
    double columnWidth = 120.0,
  }) {
    final resourceMap = _buildResourceMap(resources);
    final bookingLayouts = <BookingLayout>[];

    for (final booking in bookings) {
      final resourceIndex = resourceMap[booking.resourceId];
      if (resourceIndex == null) continue;

      final rect = _calculateBookingRect(
        booking: booking,
        resourceIndex: resourceIndex,
        resourceCount: resources.length,
        config: config,
        anchorDate: anchorDate,
        columnWidth: columnWidth,
      );

      if (rect != null) {
        bookingLayouts.add(BookingLayout(
          booking: booking,
          rect: rect,
          resourceIndex: resourceIndex,
        ));
      }
    }

    return LayoutModel(
      bookingLayouts: bookingLayouts,
      resourceCount: resources.length,
      totalHeight: config.totalHeight,
    );
  }

  /// Builds a map from resource ID to resource index.
  ///
  /// This enables O(1) lookup of resource positions when processing bookings.
  static Map<String, int> _buildResourceMap(List<SchedulerResource> resources) {
    return Map.fromEntries(
      resources.asMap().entries.map((e) => MapEntry(e.value.id, e.key)),
    );
  }

  /// Calculates the rectangle for a single booking.
  ///
  /// Returns null if the booking is outside the visible range.
  ///
  /// The calculation involves:
  /// 1. Determining which day column the booking belongs to (0-6 for week view)
  /// 2. Converting start/end times to vertical pixel coordinates
  /// 3. Calculating horizontal position based on day and resource
  /// 4. Applying padding from config
  static Rect? _calculateBookingRect({
    required SchedulerBooking booking,
    required int resourceIndex,
    required int resourceCount,
    required SchedulerConfig config,
    required DateTime anchorDate,
    required double columnWidth,
  }) {
    // Calculate day offset from anchor date
    final dayOffset = _calculateDayOffset(booking.start, anchorDate, config.viewType);

    // Check if booking is within view range
    final daysInView = config.viewType == SchedulerViewType.day ? 1 : 7;
    if (dayOffset < 0 || dayOffset >= daysInView) {
      return null;
    }

    // Calculate vertical position based on time
    final startMinutes = booking.start.hour * 60 + booking.start.minute;
    final endMinutes = booking.end.hour * 60 + booking.end.minute;
    final configStartMinutes = config.startHour * 60;
    final configEndMinutes = config.endHour * 60;

    // Check if booking is within configured time range
    if (endMinutes <= configStartMinutes || startMinutes >= configEndMinutes) {
      return null;
    }

    // Clamp to visible range
    final clampedStartMinutes = startMinutes.clamp(configStartMinutes, configEndMinutes);
    final clampedEndMinutes = endMinutes.clamp(configStartMinutes, configEndMinutes);

    // Convert minutes to pixel coordinates
    final minutesPerSlot = config.slotDuration.inMinutes;
    final top = ((clampedStartMinutes - configStartMinutes) / minutesPerSlot) * config.rowHeight;
    final bottom = ((clampedEndMinutes - configStartMinutes) / minutesPerSlot) * config.rowHeight;

    // Calculate horizontal position
    // For week view: each day has all resources side by side
    // Column index = (dayOffset * resourceCount) + resourceIndex
    final columnIndex = (dayOffset * resourceCount) + resourceIndex;
    final left = columnIndex * columnWidth;
    final right = left + columnWidth;

    // Apply padding
    return Rect.fromLTRB(
      left + config.bookingPadding,
      top + config.bookingPadding,
      right - config.bookingPadding,
      bottom - config.bookingPadding,
    );
  }

  /// Calculates the day offset from the anchor date.
  ///
  /// For week view: returns 0-6 (Monday to Sunday)
  /// For day view: returns 0 if same day, otherwise negative or positive
  static int _calculateDayOffset(
    DateTime bookingDate,
    DateTime anchorDate,
    SchedulerViewType viewType,
  ) {
    // Normalize both dates to midnight for accurate day comparison
    final normalizedBooking = DateTime(
      bookingDate.year,
      bookingDate.month,
      bookingDate.day,
    );
    final normalizedAnchor = DateTime(
      anchorDate.year,
      anchorDate.month,
      anchorDate.day,
    );

    return normalizedBooking.difference(normalizedAnchor).inDays;
  }
}
