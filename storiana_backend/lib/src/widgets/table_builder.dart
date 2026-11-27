import 'dart:ui';

import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/shortcuts.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// The type of a function which will build a table cell.
typedef TableCellBuilder = TableCell Function(
  int rowIndex,
  FocusNode focusNode,
);

/// A column in a [TableBuilder].
class TableBuilderColumn {
  /// Create an instance.
  const TableBuilderColumn({
    required this.header,
    required this.cellBuilder,
    this.headerBuilder = Text.new,
    this.includeReaderShortcuts = true,
  });

  /// The text to show as the header of this column.
  ///
  /// The [header] will be run through [headerBuilder] to build a [Widget].
  final String header;

  /// The builder to build cells in this column.
  ///
  /// The `rowIndex` will start counting from 0, for the first row. The header
  /// row will already have been built.
  final TableCellBuilder cellBuilder;

  /// The function to use to build the header widget from [header].
  ///
  /// By default, [headerBuilder] uses [Text.new].
  final Widget Function(String name) headerBuilder;

  /// Whether to include CTRL/CMD+C to read the header of this column, and CTRL/CMD+R to read the row number.
  final bool includeReaderShortcuts;
}

/// A widget for building a flutter [Table] from [columns].
class TableBuilder extends StatefulWidget {
  /// Create an instance.
  const TableBuilder({
    required this.columns,
    required this.rowCount,
    this.columnWidths,
    this.defaultColumnWidth = const FlexColumnWidth(),
    this.textDirection,
    this.border,
    this.defaultVerticalAlignment = TableCellVerticalAlignment.top,
    this.textBaseline,
    this.headerRowDecoration,
    this.rowDecoration,
    super.key,
  });

  /// The columns to use.
  final List<TableBuilderColumn> columns;

  /// The number of rows (excluding headings) which should be built.
  final int rowCount;

  /// Column widths.
  final Map<int, TableColumnWidth>? columnWidths;

  /// The default column width.
  final TableColumnWidth defaultColumnWidth;

  /// The direction in which columns are ordered.
  final TextDirection? textDirection;

  /// The style to use when painting the boundary and interior divisions of the
  /// table.
  final TableBorder? border;

  /// The default vertical cell alignment.
  final TableCellVerticalAlignment defaultVerticalAlignment;

  /// The text baseline to use when aligning rows using
  /// [TableCellVerticalAlignment.baseline].
  final TextBaseline? textBaseline;

  /// The decoration for headers.
  final Decoration? headerRowDecoration;

  /// The decoration for rows.
  final Decoration? rowDecoration;

  /// Create state for this widget.
  @override
  State<TableBuilder> createState() => _TableBuilderState();
}

class _TableBuilderState extends State<TableBuilder> {
  /// The focus nodes to use.
  late final List<List<FocusNode>> _focusNodes;

  /// Initialise state.
  @override
  void initState() {
    _focusNodes = [];
    super.initState();
  }

  /// Dispose of the widget.
  @override
  void dispose() {
    super.dispose();
    for (final nodes in _focusNodes) {
      for (final node in nodes) {
        node.dispose();
      }
    }
  }

  /// Build the widget.
  @override
  Widget build(BuildContext context) {
    while (_focusNodes.length < widget.rowCount) {
      _focusNodes.add(
        List<FocusNode>.generate(
          widget.columns.length,
          (column) => FocusNode(
            debugLabel: 'Table cell ${_focusNodes.length + 1}, ${column + 1}',
          ),
        ),
      );
    }
    for (var i = 0; i < _focusNodes.length; i++) {
      final nodes = _focusNodes[i];
      while (nodes.length < widget.columns.length) {
        nodes.add(
          FocusNode(debugLabel: 'Table cell ${i + 1}, ${nodes.length + 1}'),
        );
      }
    }
    return Table(
      children: [
        TableRow(
          children: [
            for (var i = 0; i < widget.columns.length; i++)
              Semantics(
                container: true,
                role: SemanticsRole.columnHeader,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: widget.columns[i].headerBuilder(
                    widget.columns[i].header,
                  ),
                ),
              ),
          ],
          decoration: widget.headerRowDecoration,
        ),
        for (var rowIndex = 0; rowIndex < widget.rowCount; rowIndex++)
          TableRow(
            decoration: widget.rowDecoration,
            children: [
              for (
                var columnIndex = 0;
                columnIndex < widget.columns.length;
                columnIndex++
              )
                () {
                  final column = widget.columns[columnIndex];
                  final focusNode = _focusNodes[rowIndex][columnIndex];
                  final cell = column.cellBuilder(rowIndex, focusNode);
                  return TableCell(
                    key: cell.key,
                    verticalAlignment: cell.verticalAlignment,
                    child: CallbackShortcuts(
                      bindings: {
                        if (column.includeReaderShortcuts) ...{
                          CrossPlatformSingleActivator(
                            LogicalKeyboardKey.keyC,
                          ): () => context.announce(
                            '${column.header} (${columnIndex + 1} / ${widget.columns.length})',
                          ),
                          CrossPlatformSingleActivator(
                            LogicalKeyboardKey.keyR,
                          ): () => context.announce(
                            'Row ${rowIndex + 1} / ${widget.rowCount}',
                          ),
                        },
                        if (rowIndex > 0) ...{
                          CrossPlatformSingleActivator(
                            LogicalKeyboardKey.arrowUp,
                            alt: true,
                          ): () {
                            _focusNodes[rowIndex - 1][columnIndex]
                                .requestFocus();
                          },
                          CrossPlatformSingleActivator(
                            LogicalKeyboardKey.pageUp,
                            alt: true,
                          ): () {
                            _focusNodes[0][columnIndex].requestFocus();
                          },
                          CrossPlatformSingleActivator(
                            LogicalKeyboardKey.home,
                          ): () {
                            _focusNodes.first.first.requestFocus();
                          },
                        },
                        if (rowIndex < (widget.rowCount - 1)) ...{
                          CrossPlatformSingleActivator(
                            LogicalKeyboardKey.arrowDown,
                            alt: true,
                          ): () {
                            _focusNodes[rowIndex + 1][columnIndex]
                                .requestFocus();
                          },
                          CrossPlatformSingleActivator(
                            LogicalKeyboardKey.pageDown,
                            alt: true,
                          ): () {
                            _focusNodes.last[columnIndex].requestFocus();
                          },
                          CrossPlatformSingleActivator(
                            LogicalKeyboardKey.end,
                          ): () {
                            _focusNodes.last.last.requestFocus();
                          },
                        },
                        if (columnIndex > 0) ...{
                          CrossPlatformSingleActivator(
                            LogicalKeyboardKey.arrowLeft,
                            alt: true,
                          ): () {
                            _focusNodes[rowIndex][columnIndex - 1]
                                .requestFocus();
                          },
                          CrossPlatformSingleActivator(
                            LogicalKeyboardKey.home,
                            alt: true,
                          ): () {
                            _focusNodes[rowIndex].first.requestFocus();
                          },
                        },
                        if (columnIndex < (widget.columns.length - 1)) ...{
                          CrossPlatformSingleActivator(
                            LogicalKeyboardKey.arrowRight,
                            alt: true,
                          ): () {
                            _focusNodes[rowIndex][columnIndex + 1]
                                .requestFocus();
                          },
                          CrossPlatformSingleActivator(
                            LogicalKeyboardKey.end,
                            alt: true,
                          ): () {
                            _focusNodes[rowIndex].last.requestFocus();
                          },
                        },
                      },
                      child: cell.child,
                    ),
                  );
                }(),
            ],
          ),
      ],
      border: widget.border,
      columnWidths: widget.columnWidths,
      defaultColumnWidth: widget.defaultColumnWidth,
      defaultVerticalAlignment: widget.defaultVerticalAlignment,
      textBaseline: widget.textBaseline,
      textDirection: widget.textDirection,
    );
  }
}
