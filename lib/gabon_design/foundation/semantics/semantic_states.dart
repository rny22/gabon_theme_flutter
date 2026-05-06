/// États UI sémantiques récurrents.
///
/// Très utile pour documenter et aligner les composants.
enum GabonViewState {
  loading,
  empty,
  success,
  error,
}

enum GabonInteractiveState {
  normal,
  hover,
  focused,
  pressed,
  disabled,
  selected,
}