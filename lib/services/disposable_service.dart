/// Mixin for services that hold resources (timers, subscriptions)
/// and must be explicitly disposed.
mixin DisposableService {
  void dispose();
}
