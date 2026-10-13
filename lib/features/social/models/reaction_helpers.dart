import 'package:upfler_mobile/features/social/models/reaction_type.dart';
import 'package:upfler_mobile/features/social/models/reactions_summary.dart';
import 'package:upfler_mobile/features/social/models/user_reactions.dart';

extension ReactionsSummaryCounts on ReactionsSummary {
  int countOf(ReactionType type) => switch (type) {
    ReactionType.fire => fire,
    ReactionType.clap => clap,
    ReactionType.rocket => rocket,
    ReactionType.inspired => inspired,
  };

  ReactionsSummary withCount(ReactionType type, int value) => switch (type) {
    ReactionType.fire => copyWith(fire: value),
    ReactionType.clap => copyWith(clap: value),
    ReactionType.rocket => copyWith(rocket: value),
    ReactionType.inspired => copyWith(inspired: value),
  };
}

extension UserReactionsFlags on UserReactions {
  bool isOn(ReactionType type) => switch (type) {
    ReactionType.fire => fire,
    ReactionType.clap => clap,
    ReactionType.rocket => rocket,
    ReactionType.inspired => inspired,
  };

  UserReactions withFlag(ReactionType type, bool value) => switch (type) {
    ReactionType.fire => copyWith(fire: value),
    ReactionType.clap => copyWith(clap: value),
    ReactionType.rocket => copyWith(rocket: value),
    ReactionType.inspired => copyWith(inspired: value),
  };
}
