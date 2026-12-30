import 'package:flutter/widgets.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

String _key(String name) => name.replaceAll('-', '').toLowerCase();

final Map<String, IconData> _mdiByName = {
  for (final icon in MdiIcons.values) _key(icon.metadata.name): icon,
};

IconData mdiFromString(String name) =>
    _mdiByName[_key(name)] ?? MdiIcons.checkCircle;