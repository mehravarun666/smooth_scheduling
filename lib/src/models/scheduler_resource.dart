/// Represents a schedulable resource in the scheduler.
///
/// A resource can be anything that can be scheduled, such as:
/// - Rooms or meeting spaces
/// - Staff members or employees
/// - Equipment or vehicles
/// - Service slots
///
/// Each resource has a unique identifier and a display label.
/// Optional metadata can store custom properties.
///
/// Example:
/// ```dart
/// final resource = SchedulerResource(
///   id: 'room-a',
///   label: 'Conference Room A',
///   metadata: {'capacity': 10, 'floor': 2, 'hasProjector': true},
/// );
/// ```
class SchedulerResource {
  /// Unique identifier for this resource
  final String id;

  /// Display label for this resource (shown in the UI)
  final String label;

  /// Optional metadata for custom properties (e.g., capacity, location, features)
  final Map<String, dynamic>? metadata;

  /// Creates a new [SchedulerResource] instance.
  ///
  /// Both [id] and [label] are required. [metadata] is optional.
  const SchedulerResource({
    required this.id,
    required this.label,
    this.metadata,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SchedulerResource &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          label == other.label;

  @override
  int get hashCode => id.hashCode ^ label.hashCode;

  @override
  String toString() {
    return 'SchedulerResource(id: $id, label: $label)';
  }
}
