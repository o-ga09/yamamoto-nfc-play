import 'package:shared_preferences/shared_preferences.dart';

/// 最後に特典を受け取った日(`yyyy-MM-dd`)だけを保存する。
/// カードを識別する値は保存しない。
abstract class ReceiptStore {
  Future<String?> lastReceivedDate();
  Future<void> saveReceivedDate(String date);
}

class InMemoryReceiptStore implements ReceiptStore {
  InMemoryReceiptStore([this._date]);

  String? _date;

  @override
  Future<String?> lastReceivedDate() async => _date;

  @override
  Future<void> saveReceivedDate(String date) async => _date = date;
}

class SharedPreferencesReceiptStore implements ReceiptStore {
  const SharedPreferencesReceiptStore(this._prefs);

  static const _key = 'lastReceivedDate';
  final SharedPreferencesAsync _prefs;

  @override
  Future<String?> lastReceivedDate() => _prefs.getString(_key);

  @override
  Future<void> saveReceivedDate(String date) => _prefs.setString(_key, date);
}
