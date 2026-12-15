# Word Pronunciation API - Dart/Flutter Client

Word Pronunciation is a pronunciation API that retrieves the phonetic pronunciation of any English word in ARPAbet format. Pass a word to receive its phonetic transcription for speech synthesis, dictionaries, or language tools.

[![pub package](https://img.shields.io/pub/v/apiverve_wordpronunciation.svg)](https://pub.dev/packages/apiverve_wordpronunciation)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Word Pronunciation API](https://apiverve.com/marketplace/wordpronunciation?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_wordpronunciation: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_wordpronunciation/apiverve_wordpronunciation.dart';

void main() async {
  final client = WordpronunciationClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'word': 'hello'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "word": "hello",
    "pronounciation": "HH AH0 L OW1",
    "ipa": "həˈloʊ",
    "pronunciations": [
      {
        "arpabet": "HH AH0 L OW1",
        "ipa": "həˈloʊ"
      },
      {
        "arpabet": "HH EH0 L OW1",
        "ipa": "hɛˈloʊ"
      }
    ],
    "derivedFrom": null
  }
}
```

## API Reference

- **API Home:** [Word Pronunciation API](https://apiverve.com/marketplace/wordpronunciation?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/wordpronunciation](https://docs.apiverve.com/ref/wordpronunciation?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
