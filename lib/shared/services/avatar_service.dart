import 'package:genkit/client.dart';
import 'package:schemantic/schemantic.dart';

class AvatarService {
  final _action = defineRemoteAction(
    url: '<your-backend-url>/avatarGenerator',
    inputSchema: SchemanticType.string(),
    outputSchema: Media.$schema,
  );

  Future<Media> generateAvatar(String description) async {
    return _action(input: description);
  }
}
