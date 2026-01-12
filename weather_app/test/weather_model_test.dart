import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
// Make sure to replace 'weather_app' with your actual project name if it's different.
import 'package:weather_app/weather_model.dart';

// The main() function is the entry point for the test suite.
void main() {
  // A group is a way to organize related tests.
  group('Weather.fromJson', () {
    // A single test case.
    test('should correctly parse a realistic JSON response from OpenWeatherMap', () {
      // A realistic JSON sample for Manila from OpenWeatherMap.
      // This structure is based on the current weather data API response.
      const String manilaJsonSample = '''
      {
        "coord": {
          "lon": 120.98,
          "lat": 14.6
        },
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04n"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 299.15,
          "feels_like": 302.4,
          "temp_min": 298.71,
          "temp_max": 300.15,
          "pressure": 1009,
          "humidity": 79
        },
        "visibility": 10000,
        "wind": {
          "speed": 2.57,
          "deg": 150
        },
        "clouds": {
          "all": 75
        },
        "dt": 1673528880,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1673474946,
          "sunset": 1673516575
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // 1. Decode the JSON string into a Map.
      final Map<String, dynamic> jsonMap = json.decode(manilaJsonSample);

      // 2. Use the fromJson factory to create a Weather object.
      final weather = Weather.fromJson(jsonMap);

      // 3. Verify that the Weather object has the correct properties.
      expect(weather.id, 803);
      expect(weather.main, 'Clouds');
      expect(weather.description, 'broken clouds');
      expect(weather.icon, '04n');
      expect(weather.temp, 299.15);
      expect(weather.feelsLike, 302.4);
      expect(weather.tempMin, 298.71);
      expect(weather.tempMax, 300.15);
      expect(weather.pressure, 1009);
      expect(weather.humidity, 79);
      expect(weather.windSpeed, 2.57);
      expect(weather.windDeg, 150);
      expect(weather.cityName, 'Manila');
    });
  });
}