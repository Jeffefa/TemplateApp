// utils/formatters.dart
// Funções de formatação reutilizáveis para datas, números e moedas.

import 'package:intl/intl.dart';

class Formatters {
  Formatters._();

  static final _dateFmt = DateFormat('dd/MM/yyyy', 'pt_BR');
  static final _dateTimeFmt = DateFormat('dd/MM/yyyy HH:mm', 'pt_BR');
  static final _currencyFmt =
      NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

  static String date(DateTime d) => _dateFmt.format(d);
  static String dateTime(DateTime d) => _dateTimeFmt.format(d);
  static String currency(double value) => _currencyFmt.format(value);

  static String shortNumber(double value) {
    if (value >= 1000000) return '${(value / 1000000).toStringAsFixed(1)}M';
    if (value >= 1000) return '${(value / 1000).toStringAsFixed(1)}k';
    return value.toStringAsFixed(value % 1 == 0 ? 0 : 1);
  }
}
