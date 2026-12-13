/// How far the user is with a game. Stored by [name], so a value must never
/// be renamed without a database migration.
enum PlayStatus {
  notStarted,
  playing,
  completed,
  onHold,
  dropped;

  /// The status with this [name], or [notStarted] for an unknown value.
  static PlayStatus fromName(String? name) {
    for (final status in values) {
      if (status.name == name) return status;
    }
    return notStarted;
  }
}
