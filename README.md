# WinBee Electron App

A cross-platform desktop application built with Electron, designed for Windows with Docker build support.

## Features

- Modern Electron application
- Docker-based build system
- Windows executable (.exe) generation
- Ready for future Mac and Linux support
- Clean, responsive UI

## Prerequisites

- Docker or Podman installed on your system

## Building the App

### Option 1: Using the Build Script (Recommended)

```bash
chmod +x build.sh
./build.sh
```

The script will:
- Auto-detect Docker or Podman
- Build the Docker image
- Compile the Electron app for Windows
- Output the .exe file to `./dist/`

### Option 2: Using Docker Compose

```bash
docker-compose up --build
```

Or with Podman:

```bash
podman-compose up --build
```

### Option 3: Manual Docker Build

```bash
# Build the image
docker build -t winbee-electron-builder .

# Run the build
docker run --rm -v $(pwd)/dist:/output winbee-electron-builder
```

Or with Podman:

```bash
# Build the image
podman build -t winbee-electron-builder .

# Run the build
podman run --rm -v $(pwd)/dist:/output winbee-electron-builder
```

## Output

After building, you'll find the Windows executable in:
```
./dist/WinBee Setup 1.0.0.exe
```

## Development

To run the app in development mode (requires Node.js):

```bash
npm install
npm start
```

## Project Structure

```
winbee/
├── main.js           # Electron main process
├── index.html        # App UI
├── renderer.js       # Renderer process logic
├── styles.css        # App styles
├── package.json      # Dependencies and build config
├── Dockerfile        # Docker build configuration
├── docker-compose.yml # Docker Compose configuration
├── build.sh          # Build script
└── dist/             # Build output (generated)
```

## Future Plans

- Mac build support (DMG)
- Linux build support (AppImage, DEB)
- Auto-update functionality
- More features!

## License

MIT
