import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/profile/models/account_enums.dart';
import 'package:upfler_mobile/features/you/utils/social_links.dart';

void main() {
  group('handleToUrl', () {
    test('keeps full http URLs', () {
      expect(
        handleToUrl('HTTP://github.com/ada', githubBase),
        'HTTP://github.com/ada',
      );
    });

    test('prefixes bare domains with https', () {
      expect(
        handleToUrl('example.com/me', githubBase),
        'https://example.com/me',
      );
    });

    test('builds a URL from a handle, stripping @', () {
      expect(handleToUrl(' @ada ', twitterBase), 'https://x.com/ada');
    });
  });

  test('urlToHandle strips the base and keeps other URLs', () {
    expect(urlToHandle('https://github.com/ada', githubBase), 'ada');
    expect(
      urlToHandle('https://other.dev/ada', githubBase),
      'https://other.dev/ada',
    );
  });

  group('buildSocialItems', () {
    test('skips blank fields and maps platforms', () {
      final result = buildSocialItems((
        github: 'ada',
        twitter: '',
        linkedin: ' https://linkedin.com/in/ada ',
        website: '',
      ));
      expect(result.error, isNull);
      expect(result.items.map((i) => (i.platform, i.url)).toList(), [
        (SocialPlatform.github, 'https://github.com/ada'),
        (SocialPlatform.linkedin, 'https://linkedin.com/in/ada'),
      ]);
    });

    test('reports the first invalid URL with its label', () {
      final result = buildSocialItems((
        github: '',
        twitter: '',
        linkedin: '',
        website: 'ftp://example.com',
      ));
      expect(result.items, isEmpty);
      expect(
        result.error,
        'Website: Enter a full URL starting with http:// or https://',
      );
    });
  });

  test('openableWebUri only allows http and https links with a host', () {
    expect(openableWebUri('https://github.com/ada'), isNotNull);
    expect(openableWebUri('HTTP://example.com'), isNotNull);
    expect(openableWebUri('javascript:alert(1)'), isNull);
    expect(openableWebUri('tel:+123'), isNull);
    expect(openableWebUri('file:///etc/passwd'), isNull);
    expect(openableWebUri('upfler://auth?code=x'), isNull);
    expect(openableWebUri('https://'), isNull);
    expect(openableWebUri('not a url'), isNull);
  });
}
