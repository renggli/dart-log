@TestOn('vm')
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:checks/checks.dart';
import 'package:log/log.dart';
import 'package:test/scaffolding.dart';

void main() {
  test('syslog sends UTF-8 to an IPv6 host', () async {
    final server = await RawDatagramSocket.bind(
      InternetAddress.loopbackIPv6,
      0,
    );
    addTearDown(server.close);
    final received = Completer<String>();
    server.listen((_) {
      final datagram = server.receive();
      if (datagram != null && !received.isCompleted) {
        received.complete(utf8.decode(datagram.data));
      }
    });
    final handler = SyslogHandler(host: '::1', port: server.port);
    await handler.open();
    addTearDown(handler.close);
    handler.dispatch(
      Record(logger: Logger.root, level: Level.info, message: 'café €'),
    );
    check(await received.future.timeout(const Duration(seconds: 5)))
        .equals('<14>café €\u0000');
  });
}
