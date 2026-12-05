// import 'dart:io';
// import 'package:dart_frog/dart_frog.dart';
// import 'package:cook_api/database/database.dart';
// import 'package:cook_api/models/order.dart';

// Future<Response> onRequest(RequestContext context) async {
//   final db = Database.db;
//   final collection = db.collection('orders');

//   // GET: មើលបញ្ជីការបញ្ជាទិញទាំងអស់
//   if (context.request.method == HttpMethod.get) {
//     final ordersList = await collection.find().toList();
//     final result = ordersList.map((order) {
//       return {
//         ...order,
//         '_id': order['_id'].toString(),
//       };
//     }).toList();
//     return Response.json(body: result);
//   }

//   // POST: បញ្ចូលការបញ្ជាទិញថ្មី (Checkout)
//   if (context.request.method == HttpMethod.post) {
//     try {
//       final body = await context.request.json() as Map<String, dynamic>;
//       final order = Order.fromJson(body);
//       await collection.insert(order.toJson()..remove('_id'));

//       return Response.json(
//         statusCode: HttpStatus.created,
//         body: {'message': 'Order placed successfully!'},
//       );
//     } catch (e) {
//       return Response.json(
//         statusCode: HttpStatus.badRequest,
//         body: {'error': 'Invalid request data: $e'},
//       );
//     }
//   }

//   return Response(statusCode: HttpStatus.methodNotAllowed);
// }

import 'dart:io';
import 'package:dart_frog/dart_frog.dart';
import 'package:cook_api/database/database.dart';
import 'package:cook_api/models/order.dart';
Future<Response> onRequest(RequestContext context) async {
  final db=Database.db;
  final collection=db.collection('orders'); 
  if (context.request.method==HttpMethod.get) {
    try {    
      final ordersList=await collection.find().toList();
      final result=ordersList.map((order) {
        return {
          ...order,
          '_id': order['_id']?.toString()?? '',
        };
      }).toList();
      return Response.json(body: result);
    } catch(e){
      return Response.json(
        statusCode: HttpStatus.internalServerError,
        body:{'error': 'Failed to fetch orders: $e'},
      );
    }
  }
  if (context.request.method==HttpMethod.post) {
    try {
      final body=await context.request.json() as Map<String, dynamic>;
      final order=Order.fromJson(body);
      await collection.insert(order.toJson()..remove('_id'));
      return Response.json(
        statusCode: HttpStatus.created,
        body: {'message': 'Order placed successfully!'},
      );
    } catch(e){
      return Response.json(
        statusCode: HttpStatus.badRequest,
        body:{'error': 'Invalid request data: $e'},
      );
    }
  }
  return Response(statusCode: HttpStatus.methodNotAllowed);
}
