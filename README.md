
# Movies Feature (Flutter Module)

## Setup
1. Replace `YOUR_API_KEY` in `lib/core/api_service.dart` with your TMDB API key.
2. Run:
   ```bash
   flutter pub get
   flutter run
   ```

## Android / iOS Integration
Use MethodChannel name: `movie_channel` and method `selected_movie` to receive selected movie in native.
