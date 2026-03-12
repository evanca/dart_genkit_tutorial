import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:schemantic/schemantic.dart';

void main() async {
  final ai = Genkit(plugins: [googleAI()]);

  final helloGemini = ai.defineFlow(
    name: 'helloGemini',
    inputSchema: SchemanticType.string(),
    outputSchema: SchemanticType.string(),
    fn: (String input, _) async {
      final response = await ai.generate(
        model: googleAI.gemini('gemini-2.5-flash'),
        prompt: 'The user said: $input. Say hello to them!',
      );

      return response.text;
    },
  );

  final avatarGenerator = ai.defineFlow(
    name: 'avatarGenerator',
    inputSchema: SchemanticType.string(),
    outputSchema: Media.$schema,
    fn: (String description, _) async {
      final response = await ai.generate(
        model: googleAI.gemini('gemini-2.5-flash-image'),
        prompt:
            'Generate a cute 3d clay avatar based on this description: $description.',
      );

      if (response.media == null) {
        throw Exception('Error generating image');
      }

      return response.media!;
    },
  );

  // Run with: genkit start -- dart run backend/main.dart
  // Stop with: Ctrl+C
  // Clean cache with: rm -rf .dart_tool/hooks_runner && dart pub get
  print('Backend running with Dart Genkit! Whoop whoop!');
}