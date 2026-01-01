# 🌤️ Weather App

A comprehensive weather application built with Flutter that provides accurate real-time weather information.

----

## 📱 Screenshots

<p align="center">
  <img src="https://github.com/user-attachments/assets/dd75f17a-478a-4b8e-9669-d58272ac6a47" width="200" />
  <img src="https://github.com/user-attachments/assets/97d9f75d-3fdd-4b09-b0e4-0c80e96e7584" width="200" />
  <img src="https://github.com/user-attachments/assets/3250960b-74f5-472f-b32d-b6edb028833f" width="200" />
  <img src="https://github.com/user-attachments/assets/d4549f2b-0b9e-4b76-99a0-63ffcc71b6e6" width="200" />
</p>
<p align="center">
  <img src="https://github.com/user-attachments/assets/983ec4b0-31f1-485a-99f0-b33e5d8600ef" width="200" />
  <img src="https://github.com/user-attachments/assets/e6d689f3-2c4d-4670-8052-c399fbaa380d" width="200" />
  <img src="https://github.com/user-attachments/assets/69e3d923-ab9b-4fd4-9740-cf81652f363e" width="200" />
</p>

---

## ✨ Features

- 🌡️ Display current temperature and forecasts
- 📍 Automatic location detection
- 🔍 Search for different cities
- 🌅 Sunrise and sunset information
- 💨 Wind speed and humidity data
- 📊 Multi-day weather forecasts
- 🎨 Elegant and user-friendly interface
- 🌙 Dark mode support (optional)

## 🛠️ Technologies Used

- **Framework**: Flutter
- **Language**: Dart
- **API**: [API name - e.g., OpenWeatherMap]
- **State Management**: [Provider / Bloc / GetX]
- **Architecture**: [Clean Architecture / MVVM]

## 📋 Requirements

- Flutter SDK: `>=3.0.0`
- Dart SDK: `>=3.0.0`
- Android Studio / VS Code
- Android or iOS device or emulator

## 🚀 Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/mohamadnafe14-arch/Weather-App.git
cd Weather-App
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Set Up API Key

Get your API key from [Weather API website]

Create a `.env` file in the root directory and add your key:

```
WEATHER_API_KEY=your_api_key_here
```

### 4. Run the App

```bash
flutter run
```

## 📦 Packages Used

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0                    # API requests
  geolocator: ^10.1.0             # Location detection
  provider: ^6.1.0                # State management
  intl: ^0.18.0                   # Date formatting
  cached_network_image: ^3.3.0   # Image caching
```

## 📁 Project Structure

```
lib/
├── main.dart
├── models/              # Data models
│   ├── weather_model.dart
│   └── forecast_model.dart
├── services/            # API services
│   ├── weather_service.dart
│   └── location_service.dart
├── screens/             # App screens
│   ├── home_screen.dart
│   ├── search_screen.dart
│   └── details_screen.dart
├── widgets/             # Reusable components
│   ├── weather_card.dart
│   ├── forecast_item.dart
│   └── temperature_display.dart
└── utils/               # Helper utilities
    ├── constants.dart
    └── helpers.dart
```

## 🎯 Upcoming Features

- [ ] Add severe weather notifications
- [ ] Save favorite cities
- [ ] Multi-language support (Arabic/English)
- [ ] Weather forecast charts
- [ ] Share weather status on social media
- [ ] Home screen widget

## 🤝 Contributing

Contributions are always welcome! To contribute:

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the [MIT License](LICENSE)

## 👨‍💻 Developer

**Mohamad Nafe**

- GitHub: [@mohamadnafe14-arch](https://github.com/mohamadnafe14-arch)
- Email: [mohamadnafe14@gmail.com]

## 🙏 Acknowledgments

- Thanks to [Weather API Provider] for providing weather data
- Flutter Community for support and helpful resources
- All contributors to this project

## 📞 Contact and Support

If you encounter any issues or have suggestions, feel free to open an Issue on GitHub or contact me directly.

---

⭐ If you like the project, don't forget to give it a star on GitHub!

**Made with ❤️ using Flutter**
