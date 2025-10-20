import 'package:flutter/material.dart';
import 'package:remote_mouce/screens/home/widgets/app_header.dart';
import 'package:remote_mouce/services/preferences_service.dart';
import 'package:remote_mouce/services/websocket_service.dart';
import 'package:remote_mouce/utils/snackbar_helper.dart';
import 'widgets/gradient_background.dart';
import 'widgets/main_control_view.dart';
import 'widgets/settings_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final _uriController = TextEditingController();
  final _wsService = WebSocketService();
  final _prefsService = PreferencesService();

  String _status = 'Disconnected';
  String _lastServerMsg = '';
  bool _connected = false;
  bool _showSettings = false;
  late AnimationController _pulseController;

  int _sensitivity = 2;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  Future<void> _loadPreferences() async {
    final uri = await _prefsService.loadUri();
    final sensitivity = await _prefsService.loadSensitivity();
    setState(() {
      _uriController.text = uri;
      _sensitivity = sensitivity;
    });
  }

  Future<void> _connect() async {
    final text = _uriController.text.trim();
    if (text.isEmpty) {
      if (mounted) {
        SnackbarHelper.showError(
          context,
          'Enter WebSocket URI, e.g. ws://192.168.1.15:8765',
        );
      }
      return;
    }

    _disconnect();

    try {
      setState(() {
        _status = 'Connecting...';
      });

      await _wsService.connect(
        text,
        onMessage: (message) {
          if (mounted) {
            setState(() {
              _lastServerMsg = message;
            });
          }
        },
        onDone: () {
          if (mounted) {
            setState(() {
              _status = 'Disconnected';
              _connected = false;
            });
          }
        },
        onError: (e) {
          if (mounted) {
            setState(() {
              _status = 'Connection Error';
              _connected = false;
            });
          }
        },
      );

      setState(() {
        _status = 'Connected';
        _connected = true;
        _showSettings = false;
      });

      await _prefsService.saveUri(text);
      if (mounted) {
        SnackbarHelper.showSuccess(context, 'Connected successfully!');
      }
    } catch (e) {
      setState(() {
        _status = 'Failed to connect';
        _connected = false;
      });
      if (mounted) {
        SnackbarHelper.showError(context, 'Invalid URI or connection failed');
      }
    }
  }

  void _disconnect() {
    _wsService.disconnect();
    setState(() {
      _status = 'Disconnected';
      _connected = false;
    });
  }

  Future<void> _onSensitivityChanged(int value) async {
    setState(() {
      _sensitivity = value;
    });
    await _prefsService.saveSensitivity(value);
  }

  @override
  void dispose() {
    _uriController.dispose();
    _pulseController.dispose();
    _disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              AppHeader(
                isConnected: _connected,
                status: _status,
                showSettings: _showSettings,
                onSettingsTap: () {
                  setState(() {
                    _showSettings = !_showSettings;
                  });
                },
                pulseAnimation: _pulseController,
              ),
              Expanded(
                child: _showSettings
                    ? SettingsView(
                        uriController: _uriController,
                        isConnected: _connected,
                        onConnect: _connect,
                        onDisconnect: _disconnect,
                        sensitivity: _sensitivity,
                        onSensitivityChanged: _onSensitivityChanged,
                        serverMessage: _lastServerMsg,
                      )
                    : MainControlView(
                        isConnected: _connected,
                        sensitivity: _sensitivity,
                        onMove: _wsService.sendMove,
                        onClickButton: _wsService.sendClick,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
