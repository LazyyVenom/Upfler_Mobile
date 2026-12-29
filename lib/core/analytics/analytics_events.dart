abstract final class AnalyticsEvents {
  static const habitLogged = 'habit_logged';
  static const habitLogUndone = 'habit_log_undone';
  static const habitAdopted = 'habit_adopted';
  static const habitAttached = 'habit_attached';
  static const taskCompleted = 'task_completed';
  static const taskCreated = 'task_created';
  static const focusSessionStarted = 'focus_session_started';
  static const focusSessionCompleted = 'focus_session_completed';
  static const postCreated = 'post_created';
  static const learningCreated = 'learning_created';
  static const goalCreated = 'goal_created';
  static const userFollowed = 'user_followed';
  static const userUnfollowed = 'user_unfollowed';
  static const reactionAdded = 'reaction_added';
  static const commentCreated = 'comment_created';
  static const mentionInserted = 'mention_inserted';
  static const userLoggedIn = 'user_logged_in';
  static const userLoggedOut = 'user_logged_out';
  static const failureShown = 'failure_shown';
  static const petAdopted = 'pet_adopted';
  static const avatarSaved = 'avatar_saved';
}

abstract final class AnalyticsProps {
  static const environment = 'environment';
  static const platform = 'platform';
  static const appVersion = 'app_version';
  static const username = 'username';
  static const method = 'method';
  static const templateId = 'template_id';
  static const source = 'source';
  static const hasDueDate = 'has_due_date';
  static const taskId = 'task_id';
  static const mode = 'mode';
  static const durationMin = 'duration_min';
  static const hasHabit = 'has_habit';
  static const earlyStop = 'early_stop';
  static const surface = 'surface';
  static const kind = 'kind';
  static const hasAttachment = 'has_attachment';
  static const attachmentCount = 'attachment_count';
  static const publishingType = 'publishing_type';
  static const type = 'type';
  static const speciesId = 'species_id';
  static const httpMethod = 'http_method';
  static const path = 'path';
  static const status = 'status';
  static const mentionCount = 'mention_count';
}

abstract final class LoginMethods {
  static const google = 'google';
  static const apple = 'apple';
  static const password = 'password';
}

abstract final class AttachSurfaces {
  static const focus = 'focus';
}

abstract final class FollowSources {
  static const suggested = 'suggested';
  static const profile = 'profile';
  static const followList = 'follow_list';
  static const near = 'near';
}

enum HabitLogSource { ring, sheet, row, detail }

enum LearningSource { form, post }
