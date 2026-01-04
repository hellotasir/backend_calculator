import 'package:backend_calculator/services/calculator_service.dart';
import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
  final readCalculator = context.read<CalculatorService>();
  final query = context.request.uri.queryParameters;
  final operation = query['op'];
  final a = double.parse(query['a'] ?? '0');
  final b = double.parse(query['b'] ?? '0');

  double result;

  switch (operation) {
    case 'add':
      result = readCalculator.add(a, b);
    case 'sub':
      result = readCalculator.subtract(a, b);
    case 'mul':
      result = readCalculator.multiply(a, b);
    case 'div':
      result = readCalculator.divide(a, b);
    default:
      return Response.json(
        statusCode: 400,
        body: {'error': 'Invalid operation'},
      );
  }

  return Response.json(
    body: {
      'operation': operation,
      'a': a,
      'b': b,
      'result': result,
    },
  );
}
