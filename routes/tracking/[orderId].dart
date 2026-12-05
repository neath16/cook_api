import 'dart:io';
import 'package:cook_api/database/database.dart';
import 'package:dart_frog/dart_frog.dart';
import 'package:mongo_dart/mongo_dart.dart';
Future<Response> onRequest(RequestContext context, String orderId) async {
  final collection=Database.db.collection('tracking');
  if (context.request.method==HttpMethod.get) {
    final doc = await collection.findOne(where.eq('orderId', orderId));
    if(doc==null) {
      return Response.json(
        statusCode: HttpStatus.notFound,
        body: {'error': 'No location yet'},
      );
    }
    return Response.json(body: {...doc, '_id': doc['_id'].toString()});
  }
  if (context.request.method == HttpMethod.put) {
    try {
      final body=await context.request.json() as Map<String, dynamic>;
      final lat=double.tryParse((body['lat'] ?? '').toString());
      final lng=double.tryParse((body['lng'] ?? '').toString());
      if (lat==null||lng==null) {
        return Response.json(
          statusCode: HttpStatus.badRequest,
          body: {'error': 'lat and lng are required'},
        );
      }
      await collection.updateOne(
        where.eq('orderId', orderId),
        modify
            .set('lat', lat)
            .set('lng', lng)
            .set('updatedAt', DateTime.now().toIso8601String()),
        upsert: true,
      );
      return Response.json(body:{'message': 'Location updated'});
    } catch(e){
      return Response.json(
        statusCode: HttpStatus.badRequest,
        body: {'error': 'Invalid request data: $e'},
      );
    }
  }
  return Response(statusCode: HttpStatus.methodNotAllowed);
}
