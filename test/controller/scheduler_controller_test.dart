import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_scheduling/smooth_scheduling.dart';

void main() {
  group('SchedulerController', () {
    late List<SchedulerResource> testResources;
    late List<SchedulerBooking> testBookings;

    setUp(() {
      testResources = [
        const SchedulerResource(id: 'room-a', label: 'Room A'),
        const SchedulerResource(id: 'room-b', label: 'Room B'),
      ];

      testBookings = [
        SchedulerBooking(
          id: 'booking-1',
          resourceId: 'room-a',
          start: DateTime(2024, 1, 15, 9, 0),
          end: DateTime(2024, 1, 15, 10, 0),
        ),
      ];
    });

    test('creates controller with initial data', () {
      final controller = SchedulerController(
        bookings: testBookings,
        resources: testResources,
        anchorDate: DateTime(2024, 1, 15),
      );

      expect(controller.bookings.length, 1);
      expect(controller.resources.length, 2);
      expect(controller.anchorDate, DateTime(2024, 1, 15));
    });

    test('normalizes anchor date to Monday', () {
      // Wednesday, January 17, 2024
      final wednesday = DateTime(2024, 1, 17);

      final controller = SchedulerController(
        bookings: testBookings,
        resources: testResources,
        anchorDate: wednesday,
      );

      // Should be normalized to Monday, January 15, 2024
      expect(controller.anchorDate, DateTime(2024, 1, 15));
      expect(controller.anchorDate.weekday, DateTime.monday);
    });

    test('returns unmodifiable lists', () {
      final controller = SchedulerController(
        bookings: testBookings,
        resources: testResources,
        anchorDate: DateTime(2024, 1, 15),
      );

      expect(() => controller.bookings.add(testBookings[0]),
          throwsUnsupportedError);
      expect(() => controller.resources.add(testResources[0]),
          throwsUnsupportedError);
    });

    test('setWeek changes anchor date and notifies listeners', () {
      final controller = SchedulerController(
        bookings: testBookings,
        resources: testResources,
        anchorDate: DateTime(2024, 1, 15),
      );

      var notified = false;
      controller.addListener(() {
        notified = true;
      });

      // Move to next week
      controller.setWeek(DateTime(2024, 1, 22));

      expect(controller.anchorDate, DateTime(2024, 1, 22));
      expect(notified, isTrue);
    });

    test('setWeek normalizes date to Monday', () {
      final controller = SchedulerController(
        bookings: testBookings,
        resources: testResources,
        anchorDate: DateTime(2024, 1, 15),
      );

      // Set to a Friday
      controller.setWeek(DateTime(2024, 1, 19));

      // Should be normalized to Monday of that week
      expect(controller.anchorDate, DateTime(2024, 1, 15));
    });

    test('addBooking adds valid booking and notifies listeners', () {
      final controller = SchedulerController(
        bookings: [],
        resources: testResources,
        anchorDate: DateTime(2024, 1, 15),
      );

      var notified = false;
      controller.addListener(() {
        notified = true;
      });

      final newBooking = SchedulerBooking(
        id: 'booking-2',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 10, 0),
        end: DateTime(2024, 1, 15, 11, 0),
      );

      controller.addBooking(newBooking);

      expect(controller.bookings.length, 1);
      expect(controller.bookings.first.id, 'booking-2');
      expect(notified, isTrue);
    });

    test('addBooking rejects booking with invalid time range', () {
      final controller = SchedulerController(
        bookings: [],
        resources: testResources,
        anchorDate: DateTime(2024, 1, 15),
      );

      final invalidBooking = SchedulerBooking(
        id: 'booking-invalid',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 10, 0),
        end: DateTime(2024, 1, 15, 9, 0), // End before start
      );

      controller.addBooking(invalidBooking);

      expect(controller.bookings.length, 0);
    });

    test('addBooking rejects booking with same start and end time', () {
      final controller = SchedulerController(
        bookings: [],
        resources: testResources,
        anchorDate: DateTime(2024, 1, 15),
      );

      final invalidBooking = SchedulerBooking(
        id: 'booking-invalid',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 10, 0),
        end: DateTime(2024, 1, 15, 10, 0), // Same time
      );

      controller.addBooking(invalidBooking);

      expect(controller.bookings.length, 0);
    });

    test('addBooking rejects booking with non-existent resource', () {
      final controller = SchedulerController(
        bookings: [],
        resources: testResources,
        anchorDate: DateTime(2024, 1, 15),
      );

      final invalidBooking = SchedulerBooking(
        id: 'booking-invalid',
        resourceId: 'room-z', // Doesn't exist
        start: DateTime(2024, 1, 15, 10, 0),
        end: DateTime(2024, 1, 15, 11, 0),
      );

      controller.addBooking(invalidBooking);

      expect(controller.bookings.length, 0);
    });

    test('removeBooking removes booking by ID and notifies listeners', () {
      final controller = SchedulerController(
        bookings: testBookings,
        resources: testResources,
        anchorDate: DateTime(2024, 1, 15),
      );

      var notified = false;
      controller.addListener(() {
        notified = true;
      });

      controller.removeBooking('booking-1');

      expect(controller.bookings.length, 0);
      expect(notified, isTrue);
    });

    test('removeBooking does nothing for non-existent ID', () {
      final controller = SchedulerController(
        bookings: testBookings,
        resources: testResources,
        anchorDate: DateTime(2024, 1, 15),
      );

      controller.removeBooking('non-existent');

      expect(controller.bookings.length, 1);
    });

    test('updateBookings replaces all bookings and notifies listeners', () {
      final controller = SchedulerController(
        bookings: testBookings,
        resources: testResources,
        anchorDate: DateTime(2024, 1, 15),
      );

      var notified = false;
      controller.addListener(() {
        notified = true;
      });

      final newBookings = [
        SchedulerBooking(
          id: 'booking-2',
          resourceId: 'room-b',
          start: DateTime(2024, 1, 15, 11, 0),
          end: DateTime(2024, 1, 15, 12, 0),
        ),
        SchedulerBooking(
          id: 'booking-3',
          resourceId: 'room-a',
          start: DateTime(2024, 1, 15, 13, 0),
          end: DateTime(2024, 1, 15, 14, 0),
        ),
      ];

      controller.updateBookings(newBookings);

      expect(controller.bookings.length, 2);
      expect(controller.bookings[0].id, 'booking-2');
      expect(controller.bookings[1].id, 'booking-3');
      expect(notified, isTrue);
    });

    test('updateBookings can clear all bookings', () {
      final controller = SchedulerController(
        bookings: testBookings,
        resources: testResources,
        anchorDate: DateTime(2024, 1, 15),
      );

      controller.updateBookings([]);

      expect(controller.bookings.length, 0);
    });

    test('multiple listeners are all notified', () {
      final controller = SchedulerController(
        bookings: testBookings,
        resources: testResources,
        anchorDate: DateTime(2024, 1, 15),
      );

      var listener1Called = false;
      var listener2Called = false;

      controller.addListener(() {
        listener1Called = true;
      });

      controller.addListener(() {
        listener2Called = true;
      });

      controller.setWeek(DateTime(2024, 1, 22));

      expect(listener1Called, isTrue);
      expect(listener2Called, isTrue);
    });
  });
}
