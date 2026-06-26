# The Great Canadian Road Trip

A fun, educational Flutter app that turns family road trips across Canada into an interactive trivia game!

## 🎮 How It Works

1. **GPS-Powered Triggers**: As you drive across Canada, the app uses your phone's GPS to detect when you're near famous landmarks, cities, or natural wonders.

2. **Geo-Locked Questions**: When you approach a location (like the CN Tower, Niagara Falls, or Banff), a trivia question pops up about that specific place!

3. **Earn Gas Miles**: Answer correctly to earn virtual "gas miles" - the more you know about Canada, the further you can travel on your digital map!

4. **Unlock Destinations**: Use your gas miles to unlock new destinations on your road trip map, from Toronto to Vancouver and everywhere in between!

## ✨ Features

- **8 Sample Locations** with kid-friendly trivia questions
- **Interactive Map** showing unlocked destinations across Canada
- **Gas Miles Reward System** to motivate learning
- **Fun Facts** after each question to educate while playing
- **Progress Persistence** - your gas miles are saved automatically
- **Beautiful UI** with smooth animations and intuitive design

## 🗺️ Included Destinations

- Toronto (CN Tower)
- Niagara Falls
- Ottawa (Parliament Hill)
- Quebec City
- Montreal
- Winnipeg
- Calgary
- Banff National Park
- Vancouver (Stanley Park)

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.0.0 or higher
- iOS/Android device with GPS capabilities

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Configure location permissions:

   **For Android** (`android/app/src/main/AndroidManifest.xml`):
   ```xml
   <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
   <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
   ```

   **For iOS** (`ios/Runner/Info.plist`):
   ```xml
   <key>NSLocationWhenInUseUsageDescription</key>
   <string>We need your location to trigger trivia questions at Canadian landmarks!</string>
   <key>NSLocationAlwaysUsageDescription</key>
   <string>We need your location to trigger trivia questions at Canadian landmarks!</string>
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## 📱 How to Play

1. **Start Your Journey**: Launch the app and grant location permissions
2. **Drive Around**: As you travel, the app will detect nearby landmarks
3. **Answer Questions**: When a trivia popup appears, select your answer
4. **Earn Rewards**: Correct answers give you gas miles
5. **Unlock New Places**: Watch your map fill up as you unlock destinations!

## 🛠️ Tech Stack

- **Flutter** - Cross-platform mobile framework
- **Provider** - State management
- **Geolocator** - GPS location services
- **Flutter Map** - Interactive mapping
- **Shared Preferences** - Local data persistence

## 🎯 Future Enhancements

- [ ] Add more Canadian landmarks and questions
- [ ] Multiplayer mode for multiple kids in the car
- [ ] Offline mode for areas without internet
- [ ] Custom road trip routes
- [ ] Achievement badges and rewards
- [ ] Audio narration for younger kids
- [ ] Photo challenges at destinations
- [ ] Integration with real-world travel tracking

## 👨‍👩‍👧‍👦 Perfect For

- Family road trips across Canada
- Educational travel experiences
- Teaching kids about Canadian geography and history
- Long car rides made fun and interactive

## 📄 License

This project is open source and available for educational purposes.

---

**Safe travels and happy learning! 🍁🚗**
