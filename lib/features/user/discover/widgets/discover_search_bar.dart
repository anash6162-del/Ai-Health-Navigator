import 'package:material_ui/material_ui.dart';

class DiscoverSearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const DiscoverSearchBar({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Search health topics...',
        prefixIcon: const Icon(Icons.search, color: Color(0xFF168B83)),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
