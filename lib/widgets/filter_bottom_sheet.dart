import 'package:material_ui/material_ui.dart';

class FilterBottomSheet extends StatelessWidget {
  final String selectedCategory;

  const FilterBottomSheet({super.key, required this.selectedCategory});

  @override
  Widget build(BuildContext context) {
    const categories = ['Semua', 'AI', 'Mobile', 'IoT', 'Cybersecurity'];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Filter Kategori',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...categories.map(
              (category) => ListTile(
                title: Text(category),
                leading: Icon(
                  category == selectedCategory
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                ),
                onTap: () {
                  Navigator.pop(context, category);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
