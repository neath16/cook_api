import 'dart:io';
import 'package:cook_api/services/auth_service.dart';
import 'package:dart_frog/dart_frog.dart';

// Future<Response> onRequest(RequestContext context) async {
//   if (context.request.method != HttpMethod.post) {
//     return Response(statusCode: HttpStatus.methodNotAllowed);
//   }
//   try {
//     final body = await context.request.json() as Map<String, dynamic>;
//     final email = (body['email'] ?? '').toString().trim().toLowerCase();
//     final password = (body['password'] ?? '').toString();

//     if (email.isEmpty || password.isEmpty) {
//       return Response.json(
//         statusCode: HttpStatus.badRequest,
//         body: {'error': 'email and password are required'},
//       );
//     }
//     final result = await AuthService().login(email: email, password: password);
//     if (result == null) {
//       return Response.json(
//         statusCode: HttpStatus.unauthorized,
//         body: {'error': 'Invalid email or password'},
//       );
//     }
//     return Response.json(body: result);
//   } catch (e) {
//     return Response.json(
//       statusCode: HttpStatus.badRequest,
//       body: {'error': 'Invalid request data: $e'},
//     );
//   }
// }

Future<Response> onRequest(RequestContext context)async{
  if(context.request.method != HttpMethod.post){
    return Response(statusCode: HttpStatus.methodNotAllowed);
  }
  try {
    final body=await context.request.json() as Map<String, dynamic>;
    final email=(body['email'] ?? '').toString().trim().toLowerCase();
    final password=(body['password'] ?? '').toString();
    if (email.isEmpty||password.isEmpty) {
      return Response.json(
        statusCode: HttpStatus.badRequest,
        body:{'error': 'email and password are required'},
      );
    }
    final result=await AuthService().login(email: email, password: password);
    if (result==null) {
      return Response.json(
        statusCode: HttpStatus.unauthorized,
        body:{'error': 'Invalid email or password'},
      );
    }
    return Response.json(body: result);
  } catch(e){
    return Response.json(
      statusCode: HttpStatus.badRequest,
      body:{'error': 'invalid request data: $e'},
    );
  }
}
