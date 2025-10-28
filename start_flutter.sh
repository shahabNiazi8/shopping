#!/bin/bash

# Add Flutter to PATH
export PATH="/tmp/flutter/bin:$PATH"

echo "===== Flutter Shopping App Startup ====="
echo "Installing dependencies..."

# Install dependencies
flutter pub get --offline 2>/dev/null || flutter pub get

echo ""
echo "Starting Flutter web server on 0.0.0.0:5000..."
echo "Note: First run may take 2-3 minutes to build..."

# Run the app
exec flutter run -d web-server --web-hostname=0.0.0.0 --web-port=5000
