import 'dart:io';

void main() {
  print('calculadora de propinas');

  stdout.write('Valor del pedido: ');
  double pedido = double.parse(stdin.readLineSync()!);

  stdout.write('tipo de servicio es de: comida , farmacia , supermercado: ');
  String tipo = stdin.readLineSync()!.toLowerCase();

  stdout.write('calidad del servicio fue: excelente , bueno , regular: ');
  String calidad = stdin.readLineSync()!.toLowerCase();

  double porcentaje = 0;
  if (calidad == 'excelente') {
    porcentaje = 0.20;
  } else if (calidad == 'bueno') {
    porcentaje = 0.15;
  } else if (calidad == 'regular') {
    porcentaje = 0.10;
  }

  double propina = pedido * porcentaje;
  double total = pedido + propina;

  print('propina: \$${propina.toStringAsFixed(2)}');
  print('total a pagar: \$${total.toStringAsFixed(2)}');

  if (calidad == 'excelente') {
    print('servicio excelente de $tipo!');
  } else if (calidad == 'bueno') {
    print('buen servicio de $tipo.');
  } else {
    print('servicio regular de $tipo.');
  }
}