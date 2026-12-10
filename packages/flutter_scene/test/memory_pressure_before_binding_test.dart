import 'package:flutter_test/flutter_test.dart';
import 'package:scene_world_3d/src/memory_pressure.dart';

/// Kept apart from `memory_pressure_test.dart`, which initializes a binding
/// at the top of `main`. Here none exists until the test makes one, as at
/// the top of a test file that builds a `Scene` before anything else.
void main() {
  test('listening waits for a binding instead of throwing', () {
    expect(listenForMemoryPressure, returnsNormally);
    // Still false, so a later Scene registers once a binding exists.
    expect(isListeningForMemoryPressure, isFalse);

    TestWidgetsFlutterBinding.ensureInitialized();
    listenForMemoryPressure();
    expect(isListeningForMemoryPressure, isTrue);
  });
}
