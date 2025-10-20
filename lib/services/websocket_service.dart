import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketService {
  WebSocketChannel? _channel;

  bool get isConnected => _channel != null;

  Future<WebSocketChannel> connect(
    String uri, {
    required Function(String message) onMessage,
    required Function() onDone,
    required Function(dynamic error) onError,
  }) async {
    final channel = WebSocketChannel.connect(Uri.parse(uri));

    channel.stream.listen(
      (message) => onMessage(message.toString()),
      onDone: onDone,
      onError: onError,
    );

    _channel = channel;
    return channel;
  }

  void disconnect() {
    try {
      _channel?.sink.close();
    } catch (_) {}
    _channel = null;
  }

  void sendMove(int dx, int dy) {
    if (_channel == null) return;
    final cmd = jsonEncode({'type': 'move', 'dx': dx, 'dy': dy});
    _channel!.sink.add(cmd);
  }

  void sendClick(String button) {
    if (_channel == null) return;
    final cmd = jsonEncode({'type': 'click', 'button': button});
    _channel!.sink.add(cmd);
  }
}
