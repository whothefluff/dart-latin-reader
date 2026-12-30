import 'package:material_ui/material_ui.dart';

import '../../widget/page_scaffold.dart';
import 'common.dart';

class const NumeralReadingsPage(
  final String expansion, {
  super.key,
  required final bool matchMacrons,
}) extends StatelessWidget {
  //
  @override
  Widget build(context) => SafeBodyScaffold(
    appBar: AppBar(title: Text(expansion)),
    body: NumeralReadingsView(expansion: expansion, matchMacrons: matchMacrons),
  );
  //
}
