/// Whether [macronizedForm] matches [macronized], including macrons.
/// Ignores case.
///
/// Restores any missing suffix, such as an enclitic, from [form] before comparing.
bool isMacronizedAs(String macronized, {required String form, required String macronizedForm}) {
  final restOfForm = form.length > macronizedForm.length
      ? form.substring(macronizedForm.length)
      : '';
  return '$macronizedForm$restOfForm'.toLowerCase() == macronized.toLowerCase();
}
