# Remote Mouse 🖱️

Control your computer from your phone using a simple Flutter app and a lightweight Python WebSocket server.

## Features

- Smooth touchpad cursor control
- Left, Middle, Right mouse clicks
- Adjustable sensitivity (1x–5x)
- Saves last server URI and sensitivity

## Prerequisites

- Flutter 3.9.2+ and Dart 3.9.2+
- Python 3.7+ on your computer (to run the server)
- Phone and computer on the same Wi‑Fi network

## Get Started

### 1) Run the Python server

```bash
cd server
pip install websockets pyautogui
python server.py
```

The server listens on ws://0.0.0.0:8765 (all interfaces).

### 2) Run the Flutter app

```bash
git clone https://github.com/yourusername/remote_mouce.git
cd remote_mouce
flutter pub get
flutter run
```

### 3) Connect from the app

- Open Settings (⚙️)
- Enter: ws://YOUR_COMPUTER_IP:8765 (e.g., ws://192.168.1.100:8765)
- Tap Connect

## Protocol (JSON over WebSocket)

```json
{"type": "move", "dx": 10, "dy": -5}
{"type": "click", "button": "left"}
```

## Troubleshooting

- Ensure both devices are on the same Wi‑Fi
- Use ws://IP:8765 (not http://)
- Allow port 8765 through your firewall

## Notes

- For trusted networks only; add WSS/auth for production use
- The server code lives in `server/server.py`
- 
![WhatsApp Image 2025-10-20 at 07 46 22_a1a1479e](https://github.com/user-attachments/assets/6ccc5fb6-2b06-43b0-bd71-3b65bb328987)
![WhatsApp Image 2025-10-20 at 07 46 22_431c60df](https://github.com/user-attachments/assets/f8f6edd1-0ea2-4861-a6d6-6e9ddf0bcebd)
