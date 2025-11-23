import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_scheduling/smooth_scheduling.dart';

void main() {
  group('SchedulerBooking', () {
    test('creates booking with required fields', () {
      final booking = SchedulerBooking(
        id: 'booking-1',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 10, 0),
      );

      expect(booking.id, 'booking-1');
      expect(booking.resourceId, 'room-a');
      expect(booking.start, DateTime(2024, 1, 15, 9, 0));
      expect(booking.end, DateTime(2024, 1, 15, 10, 0));
      expect(booking.metadata, isNull);
    });

    test('creates booking with metadata', () {
      final booking = SchedulerBooking(
        id: 'booking-1',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 10, 0),
        metadata: {'title': 'Meeting', 'color': '#FF5733'},
      );

      expect(booking.metadata, isNotNull);
      expect(booking.metadata!['title'], 'Meeting');
      expect(booking.metadata!['color'], '#FF5733');
    });

    test('calculates duration correctly', () {
      final booking = SchedulerBooking(
        id: 'booking-1',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 10, 30),
      );

      expect(booking.duration, const Duration(hours: 1, minutes: 30));
    });

    test('calculates zero duration for same start and end time', () {
      final booking = SchedulerBooking(
        id: 'booking-1',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 9, 0),
      );

      expect(booking.duration, Duration.zero);
    });

    test('detects overlapping bookings', () {
      final booking1 = SchedulerBooking(
        id: 'booking-1',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 10, 0),
      );

      final booking2 = SchedulerBooking(
        id: 'booking-2',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 30),
        end: DateTime(2024, 1, 15, 11, 0),
      );

      expect(booking1.overlaps(booking2), isTrue);
      expect(booking2.overlaps(booking1), isTrue);
    });

    test('detects non-overlapping bookings', () {
      final booking1 = SchedulerBooking(
        id: 'booking-1',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 10, 0),
      );

      final booking2 = SchedulerBooking(
        id: 'booking-2',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 10, 0),
        end: DateTime(2024, 1, 15, 11, 0),
      );

      expect(booking1.overlaps(booking2), isFalse);
      expect(booking2.overlaps(booking1), isFalse);
    });

    test('detects bookings that touch at boundaries', () {
      final booking1 = SchedulerBooking(
        id: 'booking-1',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 10, 0),
      );

      final booking2 = SchedulerBooking(
        id: 'booking-2',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 10, 0),
        end: DateTime(2024, 1, 15, 11, 0),
      );

      // Bookings that touch at boundaries should not overlap
      expect(booking1.overlaps(booking2), isFalse);
    });

    test('equality works correctly', () {
      final booking1 = SchedulerBooking(
        id: 'booking-1',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 10, 0),
      );

      final booking2 = SchedulerBooking(
        id: 'booking-1',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 10, 0),
      );

      final booking3 = SchedulerBooking(
        id: 'booking-2',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 10, 0),
      );

      expect(booking1, equals(booking2));
      expect(booking1, isNot(equals(booking3)));
    });

    test('hashCode works correctly', () {
      final booking1 = SchedulerBooking(
        id: 'booking-1',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 10, 0),
      );

      final booking2 = SchedulerBooking(
        id: 'booking-1',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 10, 0),
      );

      expect(booking1.hashCode, equals(booking2.hashCode));
    });

    test('toString returns readable format', () {
      final booking = SchedulerBooking(
        id: 'booking-1',
        resourceId: 'room-a',
        start: DateTime(2024, 1, 15, 9, 0),
        end: DateTime(2024, 1, 15, 10, 0),
      );

      final str = booking.toString();
      expect(str, contains('booking-1'));
      expect(str, contains('room-a'));
    });
  });
}
