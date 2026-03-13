import 'dart:io';
import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:genkit_shelf/genkit_shelf.dart';
import 'package:schemantic/schemantic.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_cors_headers/shelf_cors_headers.dart';
import 'package:shelf_router/shelf_router.dart';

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

  // Router() creates a request router that maps URLs to handlers:
  final router = Router()
    ..post('/avatarGenerator', shelfHandler(avatarGenerator));

  // A chain of middleware + a final handler:
  final handler = Pipeline()
      .addMiddleware(corsHeaders())
      .addHandler(router.call);

  // Binds to 0.0.0.0:$PORT for Cloud Run, falls back to localhost:3400 locally.
  final port = int.tryParse(Platform.environment['PORT'] ?? '') ?? 3400;
  final host = Platform.environment.containsKey('PORT')
      ? InternetAddress.anyIPv4
      : 'localhost';
  await io.serve(handler, host, port);

  print('Backend running with Dart Genkit! Whoop whoop!');
}