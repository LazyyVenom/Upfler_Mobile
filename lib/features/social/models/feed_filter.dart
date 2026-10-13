enum FeedFilter { all, interests, following, myLogs }

extension FeedFilterWire on FeedFilter {
  String get wire => switch (this) {
    FeedFilter.all => 'all',
    FeedFilter.interests => 'interests',
    FeedFilter.following => 'following',
    FeedFilter.myLogs => 'my_logs',
  };
}
