import 'package:drift/drift.dart';
// ignore: deprecated_member_use
import 'package:drift/web.dart';

QueryExecutor createVoidExecutor() {
  return WebDatabase('void_money_web_db');
}
