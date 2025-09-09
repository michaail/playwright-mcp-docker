# Playwright MCP on Docker & VNC

This project provides an environment to run Playwright MCP in **WebUI mode** (not headless) **inside a Docker container**, allowing you to view and interact with the browser via VNC.

## Features 🚀

- **Run Playwright MCP in WebUI mode inside a Docker container**  
  Not headless—control and view the actual browser UI running in a container.

- **Easy setup with Docker containers**  
  All required environments are built and isolated with Docker.

- **View browser UI via VNC/noVNC**  
  Access and control the browser screen inside the container through VNC/noVNC.

### Screenshot

![screen_shot1](img/screen_shot1.png)
![screen_shot2](img/screen_shot2.gif)

## Usage

1. Install Docker.
2. Start the container with `docker compose up`.
3. Open your browser and go to `http://localhost:6901` to view the browser UI via noVNC running in the Docker container.
4. Configure your MCP Client (such as VS Code, Cline, Claude Code, etc.)  
   Set the MCP server URL to `http://localhost:8831/sse` in your client's settings to connect to Playwright MCP running in Docker.

### MCP Client Configuration

To connect your MCP client, use the following sample configuration:

```json
{
  "mcpServers": {
    "playwright-mcp-remote": {
      "disabled": false,
      "timeout": 30,
      "url": "http://localhost:8831/sse",
      "type": "sse"
    }
  }
}
```

### Playwright MCP Configuration File

To customize Playwright MCP, edit `config/config.json`.  

Example:

```json
{
  "browser": {
    "browserName": "chromium",
    "launchOptions": {
      "executablePath": "/usr/local/bin/chrome-wrapper.sh"
    },
    "contextOptions": {
      "viewport": {
        "width": 1920,
        "height": 1080
      }
    }
  },
  "server": {
    "host": "0.0.0.0",
    "port": 8831
  },
  "outputDir": "/config/output",
  "imageResponses": "omit"
}
```

For more details, see the [official documentation](https://github.com/microsoft/playwright-mcp?tab=readme-ov-file#configuration-file).


### docker-compose.yml

#### Environment Variables

You can customize the container behavior using the following environment variables in `docker-compose.yml`:

```yaml
environment:
  - VNC_RESOLUTION=1920x1080
  - PLAYWRIGHT_VIEWPORT_SIZE=1920,1080
  - VNC_PASSWORD=secret
  - NOVNC_PORT=6901
```

- **VNC_RESOLUTION**: Sets the resolution for the VNC server (**desktop size**, default: `1280x720`). Example: `1920x1080`.
- **PLAYWRIGHT_VIEWPORT_SIZE**: Sets the viewport size for the Playwright browser (**browser window size**, default: `1024,720`). Example: `1920,1080`.
- **VNC_PASSWORD**: Sets the password for VNC access. If not set, VNC authentication is disabled (no password required).
- **NOVNC_PORT**: Changes the port for noVNC (default: `6901`). If you modify this value, you must also update the corresponding port mapping in the `ports` section:
  ```yaml
  ports:
    - "6901:6901" # noVNC
  ```

## License

MIT License

```
MIT License

Copyright (c) 2025 moyashi

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
