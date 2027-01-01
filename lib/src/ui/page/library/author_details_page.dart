import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../component/library/author_details_api.dart';
import '../../router/config.dart';
import '../../widget/page_scaffold.dart';
import '../../widget/show_error.dart';
import '../../widget/show_loading.dart';

class const AuthorDetailsPage(
  final String authorId, {
  super.key,
}) extends ConsumerWidget {
  //
  @override
  Widget build(context, ref) {
    final authorDetailsAsync = ref.watch(authorDetailsProvider(authorId));
    return SafeBodyScaffold(
      appBar: AppBar(
        title: authorDetailsAsync.maybeWhen(
          data: (authorDetails) => Text(authorDetails?.name ?? ''),
          orElse: () => const Text('My App'),
        ),
      ),
      body: authorDetailsAsync.when(
        data: (authorDetails) =>
            authorDetails == null ? const _AuthorWithoutAWork() : worksList(context, authorDetails),
        loading: showLoading,
        error: showError(ref, authorDetailsProvider(authorId)),
      ),
    );
  }

  Widget worksList(BuildContext context, AuthorDetails authorDetails) {
    final allItems = [
      authorItem(context, authorDetails),
      ...workItems(context, authorDetails),
    ];
    return ListView.builder(
      itemCount: allItems.length,
      itemBuilder: (context, index) => allItems[index],
    );
  }

  Iterable<ListTile> workItems(BuildContext context, AuthorDetails authorDetails) =>
      authorDetails.works.map(
        (work) => ListTile(
          title: Row(
            children: [
              Expanded(child: Text(work.name)),
              Text('${(work.numberOfWords / 1000).round()}k words'),
            ],
          ),
          onTap: () async {
            await AuthorWorkDetailsRoute(authorDetails.id, work.id).push<void>(context);
          },
        ),
      );

  Widget authorItem(BuildContext context, AuthorDetails author) => Padding(
    padding: const EdgeInsets.all(8.0),
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Wrap(
          alignment: WrapAlignment.spaceAround,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            authorImage(author.image),
            aboutAuthor(context, author.about),
          ],
        ),
      ),
    ),
  );

  Padding authorImage(Uint8List image) => Padding(
    padding: const EdgeInsets.all(8.0),
    child: Image.memory(
      image,
      filterQuality: .high,
      isAntiAlias: true,
      height: 200,
    ),
  );

  Padding aboutAuthor(BuildContext context, String about) => Padding(
    padding: const EdgeInsets.all(8.0),
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 800),
      child: RichText(
        text: TextSpan(
          text: about,
          style: DefaultTextStyle.of(context).style,
        ),
      ),
    ),
  );
  //
}

/// Stands in for an author whose last work has gone to another one.
class const _AuthorWithoutAWork() extends StatelessWidget {
  //
  @override
  Widget build(context) => const Center(
    child: Padding(
      padding: EdgeInsets.all(24),
      child: Text('This author has no work in the library any more.', textAlign: .center),
    ),
  );
  //
}
