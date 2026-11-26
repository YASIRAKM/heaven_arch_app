import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// One column of a [RecordsTable]. [width] is required because lazily built
/// rows cannot measure each other to align.
final class RecordColumn<T> {
  const RecordColumn({
    required this.label,
    required this.width,
    required this.cell,
    this.numeric = false,
  });

  final String label;
  final double width;
  final Widget Function(BuildContext context, T row) cell;
  final bool numeric;
}

/// How a [RecordsTable] appears at medium width, which the spec sets per module.
enum RecordsMediumLayout { cards, table }

/// Lazy records list: a table on expanded and labeled cards on compact.
///
/// It fills the height it is given, so put it in an `Expanded`. The first
/// column is the card title.
class RecordsTable<T> extends StatelessWidget {
  const RecordsTable({
    required this.columns,
    required this.rows,
    required this.rowKey,
    this.emptyTitle = 'No matching records',
    this.emptyMessage = 'No records match this view. Try changing the filter.',
    this.actionLabel,
    this.onAction,
    this.mediumLayout = RecordsMediumLayout.cards,
    this.page,
    this.totalPages,
    this.onPageChanged,
    this.semanticLabel = 'Records table',
    this.nestedScroll = false,
    super.key,
  });

  final List<RecordColumn<T>> columns;
  final List<T> rows;
  final Object Function(T row) rowKey;
  final String emptyTitle;
  final String emptyMessage;
  final String? actionLabel;
  final ValueChanged<T>? onAction;
  final RecordsMediumLayout mediumLayout;
  final int? page;
  final int? totalPages;
  final ValueChanged<int>? onPageChanged;
  final String semanticLabel;

  /// Set inside a `NestedScrollView` (such as `ModulePageFrame`), so the
  /// vertical list drives the header scroll. Lists only inherit the primary
  /// controller automatically on mobile, so this sets `primary: true`.
  final bool nestedScroll;

  bool _useTable(ScreenSize size) => switch (size) {
    ScreenSize.expanded => true,
    ScreenSize.medium => mediumLayout == RecordsMediumLayout.table,
    ScreenSize.compact => false,
  };

  @override
  Widget build(BuildContext context) {
    final page = this.page;
    final totalPages = this.totalPages;
    return Column(
      children: [
        Expanded(
          child: rows.isEmpty
              ? EmptyState(title: emptyTitle, message: emptyMessage)
              : _useTable(context.screenSizeClass)
              ? _TableBody<T>(table: this)
              : _CardList<T>(table: this),
        ),
        if (page != null && totalPages != null)
          _PageFooter(
            page: page,
            totalPages: totalPages,
            onPageChanged: onPageChanged,
          ),
      ],
    );
  }
}

class _TableBody<T> extends StatefulWidget {
  const _TableBody({required this.table});

  final RecordsTable<T> table;

  @override
  State<_TableBody<T>> createState() => _TableBodyState<T>();
}

class _TableBodyState<T> extends State<_TableBody<T>> {
  static const double _actionWidth = 126;
  static const double _arrowStep = 60;

  final _horizontal = ScrollController();
  final _vertical = ScrollController();
  bool _focused = false;

  @override
  void dispose() {
    _horizontal.dispose();
    _vertical.dispose();
    super.dispose();
  }

  ScrollController? get _verticalController => widget.table.nestedScroll
      ? PrimaryScrollController.maybeOf(context)
      : _vertical;

  void _scrollBy(ScrollController? controller, double delta) {
    if (controller == null || !controller.hasClients) return;
    final position = controller.position;
    controller.jumpTo(
      (position.pixels + delta).clamp(
        position.minScrollExtent,
        position.maxScrollExtent,
      ),
    );
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowLeft) {
      _scrollBy(_horizontal, -_arrowStep);
    } else if (key == LogicalKeyboardKey.arrowRight) {
      _scrollBy(_horizontal, _arrowStep);
    } else if (key == LogicalKeyboardKey.arrowUp) {
      _scrollBy(_verticalController, -_arrowStep);
    } else if (key == LogicalKeyboardKey.arrowDown) {
      _scrollBy(_verticalController, _arrowStep);
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final table = widget.table;
    final hasAction = table.actionLabel != null;
    final declared =
        table.columns.fold<double>(0, (sum, c) => sum + c.width) +
        (hasAction ? _actionWidth : 0);
    return Semantics(
      container: true,
      label: table.semanticLabel,
      child: Focus(
        onKeyEvent: _onKey,
        onFocusChange: (focused) => setState(() => _focused = focused),
        child: DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            border: _focused
                ? Border.all(color: context.tokens.focusRing, width: 3)
                : null,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final minimum = declared < AppLayout.tableMinWidth
                  ? AppLayout.tableMinWidth
                  : declared;
              final width = minimum < constraints.maxWidth
                  ? constraints.maxWidth
                  : minimum;
              // Spare width is shared in proportion to the declared widths.
              final scale = width / declared;
              return Scrollbar(
                controller: _horizontal,
                child: SingleChildScrollView(
                  controller: _horizontal,
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: width,
                    child: Column(
                      children: [
                        _HeaderRow<T>(
                          table: table,
                          scale: scale,
                          actionWidth: _actionWidth,
                        ),
                        Expanded(
                          child: ListView.builder(
                            controller: table.nestedScroll ? null : _vertical,
                            primary: table.nestedScroll ? true : null,
                            itemCount: table.rows.length,
                            itemBuilder: (context, index) {
                              final row = table.rows[index];
                              return _TableRow<T>(
                                key: ValueKey(table.rowKey(row)),
                                table: table,
                                row: row,
                                scale: scale,
                                actionWidth: _actionWidth,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _HeaderRow<T> extends StatelessWidget {
  const _HeaderRow({
    required this.table,
    required this.scale,
    required this.actionWidth,
  });

  final RecordsTable<T> table;
  final double scale;
  final double actionWidth;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    // Flutter requires table > row > columnHeader. Data rows sit in a lazy
    // list, whose scroll node cannot be a child of a row or table role.
    return Semantics(
      container: true,
      role: SemanticsRole.table,
      child: Semantics(
        container: true,
        role: SemanticsRole.row,
        child: Container(
          constraints: const BoxConstraints(minHeight: 42),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
          ),
          child: Row(
            children: [
              for (final column in table.columns)
                SizedBox(
                  width: column.width * scale,
                  child: Semantics(
                    container: true,
                    role: SemanticsRole.columnHeader,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Text(
                        column.label,
                        textAlign: column.numeric
                            ? TextAlign.right
                            : TextAlign.left,
                        style: context.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              if (table.actionLabel != null)
                SizedBox(
                  width: actionWidth * scale,
                  child: Semantics(
                    container: true,
                    role: SemanticsRole.columnHeader,
                    label: 'Row action',
                    child: const SizedBox.shrink(),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TableRow<T> extends StatefulWidget {
  const _TableRow({
    required this.table,
    required this.row,
    required this.scale,
    required this.actionWidth,
    super.key,
  });

  final RecordsTable<T> table;
  final T row;
  final double scale;
  final double actionWidth;

  @override
  State<_TableRow<T>> createState() => _TableRowState<T>();
}

class _TableRowState<T> extends State<_TableRow<T>> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final table = widget.table;
    final scheme = context.colorScheme;
    final actionLabel = table.actionLabel;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Container(
        constraints: const BoxConstraints(minHeight: 57),
        decoration: BoxDecoration(
          color: _hovered
              ? Color.lerp(scheme.surface, scheme.surfaceContainerHigh, 0.48)
              : null,
          border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
        ),
        child: Row(
          children: [
            for (final column in table.columns)
              SizedBox(
                width: column.width * widget.scale,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  child: Align(
                    alignment: column.numeric
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: DefaultTextStyle.merge(
                      style: context.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                      child: column.cell(context, widget.row),
                    ),
                  ),
                ),
              ),
            if (actionLabel != null)
              SizedBox(
                width: widget.actionWidth * widget.scale,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: TextButton(
                      onPressed: () => table.onAction?.call(widget.row),
                      child: Text(actionLabel),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CardList<T> extends StatelessWidget {
  const _CardList({required this.table});

  final RecordsTable<T> table;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: table.semanticLabel,
      child: ListView.separated(
        primary: table.nestedScroll ? true : null,
        padding: const EdgeInsets.all(AppLayout.gutterCompact),
        itemCount: table.rows.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final row = table.rows[index];
          return _RecordCard<T>(
            key: ValueKey(table.rowKey(row)),
            table: table,
            row: row,
          );
        },
      ),
    );
  }
}

class _RecordCard<T> extends StatelessWidget {
  const _RecordCard({required this.table, required this.row, super.key});

  final RecordsTable<T> table;
  final T row;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final actionLabel = table.actionLabel;
    final title = table.columns.first;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            DefaultTextStyle.merge(
              style: context.textTheme.titleSmall,
              child: title.cell(context, row),
            ),
            for (final column in table.columns.skip(1))
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 12,
                children: [
                  Expanded(
                    child: Text(
                      column.label,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: DefaultTextStyle.merge(
                        textAlign: TextAlign.right,
                        style: context.textTheme.bodySmall,
                        child: column.cell(context, row),
                      ),
                    ),
                  ),
                ],
              ),
            if (actionLabel != null)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => table.onAction?.call(row),
                  child: Text(actionLabel),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PageFooter extends StatelessWidget {
  const _PageFooter({
    required this.page,
    required this.totalPages,
    required this.onPageChanged,
  });

  final int page;
  final int totalPages;
  final ValueChanged<int>? onPageChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final onPageChanged = this.onPageChanged;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Page $page of $totalPages',
              style: context.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Previous page',
            icon: const Icon(LucideIcons.chevronLeft, size: 16),
            onPressed: page > 1 && onPageChanged != null
                ? () => onPageChanged(page - 1)
                : null,
          ),
          IconButton(
            tooltip: 'Next page',
            icon: const Icon(LucideIcons.chevronRight, size: 16),
            onPressed: page < totalPages && onPageChanged != null
                ? () => onPageChanged(page + 1)
                : null,
          ),
        ],
      ),
    );
  }
}
