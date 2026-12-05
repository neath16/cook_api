import 'dart:io';
import 'package:cook_api/services/auth_service.dart';
import 'package:dart_frog/dart_frog.dart';

// Future<Response> onRequest(RequestContext context) async {
//   if (context.request.method != HttpMethod.post) {
//     return Response(statusCode: HttpStatus.methodNotAllowed);
//   }
//   try {
//     final body = await context.request.json() as Map<String, dynamic>;
//     final name = (body['name'] ?? '').toString().trim();
//     final email = (body['email'] ?? '').toString().trim().toLowerCase();
//     final password = (body['password'] ?? '').toString();

//     if (name.isEmpty || !email.contains('@') || password.length < 6) {
//       return Response.json(
//         statusCode: HttpStatus.badRequest,
//         body: {
//           'error': 'name, valid email and password (min 6 chars) are required',
//         },
//       );
//     }
//     final result = await AuthService().register(
//       name: name,
//       email: email,
//       password: password,
//     );
//     if (result == null) {
//       return Response.json(
//         statusCode: HttpStatus.conflict,
//         body: {'error': 'Email already registered'},
//       );
//     }
//     return Response.json(statusCode: HttpStatus.created, body: result);
//   } catch (e) {
//     return Response.json(
//       statusCode: HttpStatus.badRequest,
//       body: {'error': 'Invalid request data: $e'},
//     );
//   }
// }

Future<Response>onRequest(RequestContext context)async{
  if(context.request.method != HttpMethod.post){
    return Response(statusCode: HttpStatus.methodNotAllowed);
  }
  try {
    final body=await context.request.json() as Map<String, dynamic>;
    final name=(body['name'] ?? '').toString().trim();
    final email=(body['email'] ?? '').toString().trim().toLowerCase();
    final password=(body['password'] ?? '').toString();
    if (name.isEmpty||!email.contains('@')||password.length < 6) {
      return Response.json(
        statusCode: HttpStatus.badRequest,
        body:{
          'error': 'name, valid email and password(min 6 chars) are required',
        },
      );
    }
    final result=await AuthService().register(
      name:name,
      email:email,
      password:password,
    );
    if(result==null){
      return Response.json(
        statusCode: HttpStatus.conflict,
        body:{'error': 'Email already registered'},
      );
    }
    return Response.json(statusCode: HttpStatus.created, body: result);
  } catch(e){
    return Response.json(
      statusCode: HttpStatus.badRequest,
      body:{'error': 'Invalid request data:$e'},
    );
  }
}
