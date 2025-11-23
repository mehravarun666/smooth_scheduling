/// A highly configurable Flutter package for building scheduling, booking, and calendar UIs.
///
/// This package provides a simple yet powerful scheduling engine with flexible calendar views.
/// It separates the scheduling engine (data, layout, calculations) from the UI layer,
/// ensuring clean architecture and testability.
///
/// ## Features
/// - Day and Week timeline views
/// - Highly customizable via builders and configuration
/// - Smooth scrolling with 60 FPS performance
/// - Easy to use with sensible defaults
/// - Platform-agnostic (works on Android, iOS, Web, Desktop)
///
/// ## Quick Start
/// ```dart
/// final controller = SchedulerController(
///   bookings: myBookings,
///   resources: myResources,
///   anchorDate: DateTime.now(),
/// );
///
/// SmoothScheduler(
///   controller: controller,
///   onBookingTap: (booking) {
///     print('Tapped: ${booking.id}');
///   },
/// );
/// ```
library smooth_scheduling;

// Models
export 'src/models/scheduler_booking.dart';
export 'src/models/scheduler_resource.dart';
export 'src/models/scheduler_config.dart';
export 'src/models/scheduler_view_type.dart';

// Controller
export 'src/controller/scheduler_controller.dart';

// Layout (Engine Layer)
export 'src/layout/schedule_layout_calculator.dart';
export 'src/layout/layout_model.dart';
export 'src/layout/booking_layout.dart';

// Widgets
// export 'src/widgets/smooth_scheduler.dart';
