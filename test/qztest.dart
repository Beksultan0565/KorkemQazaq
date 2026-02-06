import 'package:korkemqazaq/counter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Counter advanced tests', () {
    test('initial value should always be 0', () {
      final counter = Counter();

      expect(counter.value, equals(0));
    });

    test('multiple increments should increase value correctly', () {
      final counter = Counter();

      counter.increment();
      counter.increment();
      counter.increment();

      expect(counter.value, equals(3));
    });

    test('multiple decrements should decrease value correctly', () {
      final counter = Counter();

      counter.decrement();
      counter.decrement();

      expect(counter.value, equals(-2));
    });

    test('increment and decrement combination', () {
      final counter = Counter();

      counter.increment(); // 1
      counter.increment(); // 2
      counter.decrement(); // 1
      counter.increment(); // 2
      counter.decrement(); // 1

      expect(counter.value, equals(1));
    });

    test('counter should handle negative values correctly', () {
      final counter = Counter();

      counter.decrement();
      counter.decrement();
      counter.increment();

      expect(counter.value, equals(-1));
    });

    test('each Counter instance should have independent state', () {
      final counter1 = Counter();
      final counter2 = Counter();

      counter1.increment();
      counter1.increment();
      counter2.decrement();

      expect(counter1.value, equals(2));
      expect(counter2.value, equals(-1));
    });

    test('stress test with many operations', () {
      final counter = Counter();

      for (int i = 0; i < 100; i++) {
        counter.increment();
      }

      for (int i = 0; i < 50; i++) {
        counter.decrement();
      }

      expect(counter.value, equals(50));
    });
  });
}
