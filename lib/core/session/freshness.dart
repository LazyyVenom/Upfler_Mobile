const userDataFreshFor = Duration(seconds: 60);

bool isStale(DateTime? fetchedAt, DateTime now) =>
    fetchedAt == null || now.difference(fetchedAt) >= userDataFreshFor;
