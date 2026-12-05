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
