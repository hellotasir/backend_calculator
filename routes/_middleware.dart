import 'package:backend_calculator/services/calculator_service.dart';
import 'package:dart_frog/dart_frog.dart';

// Way 1 : Easy
Handler middleware(Handler handler) {
  return (context) async {
    final calculatorService = CalculatorService();

    final updatedContext =
        context.provide<CalculatorService>(() => calculatorService);

    return handler(updatedContext);
  };
}

/* Way 2 : Complex but recommended 
import 'package:backend_calculator/services/calculator_service.dart';
import 'package:dart_frog/dart_frog.dart';

Handler middleware(Handler handler) {
  return handler.use((context, next) async {
    final calculatorService = CalculatorService();
    final updatedContext =
        context.provide<CalculatorService>(() => calculatorService);
    return next(updatedContext);
  });
}

 */
