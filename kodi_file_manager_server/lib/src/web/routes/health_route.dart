import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

/// Lightweight liveness/readiness probe at `GET /health`.
///
/// Always unauthenticated so Docker/load balancers can call it even when
/// `REST_API_KEY` is set. Checks that the database session can run a query.
class HealthRoute extends Route {
  @override
  void setHeaders(HttpHeaders headers) {
    headers.contentType = ContentType('application', 'json', charset: 'utf-8');
    headers.set('Cache-Control', 'no-store');
  }

  @override
  Future<bool> handleCall(Session session, HttpRequest request) async {
    if (request.method == 'OPTIONS') {
      request.response.statusCode = HttpStatus.noContent;
      return true;
    }
    if (request.method != 'GET' && request.method != 'HEAD') {
      request.response.statusCode = HttpStatus.methodNotAllowed;
      request.response.write(jsonEncode({'status': 'error', 'error': 'Use GET'}));
      return true;
    }

    final started = DateTime.now().toUtc();
    try {
      // Simple DB round-trip — fails if Postgres is unreachable.
      await session.db.unsafeQuery('SELECT 1');
      final body = {
        'status': 'ok',
        'time': started.toIso8601String(),
        'database': 'up',
      };
      request.response.statusCode = HttpStatus.ok;
      if (request.method == 'GET') {
        request.response.write(jsonEncode(body));
      }
      return true;
    } catch (e) {
      request.response.statusCode = HttpStatus.serviceUnavailable;
      if (request.method == 'GET') {
        request.response.write(
          jsonEncode({
            'status': 'error',
            'time': started.toIso8601String(),
            'database': 'down',
            'error': '$e',
          }),
        );
      }
      return true;
    }
  }
}
