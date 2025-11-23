import 'booking_layout.dart';

/// The complete layout model for the scheduler grid.
///
/// Contains all calculated booking positions and metadata about the grid
/// dimensions. This is the output of the layout calculation engine and
/// is used by the painter to render the scheduler.
///
/// Example:
/// ```dart
/// final layoutModel = ScheduleLayoutCalculator.calculate(
///   bookings: bookings,
///   resources: resources,
///   config: config,
///   anchorDate: anchorDate,
/// );
///
/// print('Total bookings to render: ${layoutModel.bookingLayouts.length}');
/// print('Grid height: ${layoutModel.totalHeight}');
/// ```
class LayoutModel {
  /// List of all booking layouts with their calculated positions
  final List<BookingLayout> bookingLayouts;

  /// Total number of resources (columns) in the scheduler
  final int resourceCount;

  /// Total height of the scheduler grid in logical pixels
  final double totalHeight;

  /// Creates a new [LayoutModel] instance.
  const LayoutModel({
    required this.bookingLayouts,
    required this.resourceCount,
    required this.totalHeight,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LayoutModel &&
          runtimeType == other.runtimeType &&
          _listEquals(bookingLayouts, other.bookingLayouts) &&
          resourceCount == other.resourceCount &&
          totalHeight == other.totalHeight;

  @override
  int get hashCode =>
      bookingLayouts.hashCode ^ resourceCount.hashCode ^ totalHeight.hashCode;

  /// Helper method to compare lists
  bool _listEquals(List<BookingLayout> a, List<BookingLayout> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  String toString() {
    return 'LayoutModel(bookings: ${bookingLayouts.length}, resources: $resourceCount, height: $totalHeight)';
  }
}
