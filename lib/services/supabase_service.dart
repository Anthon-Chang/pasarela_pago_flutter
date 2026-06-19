import 'dart:math';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

// Simula aprobación o rechazo aleatoriamente
String simularPago() {
  return Random().nextBool() ? 'APROBADO' : 'RECHAZADO';
}

Future<void> guardarPago({
  required String producto,
  required double total,
  required String titular,
  required String tarjeta,
  required String estado,
}) async {
  await supabase.from('pagos_simulados').insert({
    'producto': producto,
    'total': total,
    'titular': titular,
    'ultimos4': tarjeta.replaceAll(' ', '').substring(
      tarjeta.replaceAll(' ', '').length - 4,
    ),
    'estado': estado,
  });
}