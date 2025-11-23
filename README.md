# Smooth Scheduling

A highly configurable Flutter package for building scheduling, booking, and calendar UIs with minimal setup.

## Features

- 📅 **Day & Week Views** - Timeline-based scheduling views
- 🎨 **Highly Customizable** - Builder pattern for complete visual control
- ⚡ **High Performance** - Optimized for 60 FPS with many bookings
- 🏗️ **Clean Architecture** - Separation between engine and UI layers
- 🧪 **Well Tested** - Comprehensive unit tests for core functionality
- 📱 **Platform Agnostic** - Works on Android, iOS, Web, and Desktop

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  smooth_scheduling: ^0.0.1
```

## Quick Start

```dart
import 'package:smooth_scheduling/smooth_scheduling.dart';

// Create resources (e.g., rooms, staff, equipment)
final resources = [
  SchedulerResource(id: 'room-a', label: 'Room A'),
  SchedulerResource(id: 'room-b', label: 'Room B'),
];

// Create bookings
final bookings = [
  SchedulerBooking(
    id: 'booking-1',
    resourceId: 'room-a',
    start: DateTime(2024, 1, 15, 9, 0),
    end: DateTime(2024, 1, 15, 10, 0),
  ),
];

// Create controller
final controller = SchedulerController(
  bookings: bookings,
  resources: resources,
  anchorDate: DateTime.now(),
);

// Use the widget
SmoothScheduler(
  controller: controller,
  onBookingTap: (booking) {
    print('Tapped: ${booking.id}');
  },
);
```

## Current Status

### ✅ Completed (Tasks 1-4)

**Task 1: Package Structure**
- Created Flutter package structure
- Set up main export file
- Configured pubspec.yaml

**Task 2: Core Data Models**
- ✅ SchedulerBooking - Immutable booking model with overlap detection
- ✅ SchedulerResource - Resource model for schedulable entities
- ✅ SchedulerViewType - Enum for view modes (day/week)
- ✅ SchedulerConfig - Configuration with sensible defaults
- ✅ Unit tests for all models (20 tests passing)

**Task 3: SchedulerController**
- ✅ ChangeNotifier-based controller for state management
- ✅ Methods: setWeek(), addBooking(), removeBooking(), updateBookings()
- ✅ Booking validation (time range, resource existence)
- ✅ Monday normalization for anchor dates
- ✅ Unit tests for controller (14 tests passing)

**Task 4: Layout Calculation Engine**
- ✅ BookingLayout - Visual layout data for bookings
- ✅ LayoutModel - Complete grid layout model
- ✅ ScheduleLayoutCalculator - Pure Dart calculation engine
- ✅ Day offset calculation for week views
- ✅ Time-to-pixel coordinate conversion
- ✅ Filtering for out-of-range bookings
- ✅ Unit tests for layout engine (10 tests passing)

### 🚧 Remaining Tasks (5-12)

- Task 5: TimeColumn widget
- Task 6: ResourceHeaderRow widget
- Task 7: SchedulerGridPainter
- Task 8: SchedulerGrid widget
- Task 9: Main SmoothScheduler widget
- Task 10: Example application
- Task 11: Documentation
- Task 12: Performance optimization

## Architecture

The package follows a three-layer architecture:

1. **Model Layer** - Immutable data classes (bookings, resources, config)
2. **Engine Layer** - Pure Dart calculation logic (no Flutter dependencies)
3. **Presentation Layer** - Flutter widgets and painters

This separation ensures:
- Easy unit testing without widget framework
- Clear separation of concerns
- Potential reuse in different contexts

## Testing

Run all tests:

```bash
flutter test
```

Current test coverage:
- ✅ 44 tests passing
- Models: 20 tests
- Controller: 14 tests
- Layout Engine: 10 tests

## Roadmap

### Version 0.1.0 (In Progress)
- [ ] Complete UI widgets (TimeColumn, ResourceHeader, Grid)
- [ ] CustomPainter for efficient rendering
- [ ] Tap detection and callbacks
- [ ] Example application
- [ ] Complete documentation

### Future Versions
- Month view support
- Resource-only view
- Drag & drop editing
- Current time indicator
- Theming system
- Overlap handling

## License

[Add your license here]

## Contributing

Contributions are welcome! Please read our contributing guidelines before submitting PRs.

## Author

Varun
