import 'dart:io';
import 'package:dart_frog/dart_frog.dart';
import 'package:cook_api/database/database.dart';
import 'package:cook_api/models/food.dart';

Future<Response>onRequest(RequestContext context) async {
  final db=Database.db;
  final collection=db.collection('foods');
  if (context.request.method==HttpMethod.get) {
    final foodsList=await collection.find().toList();
    final result=foodsList.map((food) {
      return {
        ...food,
        '_id': food['_id'].toString(),
      };
    }).toList();
    return Response.json(body:result);
  }  
  if (context.request.method==HttpMethod.post) {
    try {
      final body=await context.request.json() as Map<String, dynamic>;
      final food=Food.fromJson(body);
      await collection.insert(food.toJson()..remove('_id'));
      return Response.json(
        statusCode: HttpStatus.created,
        body:{'message': 'Food created successfully!'},
      );
    } catch(e){
      return Response.json(
        statusCode:HttpStatus.badRequest,
        body:{'error': 'Invalid request data: $e'},
      );
    }
  }
  return Response(statusCode: HttpStatus.methodNotAllowed);
}