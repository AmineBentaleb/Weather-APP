
import 'package:flutter_test/flutter_test.dart';
import 'package:theodo_weather/app/presentation/screens/app_widget.dart';
import 'package:theodo_weather/core/config/environment.dart';

void main() {
  testWidgets('Weather app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const WeatherAppWidget());

    expect(find.text('Weather App'), findsOneWidget);
    expect(find.text('Environment: ${Environment.flavor.readableName}'), findsOneWidget);
    expect(find.text('API Base URL: ${Environment.flavor.baseUrl}'), findsOneWidget);
  });
}
