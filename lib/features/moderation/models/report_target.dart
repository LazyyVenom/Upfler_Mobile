sealed class ReportTarget {
  const ReportTarget();
}

class PostReportTarget extends ReportTarget {
  const PostReportTarget(this.postId);

  final String postId;
}

class UserReportTarget extends ReportTarget {
  const UserReportTarget(this.username);

  final String username;
}

class CommentReportTarget extends ReportTarget {
  const CommentReportTarget(this.commentId);

  final String commentId;
}
