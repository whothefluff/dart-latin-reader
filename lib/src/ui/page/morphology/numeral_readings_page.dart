import 'package:intl/intl.dart' show NumberFormat;
import 'package:material_ui/material_ui.dart';

import '../../../component/library/printed_numeral.dart';
import '../../widget/page_scaffold.dart';
import 'common.dart';

class const NumeralReadingsPage(
  final String expansion, {
  super.key,
  required final bool matchMacrons,

  /// `null` for an expansion that stands for several tokens
  final PrintedNumeral? printedNumeral,
}) extends StatelessWidget {
  //
  @override
  Widget build(context) => SafeBodyScaffold(
    appBar: AppBar(
      title: Text(
        switch (printedNumeral) {
          PrintedNumeral(:final letters, :final value) =>
            '$letters = ${_numberFormat(context).format(value)}',
          null => expansion,
        },
      ),
    ),
    body: Column(
      crossAxisAlignment: .stretch,
      children: [
        if (printedNumeral != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(expansion, style: TextTheme.of(context).titleMedium),
          ),
        Expanded(
          child: NumeralReadingsView(expansion: expansion, matchMacrons: matchMacrons),
        ),
      ],
    ),
  );

  NumberFormat _numberFormat(BuildContext context) =>
      NumberFormat.decimalPattern(Localizations.localeOf(context).toString());
  //
}
