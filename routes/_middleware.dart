import 'package:cook_api/database/database.dart';
import 'package:dart_frog/dart_frog.dart';
import 'package:dotenv/dotenv.dart';
bool _isDbConnected = false;
Handler middleware(Handler handler) {
  return (context) async {
    if (!_isDbConnected) {
      final env = DotEnv()..load();
      final mongoUri = env['MONGO_URI'];

      if (mongoUri != null) {
        await Database.connect(mongoUri);
        _isDbConnected = true;
      } else {
        print('❌ Error: MONGO_URI is missing in .env');
      }
    }
    return handler(context);
  };
}