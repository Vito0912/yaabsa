import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/common/top_edge_fade.dart';

class PinnedScrollHeader extends StatelessWidget {
  const PinnedScrollHeader({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return PinnedHeaderSliver(child: Stack(children: [const TopEdgeFade(), child]));
  }
}
