import 'scheduler_view_type.dart';

/// Configuration options for the scheduler widget.
///
/// Provides comprehensive control over the scheduler's appearance and behavior.
/// All properties have sensible defaults, allowing zero-config usage while
/// supporting full customization.
///
/// Example with defaults:
/// ```dart
/// final config = SchedulerConfig();
/// ```
///
/// Example with custom values:
/// ```dart
/// final config = SchedulerConfig(
///   viewType: SchedulerViewType.day,
///   startHour: 6,
///   endHour: 22,
///   slotDuration: Duration(minutes: 15),
///   rowHeight: 80.0,
/// );
/// ```
class SchedulerConfig {
  /// The display mode for the scheduler (day or week view)
  final SchedulerViewType viewType;

  /// Starting hour for the time axis (0-23)
  ///
  /// Defaults to 8 (8:00 AM)
  final int startHour;

  /// Ending hour for the time axis (0-23)
  ///
  /// Defaults to 20 (8:00 PM). Must be greater than [startHour].
  final int endHour;

  /// Duration of each time slot
  ///
  /// Determines the granularity of the time grid.
  /// Defaults to 30 minutes.
  final Duration slotDuration;

  /// Height in pixels for each time slot row
  ///
  /// Defaults to 64.0 pixels.
  final double rowHeight;

  /// Width in pixels for the time label column on the left
  ///
  /// Defaults to 60.0 pixels.
  final double timeLabelWidth;

  /// Height in pixels for the resource header row at the top
  ///
  /// Defaults to 48.0 pixels.
  final double resourceLabelHeight;

  /// Padding in pixels around each booking rectangle
  ///
  /// Creates visual separation between bookings and grid lines.
  /// Defaults to 2.0 pixels.
  final double bookingPadding;

  /// Width in pixels for grid lines
  ///
  /// Defaults to 1.0 pixel.
  final double gridLineWidth;

  /// Creates a new [SchedulerConfig] with the specified options.
  ///
  /// All parameters are optional and have sensible defaults.
  const SchedulerConfig({
    this.viewType = SchedulerViewType.week,
    this.startHour = 8,
    this.endHour = 20,
    this.slotDuration = const Duration(minutes: 30),
    this.rowHeight = 64.0,
    this.timeLabelWidth = 60.0,
    this.resourceLabelHeight = 48.0,
    this.bookingPadding = 2.0,
    this.gridLineWidth = 1.0,
  }) : assert(endHour > startHour, 'endHour must be greater than startHour'),
       assert(startHour >= 0 && startHour <= 23, 'startHour must be between 0 and 23'),
       assert(endHour >= 0 && endHour <= 24, 'endHour must be between 0 and 24'),
       assert(rowHeight > 0, 'rowHeight must be positive'),
       assert(timeLabelWidth > 0, 'timeLabelWidth must be positive'),
       assert(resourceLabelHeight > 0, 'resourceLabelHeight must be positive'),
       assert(bookingPadding >= 0, 'bookingPadding must be non-negative'),
       assert(gridLineWidth >= 0, 'gridLineWidth must be non-negative');

  /// Total number of hours displayed in the scheduler
  ///
  /// Calculated as [endHour] - [startHour].
  int get totalHours => endHour - startHour;

  /// Number of time slots per hour
  ///
  /// Calculated based on [slotDuration].
  /// For example, if slotDuration is 30 minutes, this returns 2.
  int get slotsPerHour => 60 ~/ slotDuration.inMinutes;

  /// Total height in pixels of the scheduler grid
  ///
  /// Calculated as [totalHours] * [slotsPerHour] * [rowHeight].
  double get totalHeight => totalHours * slotsPerHour * rowHeight;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SchedulerConfig &&
          runtimeType == other.runtimeType &&
          viewType == other.viewType &&
          startHour == other.startHour &&
          endHour == other.endHour &&
          slotDuration == other.slotDuration &&
          rowHeight == other.rowHeight &&
          timeLabelWidth == other.timeLabelWidth &&
          resourceLabelHeight == other.resourceLabelHeight &&
          bookingPadding == other.bookingPadding &&
          gridLineWidth == other.gridLineWidth;

  @override
  int get hashCode =>
      viewType.hashCode ^
      startHour.hashCode ^
      endHour.hashCode ^
      slotDuration.hashCode ^
      rowHeight.hashCode ^
      timeLabelWidth.hashCode ^
      resourceLabelHeight.hashCode ^
      bookingPadding.hashCode ^
      gridLineWidth.hashCode;

  @override
  String toString() {
    return 'SchedulerConfig(viewType: $viewType, startHour: $startHour, endHour: $endHour, slotDuration: $slotDuration)';
  }
}
