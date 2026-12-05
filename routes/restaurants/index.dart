import 'dart:io';
import 'package:dart_frog/dart_frog.dart';
import 'package:cook_api/database/database.dart';
import 'package:cook_api/models/restaurant.dart';
Future<Response> onRequest(RequestContext context) async {
  final db=Database.db;
  final collection=db.collection('restaurants');
  if (context.request.method==HttpMethod.get) {
    final restaurantsList=await collection.find().toList();
    final result=restaurantsList.map((restaurant) {
      return {
        ...restaurant,
        '_id': restaurant['_id'].toString(),
      };
    }).toList();

    return Response.json(body:result);
  }
  if (context.request.method==HttpMethod.post) {
    try {
      final body=await context.request.json() as Map<String, dynamic>;
      final restaurant=Restaurant.fromJson(body);
      final data=restaurant.toJson()..remove('_id');
      await collection.insert(data);
      return Response.json(
        statusCode: HttpStatus.created,
        body: {
          'message': 'Restaurant created successfully!',
        },
      );
    } catch (e){
      return Response.json(
        statusCode: HttpStatus.badRequest,
        body:{
          'error': 'Invalid request data: $e',
        },
      );
    }
  }
  return Response(
    statusCode: HttpStatus.methodNotAllowed,
  );
}
