import 'dart:io';
import 'package:cook_api/database/database.dart';
import 'package:dart_frog/dart_frog.dart';
import 'package:mongo_dart/mongo_dart.dart';
Future<Response> onRequest(RequestContext context) async {
  final collection=Database.db.collection('payments');
  if (context.request.method==HttpMethod.get) {
    final list=await collection.find().toList();
    return Response.json(
      body: list.map((p) =>{...p, '_id': p['_id'].toString()}).toList(),
    );
  }
  if (context.request.method==HttpMethod.post) {
    try {
      final body=await context.request.json() as Map<String, dynamic>;
      final orderId=body['orderId']?.toString();
      final amount=double.tryParse((body['amount'] ?? '').toString());
      if (orderId==null||amount==null||amount<= 0) {
        return Response.json(
          statusCode: HttpStatus.badRequest,
          body:{'error': 'orderId and amount > 0 are required'},
        );
      }
      await collection.insertOne({
        'orderId':orderId,
        'method':(body['method'] ?? 'cash').toString(), 
        'amount':amount,
        'status': 'paid', 
        'createdAt': DateTime.now().toIso8601String(),
      });     
      await Database.db
          .collection('orders')
          .updateOne(
            where.id(ObjectId.fromHexString(orderId)),
            modify.set('status', 'Paid'),
          );
      return Response.json(
        statusCode: HttpStatus.created,
        body:{'message': 'Payment successful (test mode)'},
      );
    } catch (e) {
      return Response.json(
        statusCode: HttpStatus.badRequest,
        body:{'error': 'Invalid request data: $e'},
      );
    }
  }
  return Response(statusCode: HttpStatus.methodNotAllowed);
}
