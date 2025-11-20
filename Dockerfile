# Dockerfile for building Electron app for Windows
FROM node:18-bullseye

# Install Wine and dependencies for building Windows apps on Linux
RUN dpkg --add-architecture i386 && \
    apt-get update && \
    apt-get install -y \
    wine \
    wine32 \
    wine64 \
    && apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy application files
COPY . .

# Create build directory for icon
RUN mkdir -p build

# Build the application for Windows
RUN npm run build

# The output will be in /app/dist
# Create a volume mount point for output
VOLUME ["/app/dist"]

# Default command to copy built files to output
CMD ["sh", "-c", "echo 'Build completed! Output files:' && ls -lh /app/dist/ && cp -r /app/dist/* /output/ 2>/dev/null || echo 'Note: Mount /output volume to copy files out'"]
