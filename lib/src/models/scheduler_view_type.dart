/// Defines the display mode for the scheduler widget.
///
/// The view type determines how bookings and resources are displayed
/// in the scheduler interface.
///
/// Example:
/// ```dart
/// final config = SchedulerConfig(
///   viewType: SchedulerViewType.week,
///   // ... other config
/// );
/// ```
enum SchedulerViewType {
  /// Single day view showing one day at a time
  ///
  /// Displays bookings for a single day across all resources.
  day,

  /// Week view showing 7 days at a time
  ///
  /// Displays bookings for an entire week (Monday through Sunday)
  /// across all resources.
  week,

  // Future view types (not yet implemented):
  // month - Calendar-style month view
  // resource - Resource-focused view with time as secondary axis
}
