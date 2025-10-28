#!/bin/bash
export PATH="/tmp/flutter/bin:$PATH"
cd /home/runner/workspace
echo "Installing Flutter dependencies..."
flutter pub get
echo "Dependencies installed!"
