import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';

/// A widget for editing the state names of [worldFlag].
class EditStateNames extends ConsumerStatefulWidget {
  /// Create an instance.
  const EditStateNames({
    required this.database,
    required this.worldFlag,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The world flag whose state names can be edited.
  final WorldFlag worldFlag;

  /// Create state for this widget.
  @override
  EditStateNamesState createState() => EditStateNamesState();
}

/// State for [EditStateNames].
class EditStateNamesState extends ConsumerState<EditStateNames> {
  /// The focus nodes to use.
  late final List<FocusNode> _focusNodes;

  /// The state names to work with.
  late final List<String> stateNames;

  /// Initialise state.
  @override
  void initState() {
    super.initState();
    stateNames = widget.worldFlag.stateNames;
    _focusNodes = List<FocusNode>.generate(
      stateNames.length,
      (index) => FocusNode(),
    );
  }

  /// Dispose of the widget.
  @override
  void dispose() {
    super.dispose();
    for (final node in _focusNodes) {
      node.dispose();
    }
    _focusNodes.clear();
  }

  /// Build a widget.
  @override
  Widget build(BuildContext context) {
    final defaultValue = widget.worldFlag.defaultValue;
    final query = widget.database.managers.worldFlags.filter(
      (f) => f.id.equals(widget.worldFlag.id),
    );
    return SimpleScaffold(
      title: 'Edit State Names',
      body: CommonShortcuts(
        cancelCallback: context.pop,
        newCallback: _newStateName,
        child: stateNames.isEmpty
            ? AlertText(text: '${widget.worldFlag.name} has no state names.')
            : ListView.builder(
                itemBuilder: (context, index) {
                  final name = stateNames[index];
                  return ListTile(
                    autofocus: index == 0,
                    focusNode: _focusNodes[index],
                    title: Text(name),
                    selected: defaultValue == index,
                    onTap: () => context.pushWidgetBuilder(
                      (innerContext) => GetText(
                        onDone: (value) async {
                          innerContext.pop();
                          stateNames[index] = value;
                          await query.update(
                            (o) => o(stateNames: Value(stateNames)),
                          );
                          ref.invalidate(worldFlagsProvider(widget.database));
                          if (mounted) {
                            setState(() {});
                          }
                        },
                        labelText: 'Name',
                        text: name,
                        title: 'Rename State',
                      ),
                    ),
                  );
                },
                shrinkWrap: true,
                itemCount: stateNames.length,
              ),
      ),
      floatingActionButton: NewButton(
        onPressed: _newStateName,
        tooltip: 'New state name',
      ),
    );
  }

  /// Create a new state name.
  void _newStateName() {
    _focusNodes.add(FocusNode());
    setState(() {
      stateNames.add('Unknown State');
    });
    _focusNodes.last.requestFocus();
  }
}
