# Flutter LM Studio Client

A Flutter client application for interacting with LM Studio API, featuring a modern chat interface with support for local and remote LM Studio instances.

## Features

- 🤖 **Chat Interface**: Clean, modern chat UI with message history
- 🌐 **Network Support**: Connect to local or remote LM Studio instances
- ⚙️ **Settings Management**: Configure API endpoints and model settings
- 🎨 **Modern UI**: Material 3 design with light/dark theme support
- 📱 **Cross-Platform**: Runs on Android, iOS, Web, Windows, macOS, and Linux
- 🔧 **State Management**: Built with Provider for efficient state management

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK
- LM Studio running locally or accessible remotely

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/flutter_lm_studio.git
cd flutter_lm_studio
```

2. Install dependencies:
```bash
flutter pub get
```

3. Create a `.env` file in the root directory:
```env
LM_STUDIO_BASE_URL=http://localhost:1234
```

4. Run the application:
```bash
flutter run
```

## Configuration

The app uses environment variables for configuration. Create a `.env` file with:

- `LM_STUDIO_BASE_URL`: The base URL for your LM Studio instance (default: http://localhost:1234)

## Project Structure

```
lib/
├── config/           # Configuration files
├── core/            # Core functionality (models, network, exceptions)
├── features/        # Feature modules
│   ├── chat/        # Chat functionality
│   └── settings/    # Settings management
├── shared/          # Shared widgets and utilities
└── main.dart        # Application entry point
```

## Dependencies

- **dio**: HTTP client for API communication
- **provider**: State management
- **shared_preferences**: Local storage
- **flutter_markdown**: Markdown rendering
- **connectivity_plus**: Network connectivity monitoring

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.
