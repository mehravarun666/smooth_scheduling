import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_scheduling/smooth_scheduling.dart';

void main() {
  group('ScheduleLayoutCalculator', () {
    late List<SchedulerResource> testResources;
    late SchedulerConfig testConfig;
    late DateTime anchorDate;

    setUp(() {
      testResources = [
        const SchedulerResource(id: 'room-a', label: 'Room A'),
        const SchedulerResource(id: 'room-b', label: 'Room B'),
      ];

      testConfig = const SchedulerConfig(
        startHour: 8,
        endHour: 18,
        slotDuration: Duration(minutes: 30),
        rowHeight: 60.0,
        bookingPadding: 2.0,
      );

      // Monday, January 15, 2024
      anchorDate = DateTime(2024, 1, 15);
    });

    test('calculates layout for single booking', () {
      final booking = SchedulerBooking(
        id: 'booking-1',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0), // 9:00 AM
        end: DateTime(2024, 1, 15, 10, 0), // 10:00 AM
      );

      final layout = ScheduleLayoutCalculator.calculate(
        bookings: [booking],
        resources: testResources,
        config: testConfig,
        anchorDate: anchorDate,
        columnWidth: 120.0,
      );

      expect(layout.bookingLayouts.length, 1);
      expect(layout.resourceCount, 2);
      expect(layout.totalHeight, testConfig.totalHeight);

      final bookingLayout = layout.bookingLayouts.first;
      expect(bookingLayout.booking.id, 'booking-1');
      expect(bookingLayout.resourceIndex, 0);

      // Verify vertical position
      // 9:00 AM is 1 hour (2 slots) after 8:00 AM start
      // 2 slots * 60px = 120px from top
      expect(bookingLayout.rect.top, 120.0 + testConfig.bookingPadding);

      // 10:00 AM is 2 hours (4 slots) after 8:00 AM start
      // 4 slots * 60px = 240px from top
      expect(bookingLayout.rect.bottom, 240.0 - testConfig.bookingPadding);
    });

    test('calculates layout for multiple bookings', () {
      final bookings = [
        SchedulerBooking(
          id: 'booking-1',
          resourceId: 'room-a',
          start: DateTime(2024, 1, 15, 9, 0),
          end: DateTime(2024, 1, 15, 10, 0),
        ),
        SchedulerBooking(
          id: 'booking-2',
          resourceId: 'room-b',
          start: DateTime(2024, 1, 15, 11, 0),
          end: DateTime(2024, 1, 15, 12, 0),
        ),
      ];

      final layout = ScheduleLayoutCalculator.calculate(
        bookings: bookings,
        resources: testResources,
        config: testConfig,
        anchorDate: anchorDate,
        columnWidth: 120.0,
      );

      expect(layout.bookingLayouts.length, 2);
    });

    test('filters out bookings with non-existent resources', () {
      final bookings = [
        SchedulerBooking(
          id: 'booking-1',
          resourceId: 'room-z', // Doesn't exist
          start: DateTime(2024, 1, 15, 9, 0),
          end: DateTime(2024, 1, 15, 10, 0),
        ),
      ];

      final layout = ScheduleLayoutCalculator.calculate(
        bookings: bookings,
        resources: testResources,
        config: testConfig,
        anchorDate: anchorDate,
      );

      expect(layout.bookingLayouts.length, 0);
    });

    test('filters out bookings outside week range', () {
      final bookings = [
        SchedulerBooking(
          id: 'booking-1',
          resourceId: 'room-a',
          // Previous week
          start: DateTime(2024, 1, 8, 9, 0),
          end: DateTime(2024, 1, 8, 10, 0),
        ),
        SchedulerBooking(
          id: 'booking-2',
          resourceId: 'room-a',
          // Next week
          start: DateTime(2024, 1, 22, 9, 0),
          end: DateTime(2024, 1, 22, 10, 0),
        ),
      ];

      final layout = ScheduleLayoutCalculator.calculate(
        bookings: bookings,
        resources: testResources,
        config: testConfig,
        anchorDate: anchorDate,
      );

      expect(layout.bookingLayouts.length, 0);
    });

    test('filters out bookings outside configured time range', () {
      final bookings = [
        SchedulerBooking(
          id: 'booking-1',
          resourceId: 'room-a',
          // Before start hour (8 AM)
          start: DateTime(2024, 1, 15, 6, 0),
          end: DateTime(2024, 1, 15, 7, 0),
        ),
        SchedulerBooking(
          id: 'booking-2',
          resourceId: 'room-a',
          // After end hour (6 PM)
          start: DateTime(2024, 1, 15, 19, 0),
          end: DateTime(2024, 1, 15, 20, 0),
        ),
      ];

      final layout = ScheduleLayoutCalculator.calculate(
        bookings: bookings,
        resources: testResources,
        config: testConfig,
        anchorDate: anchorDate,
      );

      expect(layout.bookingLayouts.length, 0);
    });

    test('calculates correct day offset for week view', () {
      final bookings = [
        // Monday
        SchedulerBooking(
          id: 'booking-mon',
          resourceId: 'room-a',
          start: DateTime(2024, 1, 15, 9, 0),
          end: DateTime(2024, 1, 15, 10, 0),
        ),
        // Wednesday
        SchedulerBooking(
          id: 'booking-wed',
          resourceId: 'room-a',
          start: DateTime(2024, 1, 17, 9, 0),
          end: DateTime(2024, 1, 17, 10, 0),
        ),
        // Sunday
        SchedulerBooking(
          id: 'booking-sun',
          resourceId: 'room-a',
          start: DateTime(2024, 1, 21, 9, 0),
          end: DateTime(2024, 1, 21, 10, 0),
        ),
      ];

      final layout = ScheduleLayoutCalculator.calculate(
        bookings: bookings,
        resources: testResources,
        config: testConfig,
        anchorDate: anchorDate,
        columnWidth: 120.0,
      );

      expect(layout.bookingLayouts.length, 3);

      // Monday (day 0) - resource 0 (room-a) = column 0
      final monLayout = layout.bookingLayouts[0];
      expect(monLayout.rect.left, 2.0); // 0 * 120 + padding

      // Wednesday (day 2) - resource 0 (room-a) = column 4 (2 days * 2 resources)
      final wedLayout = layout.bookingLayouts[1];
      expect(wedLayout.rect.left, 480.0 + testConfig.bookingPadding); // 4 * 120 + padding

      // Sunday (day 6) - resource 0 (room-a) = column 12 (6 days * 2 resources)
      final sunLayout = layout.bookingLayouts[2];
      expect(sunLayout.rect.left, 1440.0 + testConfig.bookingPadding); // 12 * 120 + padding
    });

    test('calculates correct horizontal position for different resources', () {
      final bookings = [
        SchedulerBooking(
          id: 'booking-a',
          resourceId: 'room-a',
          start: DateTime(2024, 1, 15, 9, 0),
          end: DateTime(2024, 1, 15, 10, 0),
        ),
        SchedulerBooking(
          id: 'booking-b',
          resourceId: 'room-b',
          start: DateTime(2024, 1, 15, 9, 0),
          end: DateTime(2024, 1, 15, 10, 0),
        ),
      ];

      final layout = ScheduleLayoutCalculator.calculate(
        bookings: bookings,
        resources: testResources,
        config: testConfig,
        anchorDate: anchorDate,
        columnWidth: 120.0,
      );

      expect(layout.bookingLayouts.length, 2);

      // Room A (resource index 0) should be in column 0
      final layoutA = layout.bookingLayouts[0];
      expect(layoutA.resourceIndex, 0);
      expect(layoutA.rect.left, 2.0); // 0 * 120 + padding

      // Room B (resource index 1) should be in column 1
      final layoutB = layout.bookingLayouts[1];
      expect(layoutB.resourceIndex, 1);
      expect(layoutB.rect.left, 122.0); // 1 * 120 + padding
    });

    test('handles bookings at different times of day', () {
      final bookings = [
        // Morning (9 AM)
        SchedulerBooking(
          id: 'morning',
          resourceId: 'room-a',
          start: DateTime(2024, 1, 15, 9, 0),
          end: DateTime(2024, 1, 15, 10, 0),
        ),
        // Afternoon (2 PM)
        SchedulerBooking(
          id: 'afternoon',
          resourceId: 'room-a',
          start: DateTime(2024, 1, 15, 14, 0),
          end: DateTime(2024, 1, 15, 15, 0),
        ),
        // Evening (5 PM)
        SchedulerBooking(
          id: 'evening',
          resourceId: 'room-a',
          start: DateTime(2024, 1, 15, 17, 0),
          end: DateTime(2024, 1, 15, 18, 0),
        ),
      ];

      final layout = ScheduleLayoutCalculator.calculate(
        bookings: bookings,
        resources: testResources,
        config: testConfig,
        anchorDate: anchorDate,
      );

      expect(layout.bookingLayouts.length, 3);

      // Verify they're at different vertical positions
      final tops = layout.bookingLayouts.map((l) => l.rect.top).toList();
      expect(tops[0] < tops[1], isTrue);
      expect(tops[1] < tops[2], isTrue);
    });

    test('handles bookings spanning multiple hours', () {
      final booking = SchedulerBooking(
        id: 'long-booking',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 12, 0), // 3 hours
      );

      final layout = ScheduleLayoutCalculator.calculate(
        bookings: [booking],
        resources: testResources,
        config: testConfig,
        anchorDate: anchorDate,
      );

      expect(layout.bookingLayouts.length, 1);

      final bookingLayout = layout.bookingLayouts.first;
      final height = bookingLayout.rect.height;

      // 3 hours = 6 slots * 60px = 360px (minus padding)
      expect(height, closeTo(360.0 - (testConfig.bookingPadding * 2), 0.1));
    });

    test('returns empty layout for empty bookings list', () {
      final layout = ScheduleLayoutCalculator.calculate(
        bookings: [],
        resources: testResources,
        config: testConfig,
        anchorDate: anchorDate,
      );

      expect(layout.bookingLayouts.length, 0);
      expect(layout.resourceCount, 2);
    });
  });
}
