import 'dart:io';
import 'package:cook_api/services/auth_service.dart';
import 'package:dart_frog/dart_frog.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method!=HttpMethod.get) {
    return Response(statusCode: HttpStatus.methodNotAllowed);
  }
  final header=context.request.headers['authorization'] ?? '';
  if (!header.startsWith('Bearer ')) {
    return Response.json(
      statusCode: HttpStatus.unauthorized,
      body: {'error': 'Missing token'},
    );
  }
  final payload=AuthService().verifyToken(header.substring(7));
  if (payload==null) {
    return Response.json(
      statusCode: HttpStatus.unauthorized,
      body:{'error': 'Invalid or expired token'},
    );
  }
  return Response.json(body:{'id': payload['id'], 'email': payload['email']});
}
