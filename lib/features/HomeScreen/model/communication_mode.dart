/// The two ways the app can take input, as the toggle at the top of the home
/// screen: by touch, or by talking.
///
/// Only the user's choice is stored here. The voice channel itself is not
/// connected yet, so the controller says so when it is picked.
enum CommunicationMode {
  touch('ب اللمس'),
  talk('ب التكلم');

  const CommunicationMode(this.label);

  /// Chip label, exactly as written in the design.
  final String label;
}
