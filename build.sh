
#!/bin/bash
set -e

echo "Installing Flutter..."

git clone https://github.com/flutter/flutter.git --depth 1 -b stable "$HOME/flutter"

export PATH="$HOME/flutter/bin:$PATH"

flutter --version
flutter config --enable-web

echo "Getting project dependencies..."
flutter pub get

echo "Building Haritham for web..."
flutter build web --release

echo "Build completed successfully!"
