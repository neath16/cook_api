import 'package:bcrypt/bcrypt.dart';
import 'package:cook_api/database/database.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:dotenv/dotenv.dart';
import 'package:mongo_dart/mongo_dart.dart';
class AuthService {
  DbCollection get _users => Database.db.collection('users');
  String _secret() {
    final env = DotEnv()..load();
    return env['JWT_SECRET'] ?? 'dev_secret_change_me';
  }
  String _createToken(String id, String email) {
    final jwt = JWT({'id': id, 'email': email});
    return jwt.sign(
      SecretKey(_secret()),
      expiresIn: const Duration(days: 7),
    );
  }
  Future<Map<String, dynamic>?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final existing = await _users.findOne(where.eq('email', email));
    if (existing != null) return null;
    final hashed = BCrypt.hashpw(password, BCrypt.gensalt());
    final id = ObjectId();
    await _users.insertOne({
      '_id': id,
      'name': name,
      'email': email,
      'passwordHash': hashed,
      'createdAt': DateTime.now().toIso8601String(),
    });

    return {
      'id': id.oid,
      'name': name,
      'email': email,
      'token': _createToken(id.oid, email),
    };
  }
  Future<Map<String, dynamic>?> login({
    required String email,
    required String password,
  }) async {
    final user = await _users.findOne(where.eq('email', email));
    if (user == null) return null;
    final ok = BCrypt.checkpw(password, user['passwordHash'] as String);
    if (!ok) return null;
    final id = (user['_id'] as ObjectId).oid;
    return {
      'id': id,
      'name': user['name'],
      'email': email,
      'token': _createToken(id, email),
    };
  }
  Map<String, dynamic>? verifyToken(String token) {
    try {
      final jwt = JWT.verify(token, SecretKey(_secret()));
      return Map<String, dynamic>.from(jwt.payload as Map);
    } catch (_) {
      return null;
    }
  }
}