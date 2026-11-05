abstract final class AnalyticsEvents {
  static const habitLogged = 'habit_logged';
  static const taskCompleted = 'task_completed';
  static const taskCreated = 'task_created';
  static const focusSessionCompleted = 'focus_session_completed';
  static const postCreated = 'post_created';
  static const learningCreated = 'learning_created';
  static const goalCreated = 'goal_created';
  static const userFollowed = 'user_followed';
  static const reactionAdded = 'reaction_added';
  static const userLoggedIn = 'user_logged_in';
}

enum HabitLogSource { ring, sheet, row }
