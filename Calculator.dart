import 'dart:io';

void main() {
  print('Simple Dart Calculator');

  stdout.write('Enter first number: ');
  double num1 = double.parse(stdin.readLineSync()!);

  stdout.write('Enter operator (+, -, *, /): ');
  String operator = stdin.readLineSync()!;

  stdout.write('Enter second number: ');
  double num2 = double.parse(stdin.readLineSync()!);

  double result;

  switch (operator) {
    case '+':
      result = add(num1, num2);
      break;
    case '-':
      result = subtract(num1, num2);
      break;
    case '*':
      result = multiply(num1, num2);
      break;
    case '/':
      result = divide(num1, num2);
      break;
    default:
      print('Invalid operator.');
      return;
  }

  print('Result: $result');
}

double add(double first_number, second_number) {
  return first_number + second_number;
}

double subtract(double first_number, second_number) {
  return first_number - second_number;
}

double multiply(double first_number, second_number) {
  return first_number * second_number;
}

double divide(double first_number, second_number) {
  if (second_number == 0) {
    print("You cannot divide by 0");
    return double.nan;
  } else {
    return first_number / second_number;
  }
}
