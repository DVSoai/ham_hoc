import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/di/injector.dart';
import '../../../../app/router/app_router.dart';
import '../../../../common/widgets/app_toast.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/domain/entities/study_word.dart';
import '../../domain/repositories/deck_library_repository.dart';
import '../bloc/deck_library_cubit.dart';
import '../bloc/deck_library_state.dart';

@RoutePage()
class DeckLibraryPage extends StatelessWidget {
  const DeckLibraryPage({super.key, required this.course, required this.words});
  final Course course;
  final List<StudyWord> words;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => DeckLibraryCubit(sl<DeckLibraryRepository>(), course),
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      backgroundPainter: const LearningWaves(),
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(title: 'Bộ thẻ học'),
          useSafeArea: true,
          body: BlocBuilder<DeckLibraryCubit, DeckLibraryState>(
            builder: (context, state) {
              final cubit = context.read<DeckLibraryCubit>();
              final collection = cubit.catalog;
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  LearningCard(
                    child: Column(
                      children: [
                        _DeckTile('Danh sách hiện tại', words),
                        _DeckTile('Từ đã lưu ☆', cubit.savedWords),
                        _DeckTile('Từ có ghi chú', cubit.notedWords),
                        for (final deck in state.library.decks)
                          _DeckTile(deck.name, cubit.wordsFor(deck)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: collection.isEmpty
                        ? null
                        : () => _createDeck(context, cubit, collection),
                    icon: const Icon(LucideIcons.plus),
                    label: const Text('Tạo bộ thẻ'),
                  ),
                  const SizedBox(height: 12),
                  for (final word in collection)
                    ListTile(
                      title: Text('${word.word} · ${word.meaning}'),
                      subtitle: state.library.notes.containsKey(word.id)
                          ? Text(state.library.notes[word.id]!)
                          : null,
                      leading: IconButton(
                        tooltip: 'Lưu ${word.word}',
                        icon: Icon(
                          state.library.saved.contains(word.id)
                              ? LucideIcons.bookmarkCheck
                              : LucideIcons.bookmark,
                        ),
                        onPressed: () => cubit.toggleSaved(word.id),
                      ),
                      trailing: IconButton(
                        tooltip: 'Ghi chú ${word.word}',
                        icon: const Icon(LucideIcons.pencil),
                        onPressed: () => _editNote(
                          context,
                          cubit,
                          word,
                          state.library.notes[word.id],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    ),
  );

  Future<void> _editNote(
    BuildContext context,
    DeckLibraryCubit cubit,
    StudyWord word,
    String? existing,
  ) async {
    var note = existing ?? '';
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Ghi chú · ${word.word}'),
        content: TextFormField(
          initialValue: existing,
          minLines: 2,
          maxLines: 4,
          onChanged: (value) => note = value,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
    if (context.mounted && saved == true) cubit.saveNote(word.id, note);
  }

  Future<void> _createDeck(
    BuildContext context,
    DeckLibraryCubit cubit,
    List<StudyWord> collection,
  ) async {
    var name = '';
    cubit.clearSelection();
    await showDialog<void>(
      context: context,
      builder: (context) => BlocProvider.value(
        value: cubit,
        child: AlertDialog(
          scrollable: true,
          title: const Text('Tạo bộ thẻ'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: const InputDecoration(labelText: 'Tên bộ thẻ'),
                onChanged: (value) => name = value,
              ),
              for (final word in collection)
                BlocSelector<DeckLibraryCubit, DeckLibraryState, bool>(
                  selector: (state) => state.selected.contains(word.id),
                  builder: (context, selected) => CheckboxListTile(
                    title: Text(word.word),
                    subtitle: Text(word.meaning),
                    value: selected,
                    onChanged: (_) => cubit.toggleSelection(word.id),
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Hủy'),
            ),
            FilledButton(
              onPressed: () {
                if (cubit.createDeck(name, collection)) {
                  Navigator.of(context).pop();
                } else {
                  AppToast.warning('Nhập tên và chọn ít nhất một từ.');
                }
              },
              child: const Text('Tạo'),
            ),
          ],
        ),
      ),
    );
    if (context.mounted) cubit.clearSelection();
  }
}

class _DeckTile extends StatelessWidget {
  const _DeckTile(this.title, this.words);
  final String title;
  final List<StudyWord> words;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: const Icon(LucideIcons.layers),
    title: Text(title),
    subtitle: Text('${words.length} từ'),
    enabled: words.isNotEmpty,
    onTap: words.isEmpty
        ? null
        : () => context.router.push(DeckStudyRoute(title: title, words: words)),
  );
}
