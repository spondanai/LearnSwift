#!/usr/bin/env python3
"""
Simple HTTP server for Swift Learning Interface
Serves the web interface and executes Swift code
"""

from http.server import HTTPServer, SimpleHTTPRequestHandler
import json
import subprocess
import os
from pathlib import Path

class SwiftServerHandler(SimpleHTTPRequestHandler):
    def do_GET(self):
        """Serve static files"""
        if self.path == '/':
            self.path = '/index.html'
        return SimpleHTTPRequestHandler.do_GET(self)
    
    def do_POST(self):
        """Handle Swift execution requests"""
        if self.path == '/run-swift':
            try:
                # Get the project root (parent of web directory)
                project_root = Path(__file__).parent.parent
                
                # Run the Swift project
                result = subprocess.run(
                    ['swift', 'run'],
                    cwd=project_root,
                    capture_output=True,
                    text=True,
                    timeout=30
                )
                
                output = result.stdout
                if result.stderr:
                    output += "\n\n--- Warnings/Errors ---\n" + result.stderr
                
                # Send response
                self.send_response(200)
                self.send_header('Content-type', 'application/json')
                self.end_headers()
                
                response = json.dumps({'output': output, 'success': True})
                self.wfile.write(response.encode())
                
            except subprocess.TimeoutExpired:
                self.send_error(500, "Swift execution timed out")
            except Exception as e:
                self.send_error(500, f"Error running Swift: {str(e)}")
        else:
            self.send_error(404, "Not found")

def run_server(port=8000):
    """Start the HTTP server"""
    # Change to web directory
    web_dir = Path(__file__).parent
    os.chdir(web_dir)
    
    server_address = ('', port)
    httpd = HTTPServer(server_address, SwiftServerHandler)
    
    print(f"🚀 Swift Learning Interface Server")
    print(f"📡 Server running at http://localhost:{port}")
    print(f"🌐 Open your browser and navigate to the URL above")
    print(f"⏹️  Press Ctrl+C to stop the server\n")
    
    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        print("\n\n✋ Server stopped")
        httpd.shutdown()

if __name__ == '__main__':
    run_server()
