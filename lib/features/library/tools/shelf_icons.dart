import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/ui/components/inputs/expressive_dropdown.dart';
import 'package:yaabsa/util/l10n.dart';

typedef ShelfIconOption = ({String id, String label, IconData icon});

const List<ShelfIconOption> kShelfIconOptions = <ShelfIconOption>[
  (id: 'book', label: 'Book', icon: Icons.book_outlined),
  (id: 'book-open', label: 'Open book', icon: Icons.menu_book_outlined),
  (id: 'bookmark', label: 'Bookmark', icon: Icons.bookmark_outline_rounded),
  (id: 'library', label: 'Library', icon: Icons.local_library_outlined),
  (id: 'notebook', label: 'Notebook', icon: Icons.note_alt_outlined),
  (id: 'headphones', label: 'Headphones', icon: Icons.headphones_outlined),
  (id: 'music', label: 'Music', icon: Icons.music_note_outlined),
  (id: 'microphone', label: 'Microphone', icon: Icons.mic_outlined),
  (id: 'film', label: 'Film', icon: Icons.movie_outlined),
  (id: 'camera', label: 'Camera', icon: Icons.photo_camera_outlined),
  (id: 'folder', label: 'Folder', icon: Icons.folder_outlined),
  (id: 'archive', label: 'Archive', icon: Icons.archive_outlined),
  (id: 'tag', label: 'Tag', icon: Icons.label_outline_rounded),
  (id: 'list', label: 'List', icon: Icons.format_list_bulleted_rounded),
  (id: 'grid', label: 'Grid', icon: Icons.grid_view_rounded),
  (id: 'layers', label: 'Layers', icon: Icons.layers_outlined),
  (id: 'leaf', label: 'Leaf', icon: Icons.eco_outlined),
  (id: 'tree', label: 'Tree', icon: Icons.park_outlined),
  (id: 'flower', label: 'Flower', icon: Icons.local_florist_outlined),
  (id: 'sun', label: 'Sun', icon: Icons.wb_sunny_outlined),
  (id: 'moon', label: 'Moon', icon: Icons.nightlight_outlined),
  (id: 'cloud', label: 'Cloud', icon: Icons.cloud_outlined),
  (id: 'atom', label: 'Atom', icon: Icons.science_outlined),
  (id: 'flask', label: 'Flask', icon: Icons.biotech_outlined),
  (id: 'brain', label: 'Brain', icon: Icons.psychology_outlined),
  (id: 'graduation', label: 'Graduation', icon: Icons.school_outlined),
  (id: 'telescope', label: 'Telescope', icon: Icons.travel_explore_outlined),
  (id: 'palette', label: 'Palette', icon: Icons.palette_outlined),
  (id: 'brush', label: 'Brush', icon: Icons.brush_outlined),
  (id: 'pen', label: 'Pen', icon: Icons.edit_outlined),
  (id: 'sparkles', label: 'Sparkles', icon: Icons.auto_awesome_outlined),
  (id: 'globe', label: 'Globe', icon: Icons.public_outlined),
  (id: 'map', label: 'Map', icon: Icons.map_outlined),
  (id: 'compass', label: 'Compass', icon: Icons.explore_outlined),
  (id: 'plane', label: 'Plane', icon: Icons.flight_outlined),
  (id: 'mountain', label: 'Mountain', icon: Icons.terrain_outlined),
  (id: 'running', label: 'Running', icon: Icons.directions_run_rounded),
  (id: 'trophy', label: 'Trophy', icon: Icons.emoji_events_outlined),
  (id: 'target', label: 'Target', icon: Icons.track_changes_outlined),
  (id: 'flame', label: 'Flame', icon: Icons.local_fire_department_outlined),
  (id: 'coffee', label: 'Coffee', icon: Icons.coffee_outlined),
  (id: 'apple', label: 'Apple', icon: Icons.restaurant_outlined),
  (id: 'wine', label: 'Wine', icon: Icons.wine_bar_outlined),
  (id: 'user', label: 'User', icon: Icons.person_outline_rounded),
  (id: 'users', label: 'Users', icon: Icons.group_outlined),
  (id: 'heart', label: 'Heart', icon: Icons.favorite_outline_rounded),
  (id: 'message', label: 'Message', icon: Icons.chat_bubble_outline_rounded),
  (id: 'star', label: 'Star', icon: Icons.star_outline_rounded),
  (id: 'lightning', label: 'Lightning', icon: Icons.bolt_outlined),
  (id: 'shield', label: 'Shield', icon: Icons.shield_outlined),
  (id: 'crown', label: 'Crown', icon: Icons.workspace_premium_outlined),
  (id: 'diamond', label: 'Diamond', icon: Icons.diamond_outlined),
  (id: 'infinity', label: 'Infinity', icon: Icons.all_inclusive_rounded),
  (id: 'clock', label: 'Clock', icon: Icons.schedule_outlined),
  (id: 'calendar', label: 'Calendar', icon: Icons.calendar_today_outlined),
];

final Map<String, IconData> _shelfIconById = <String, IconData>{
  for (final option in kShelfIconOptions) option.id: option.icon,
};

IconData? shelfIconData(String? id) {
  final normalized = id?.trim().toLowerCase();
  if (normalized == null || normalized.isEmpty) {
    return null;
  }

  return _shelfIconById[normalized];
}

class ShelfIconPickerField extends StatelessWidget {
  const ShelfIconPickerField({super.key, required this.value, required this.label, required this.onChanged});

  final String? value;
  final String label;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final normalized = value?.trim().toLowerCase();
    final selectedValue = normalized != null && _shelfIconById.containsKey(normalized) ? normalized : null;

    return YaabsaExpressiveDropdownField<String?>(
      value: selectedValue,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(shelfIconData(selectedValue) ?? Icons.bookmarks_outlined),
      ),
      options: <YaabsaDropdownOption<String?>>[
        YaabsaDropdownOption<String?>(
          value: null,
          label: context.l10n.statusNoneSelected,
          leadingIcon: const Icon(Icons.bookmarks_outlined),
        ),
        for (final option in kShelfIconOptions)
          YaabsaDropdownOption<String?>(value: option.id, label: option.label, leadingIcon: Icon(option.icon)),
      ],
      onChanged: onChanged,
    );
  }
}
