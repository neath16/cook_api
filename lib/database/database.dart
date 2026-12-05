import 'package:mongo_dart/mongo_dart.dart';
class Database {
  static Db? _db;
  static Future<Db> connect(String uri) async {
    if (_db != null && _db!.isConnected) {
      return _db!;
    }
    _db = await Db.create(uri);
    await _db!.open();
    print('✅ MongoDB Atlas connected successfully!');
    return _db!;
  }
  static Db get db {
    if (_db == null || !_db!.isConnected) {
      throw Exception('Database is not connected');
    }
    return _db!;
  }
}
