"""
WebSocket Remote Control Server

A WebSocket server that allows remote control of mouse and keyboard.
WARNING: This server has NO AUTHENTICATION. Only run on trusted networks!
"""

import asyncio
import json
import logging
from typing import Dict, Any, Optional
import pyautogui
import websockets
from websockets.server import WebSocketServerProtocol

logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)
 
CONFIG = {
    'HOST': '0.0.0.0',
    'PORT': 8765,
    'PYAUTOGUI_PAUSE': 0,
    'PYAUTOGUI_FAILSAFE': False,
    'MAX_MOUSE_MOVE': 5000,
    'MAX_SCROLL': 1000,       
    'VALID_BUTTONS': {'left', 'right', 'middle'},
    'VALID_KEY_ACTIONS': {'press', 'down', 'up'}
}

# Configure pyautogui
pyautogui.PAUSE = CONFIG['PYAUTOGUI_PAUSE']
pyautogui.FAILSAFE = CONFIG['PYAUTOGUI_FAILSAFE']


class CommandHandler:
    """Handles different types of remote control commands."""
    
    @staticmethod
    def validate_button(button: str) -> bool:
        """Validate mouse button name."""
        return button in CONFIG['VALID_BUTTONS']
    
    @staticmethod
    def validate_coordinate(value: int, max_value: int) -> bool:
        """Validate coordinate is within reasonable bounds."""
        return isinstance(value, (int, float)) and -max_value <= value <= max_value
    
    @staticmethod
    async def handle_move(data: Dict[str, Any]) -> Dict[str, Any]:
        """Handle relative mouse movement."""
        dx = data.get("dx", 0)
        dy = data.get("dy", 0)
        
        if not (CommandHandler.validate_coordinate(dx, CONFIG['MAX_MOUSE_MOVE']) and 
                CommandHandler.validate_coordinate(dy, CONFIG['MAX_MOUSE_MOVE'])):
            return {"status": "error", "message": "Invalid movement values"}
        
        pyautogui.moveRel(dx, dy)
        return {"status": "success", "action": "move", "dx": dx, "dy": dy}
    
    @staticmethod
    async def handle_move_abs(data: Dict[str, Any]) -> Dict[str, Any]:
        """Handle absolute mouse movement."""
        x = data.get("x")
        y = data.get("y")
        
        if x is None or y is None:
            return {"status": "error", "message": "Missing x or y coordinate"}
        
        screen_width, screen_height = pyautogui.size()
        if not (0 <= x <= screen_width and 0 <= y <= screen_height):
            return {"status": "error", "message": "Coordinates out of screen bounds"}
        
        pyautogui.moveTo(x, y)
        return {"status": "success", "action": "move_abs", "x": x, "y": y}
    
    @staticmethod
    async def handle_click(data: Dict[str, Any]) -> Dict[str, Any]:
        """Handle mouse click."""
        button = data.get("button", "left")
        clicks = data.get("clicks", 1)
        interval = data.get("interval", 0.0)
        
        if not CommandHandler.validate_button(button):
            return {"status": "error", "message": f"Invalid button: {button}"}
        
        if not (1 <= clicks <= 10):
            return {"status": "error", "message": "Clicks must be between 1 and 10"}
        
        if not (0 <= interval <= 1.0):
            return {"status": "error", "message": "Interval must be between 0 and 1"}
        
        pyautogui.click(button=button, clicks=clicks, interval=interval)
        return {"status": "success", "action": "click", "button": button, "clicks": clicks}
    
    @staticmethod
    async def handle_mouse_down(data: Dict[str, Any]) -> Dict[str, Any]:
        """Handle mouse button press."""
        button = data.get("button", "left")
        
        if not CommandHandler.validate_button(button):
            return {"status": "error", "message": f"Invalid button: {button}"}
        
        pyautogui.mouseDown(button=button)
        return {"status": "success", "action": "down", "button": button}
    
    @staticmethod
    async def handle_mouse_up(data: Dict[str, Any]) -> Dict[str, Any]:
        """Handle mouse button release."""
        button = data.get("button", "left")
        
        if not CommandHandler.validate_button(button):
            return {"status": "error", "message": f"Invalid button: {button}"}
        
        pyautogui.mouseUp(button=button)
        return {"status": "success", "action": "up", "button": button}
    
    @staticmethod
    async def handle_scroll(data: Dict[str, Any]) -> Dict[str, Any]:
        """Handle mouse scroll."""
        dy = data.get("dy", 0)
        
        if not CommandHandler.validate_coordinate(dy, CONFIG['MAX_SCROLL']):
            return {"status": "error", "message": "Invalid scroll value"}
        
        pyautogui.scroll(int(dy))
        return {"status": "success", "action": "scroll", "dy": dy}
    
    @staticmethod
    async def handle_key(data: Dict[str, Any]) -> Dict[str, Any]:
        """Handle keyboard input."""
        action = data.get("action", "press")
        key = data.get("key")
        
        if not key:
            return {"status": "error", "message": "Missing key parameter"}
        
        if action not in CONFIG['VALID_KEY_ACTIONS']:
            return {"status": "error", "message": f"Invalid action: {action}"}
        
        try:
            if action == "press":
                pyautogui.press(key)
            elif action == "down":
                pyautogui.keyDown(key)
            elif action == "up":
                pyautogui.keyUp(key)
            return {"status": "success", "action": f"key_{action}", "key": key}
        except Exception as e:
            return {"status": "error", "message": f"Invalid key: {str(e)}"}


async def handle_client(websocket: WebSocketServerProtocol) -> None:
    """
    Handle client connection and process incoming commands.
    
    Args:
        websocket: WebSocket connection
    """
    client_address = websocket.remote_address
    logger.info(f"Client connected: {client_address}")
    
    # Send welcome message
    welcome_msg = {
        "status": "connected",
        "message": "Remote control server ready",
        "server_version": "1.0"
    }
    await websocket.send(json.dumps(welcome_msg))
    
    command_handlers = {
        "move": CommandHandler.handle_move,
        "move_abs": CommandHandler.handle_move_abs,
        "click": CommandHandler.handle_click,
        "down": CommandHandler.handle_mouse_down,
        "up": CommandHandler.handle_mouse_up,
        "scroll": CommandHandler.handle_scroll,
        "key": CommandHandler.handle_key
    }
    
    try:
        async for message in websocket:
            response = {"status": "error", "message": "Unknown error"}
            
            try:
                data = json.loads(message)
                command_type = data.get("type")
                
                if not command_type:
                    response = {"status": "error", "message": "Missing command type"}
                elif command_type not in command_handlers:
                    response = {"status": "error", "message": f"Unknown command type: {command_type}"}
                    logger.warning(f"Unknown command from {client_address}: {command_type}")
                else:
                    # Execute command
                    response = await command_handlers[command_type](data)
                    logger.debug(f"Executed {command_type} for {client_address}")
                    
            except json.JSONDecodeError as e:
                response = {"status": "error", "message": f"Invalid JSON: {str(e)}"}
                logger.warning(f"Invalid JSON from {client_address}: {e}")
            except Exception as e:
                response = {"status": "error", "message": f"Command execution failed: {str(e)}"}
                logger.error(f"Error executing command from {client_address}: {e}", exc_info=True)
            
            # Send response back to client
            try:
                await websocket.send(json.dumps(response))
            except Exception as e:
                logger.error(f"Failed to send response to {client_address}: {e}")
                
    except websockets.exceptions.ConnectionClosed:
        logger.info(f"Client disconnected: {client_address}")
    except Exception as e:
        logger.error(f"Unexpected error with client {client_address}: {e}", exc_info=True)


async def main() -> None:
    """Start the WebSocket server."""
    host = CONFIG['HOST']
    port = CONFIG['PORT']
    
    logger.warning("=" * 60)
    logger.warning("WARNING: This server has NO AUTHENTICATION!")
    logger.warning("Only run on trusted networks!")
    logger.warning("Anyone who can connect will have full control of your mouse/keyboard!")
    logger.warning("=" * 60)
    
    logger.info(f"Starting WebSocket server on ws://{host}:{port}")
    
    async with websockets.serve(handle_client, host, port):
        logger.info("Server is running. Press Ctrl+C to stop.")
        await asyncio.Future()


if __name__ == "__main__":
    try:
        asyncio.run(main())
    except KeyboardInterrupt:
        logger.info("Server stopped by user")
    except Exception as e:
        logger.critical(f"Server crashed: {e}", exc_info=True)


