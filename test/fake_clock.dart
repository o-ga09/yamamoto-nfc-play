import 'package:yamamoto_nfc_play/data/clock/clock.dart';

class FakeClock implements Clock {
  FakeClock(this.current);

  DateTime current;

  @override
  DateTime now() => current;
}
