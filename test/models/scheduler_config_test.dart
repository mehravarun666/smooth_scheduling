import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_scheduling/smooth_scheduling.dart';

void main() {
  group('SchedulerConfig', () {
    test('creates config with default values', () {
      const config = SchedulerConfig();

      expect(config.viewType, SchedulerViewType.week);
      expect(config.startHour, 8);
      expect(config.endHour, 20);
      expect(config.slotDuration, const Duration(minutes: 30));
      expect(config.rowHeight, 64.0);
      expect(config.timeLabelWidth, 60.0);
      expect(config.resourceLabelHeight, 48.0);
      expect(config.bookingPadding, 2.0);
      expect(config.gridLineWidth, 1.0);
    });

    test('creates config with custom values', () {
      const config = SchedulerConfig(
        viewType: SchedulerViewType.day,
        startHour: 6,
        endHour: 22,
        slotDuration: Duration(minutes: 15),
        rowHeight: 80.0,
        timeLabelWidth: 70.0,
        resourceLabelHeight: 50.0,
        bookingPadding: 4.0,
        gridLineWidth: 2.0,
      );

      expect(config.viewType, SchedulerViewType.day);
      expect(config.startHour, 6);
      expect(config.endHour, 22);
      expect(config.slotDuration, const Duration(minutes: 15));
      expect(config.rowHeight, 80.0);
      expect(config.timeLabelWidth, 70.0);
      expect(config.resourceLabelHeight, 50.0);
      expect(config.bookingPadding, 4.0);
      expect(config.gridLineWidth, 2.0);
    });

    test('calculates totalHours correctly', () {
      const config = SchedulerConfig(startHour: 8, endHour: 20);
      expect(config.totalHours, 12);
    });

    test('calculates slotsPerHour correctly for 30-minute slots', () {
      const config = SchedulerConfig(slotDuration: Duration(minutes: 30));
      expect(config.slotsPerHour, 2);
    });

    test('calculates slotsPerHour correctly for 15-minute slots', () {
      const config = SchedulerConfig(slotDuration: Duration(minutes: 15));
      expect(config.slotsPerHour, 4);
    });

    test('calculates slotsPerHour correctly for 60-minute slots', () {
      const config = SchedulerConfig(slotDuration: Duration(minutes: 60));
      expect(config.slotsPerHour, 1);
    });

    test('calculates totalHeight correctly', () {
      const config = SchedulerConfig(
        startHour: 8,
        endHour: 20, // 12 hours
        slotDuration: Duration(minutes: 30), // 2 slots per hour
        rowHeight: 64.0,
      );

      // 12 hours * 2 slots/hour * 64 pixels = 1536 pixels
      expect(config.totalHeight, 1536.0);
    });

    test('equality works correctly', () {
      const config1 = SchedulerConfig(startHour: 8, endHour: 20);
      const config2 = SchedulerConfig(startHour: 8, endHour: 20);
      const config3 = SchedulerConfig(startHour: 9, endHour: 20);

      expect(config1, equals(config2));
      expect(config1, isNot(equals(config3)));
    });

    test('hashCode works correctly', () {
      const config1 = SchedulerConfig(startHour: 8, endHour: 20);
      const config2 = SchedulerConfig(startHour: 8, endHour: 20);

      expect(config1.hashCode, equals(config2.hashCode));
    });

    test('toString returns readable format', () {
      const config = SchedulerConfig();
      final str = config.toString();

      expect(str, contains('SchedulerConfig'));
      expect(str, contains('viewType'));
      expect(str, contains('startHour'));
    });
  });
}
