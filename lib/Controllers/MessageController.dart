import 'dart:async';
import 'dart:convert';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:web_socket_channel/web_socket_channel.dart';

class MessageController extends GetxController {
  final String _token = 'elgije2po55u28';
  final String _baseUrl = 'interview.nuraemobility.co.in';

  RxList<String> logs = <String>[].obs;
  RxBool isRunning = false.obs;
  final ScrollController scrollController = ScrollController();

  void log(String message) {
    print(message);
    logs.add(message);
    
    Future.delayed(const Duration(milliseconds: 150), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent + 1000,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  Future<void> runTask() async {
    logs.clear();
    isRunning.value = true;
    log('--- Starting Task ---');

    try {
      log('POST /reset');
      final resetResponse = await http.post(
        Uri.parse('https://$_baseUrl/reset'),
        headers: {'Authorization': 'Bearer $_token'},
      );
      if (resetResponse.statusCode != 200) {
        log('Failed to reset: ${resetResponse.body}');
        isRunning.value = false;
        return;
      }
      log('Server messages reset.');

      final wsUri = Uri.parse('wss://$_baseUrl/ws?token=$_token');
      log('Connecting to WebSocket...');
      final channel = WebSocketChannel.connect(wsUri);

      final Map<int, Map<String, dynamic>> receivedMessages = {};
      int nextExpectedCounter = 1;

      final subscription = channel.stream.listen((message) {
        final data = jsonDecode(message as String);
        final int counter = data['counter'];
        receivedMessages[counter] = data;

        _tryPrintSequential(receivedMessages, () => nextExpectedCounter, (val) => nextExpectedCounter = val);
      }, onError: (e) {
        log('WebSocket Error: $e');
      });

      log('Sending 30 messages...');
      for (int i = 1; i <= 30; i++) {
        channel.sink.add('ping $i');
        await Future.delayed(const Duration(milliseconds: 10));
      }

      log('Waiting for responses...');
      await Future.delayed(const Duration(seconds: 3));

      await channel.sink.close();
      await subscription.cancel();

      if (nextExpectedCounter <= 30) {
        log('Some responses may have been dropped. Fetching /messages API to recover state...');

        final getResponse = await http.get(
          Uri.parse('https://$_baseUrl/messages'),
          headers: {'Authorization': 'Bearer $_token'},
        );

        if (getResponse.statusCode == 200) {
          final data = jsonDecode(getResponse.body);
          final List<dynamic> messagesList = data['messages'];

          for (var msg in messagesList) {
            final int counter = msg['counter'];
            receivedMessages[counter] = msg as Map<String, dynamic>;
          }

          _tryPrintSequential(receivedMessages, () => nextExpectedCounter, (val) => nextExpectedCounter = val);
        } else {
          log('Failed to fetch messages: ${getResponse.body}');
        }
      }

      if (nextExpectedCounter > 30) {
        log('Successfully received and printed all 30 messages sequentially.');
      } else {
        log('Warning: Finished but next expected counter is $nextExpectedCounter');
      }

    } catch (e) {
      log('Exception during task: $e');
    } finally {
      isRunning.value = false;
      log('--- Task Completed ---');
    }
  }

  void _tryPrintSequential(
    Map<int, Map<String, dynamic>> messages,
    int Function() getExpected,
    void Function(int) setExpected,
  ) {
    int expected = getExpected();
    while (messages.containsKey(expected)) {
      final msg = messages[expected]!;
      log('Received (Counter: $expected): ${jsonEncode(msg)}');
      expected++;
    }
    setExpected(expected);
  }
}
