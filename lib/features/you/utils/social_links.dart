import 'package:upfler_mobile/features/profile/models/account_enums.dart';
import 'package:upfler_mobile/features/profile/models/social_profile_item.dart';

const githubBase = 'https://github.com/';
const twitterBase = 'https://x.com/';
const _urlMessage = 'Enter a full URL starting with http:// or https://';
final _httpPrefix = RegExp(r'^https?://', caseSensitive: false);

String handleToUrl(String raw, String base) {
  final value = raw.trim();
  if (_httpPrefix.hasMatch(value)) {
    return value;
  }
  if (value.contains('.') || value.contains('/')) {
    return 'https://$value';
  }
  return '$base${value.replaceFirst(RegExp(r'^@'), '')}';
}

String urlToHandle(String url, String base) {
  return url.startsWith(base) ? url.substring(base.length) : url;
}

String? validateHttpUrl(String value) {
  final uri = Uri.tryParse(value);
  final valid =
      _httpPrefix.hasMatch(value) && uri != null && uri.host.isNotEmpty;
  return valid ? null : _urlMessage;
}

Uri? openableWebUri(String url) {
  final uri = Uri.tryParse(url.trim());
  if (uri == null || uri.host.isEmpty) {
    return null;
  }
  final scheme = uri.scheme.toLowerCase();
  return scheme == 'http' || scheme == 'https' ? uri : null;
}

typedef SocialFields = ({
  String github,
  String twitter,
  String linkedin,
  String website,
});

typedef SocialBuildResult = ({List<SocialProfileItem> items, String? error});

SocialBuildResult buildSocialItems(SocialFields fields) {
  final entries = <(SocialPlatform, String, String)>[
    (
      SocialPlatform.github,
      fields.github.trim().isEmpty
          ? ''
          : handleToUrl(fields.github, githubBase),
      'GitHub',
    ),
    (
      SocialPlatform.twitter,
      fields.twitter.trim().isEmpty
          ? ''
          : handleToUrl(fields.twitter, twitterBase),
      'Twitter',
    ),
    (SocialPlatform.linkedin, fields.linkedin.trim(), 'LinkedIn'),
    (SocialPlatform.website, fields.website.trim(), 'Website'),
  ];
  final items = <SocialProfileItem>[];
  for (final (platform, url, label) in entries) {
    if (url.isEmpty) {
      continue;
    }
    final error = validateHttpUrl(url);
    if (error != null) {
      return (items: const [], error: '$label: $error');
    }
    items.add(SocialProfileItem(platform: platform, url: url));
  }
  return (items: items, error: null);
}
