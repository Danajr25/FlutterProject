import 'package:flutter/material.dart';
import '../data/cuisine_data.dart';
import '../data/lifestyle_data.dart';
import '../data/nature_data.dart';
import '../data/scenic_data.dart';
import '../models/checklist_item.dart';
import '../models/place.dart';
import '../services/db_service.dart';
import '../theme/app_theme.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  List<ChecklistItem> _items = [];
  bool _loading = true;

  static final _allPlaces = [
    ...cuisinePlaces,
    ...scenicPlaces,
    ...lifestylePlaces,
    ...naturePlaces,
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await DbService.getChecklistItems();
    if (mounted) {
      setState(() {
        _items = items;
        _loading = false;
      });
    }
  }

  Future<void> _addPlace() async {
    final result = await showModalBottomSheet<Place>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        String search = '';
        return StatefulBuilder(
          builder: (ctx2, setModal) => DraggableScrollableSheet(
            initialChildSize: 0.75,
            maxChildSize: 0.9,
            builder: (_, scrollCtrl) => Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Add to Checklist',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          decoration: InputDecoration(
                            hintText: 'Search places...',
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: AppTheme.background,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onChanged: (v) =>
                              setModal(() => search = v),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollCtrl,
                      itemCount: _allPlaces
                          .where((p) => p.name
                              .toLowerCase()
                              .contains(search.toLowerCase()))
                          .length,
                      itemBuilder: (_, i) {
                        final filtered = _allPlaces
                            .where((p) => p.name
                                .toLowerCase()
                                .contains(search.toLowerCase()))
                            .toList();
                        final place = filtered[i];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage:
                                AssetImage(place.headerImage),
                            onBackgroundImageError: (_, _) {},
                            backgroundColor: _catColor(place.category)
                                .withValues(alpha: 0.2),
                          ),
                          title: Text(place.name),
                          subtitle: Text(
                            place.category.toUpperCase(),
                            style: TextStyle(
                              color: _catColor(place.category),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onTap: () => Navigator.pop(ctx, place),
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
    );

    if (result != null) {
      await DbService.insertChecklistItem(ChecklistItem(
        placeName: result.name,
        category: result.category,
      ));
      await _load();
    }
  }

  Future<void> _toggleDone(ChecklistItem item) async {
    item.isDone = !item.isDone;
    await DbService.updateChecklistItem(item);
    await _load();
  }

  Future<void> _delete(ChecklistItem item) async {
    await DbService.deleteChecklistItem(item.id!);
    await _load();
  }

  Color _catColor(String cat) {
    switch (cat) {
      case 'cuisine':
        return AppTheme.cuisineColor;
      case 'scenic':
        return AppTheme.scenicColor;
      case 'lifestyle':
        return AppTheme.lifestyleColor;
      default:
        return AppTheme.natureColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final done = _items.where((i) => i.isDone).length;
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Checklist'),
        backgroundColor: AppTheme.primary,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addPlace,
        backgroundColor: AppTheme.primary,
        icon: const Icon(Icons.add),
        label: const Text('Add Place'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                if (_items.isNotEmpty)
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '$done of ${_items.length} visited',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: AppTheme.textDark,
                                ),
                              ),
                              const SizedBox(height: 8),
                              LinearProgressIndicator(
                                value: _items.isEmpty
                                    ? 0
                                    : done / _items.length,
                                backgroundColor: Colors.grey.shade200,
                                color: AppTheme.primary,
                                borderRadius: BorderRadius.circular(4),
                                minHeight: 8,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          '${_items.isEmpty ? 0 : (done / _items.length * 100).round()}%',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                            color: AppTheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: _items.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.checklist_rounded,
                                  size: 80,
                                  color: Colors.grey.shade300),
                              const SizedBox(height: 16),
                              const Text(
                                'Your checklist is empty.',
                                style:
                                    TextStyle(color: AppTheme.textGrey),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Add places you want to visit!',
                                style: TextStyle(
                                    color: AppTheme.textGrey,
                                    fontSize: 13),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: _items.length,
                          itemBuilder: (ctx, i) {
                            final item = _items[i];
                            return Dismissible(
                              key: Key(item.id.toString()),
                              direction: DismissDirection.endToStart,
                              background: Container(
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.only(right: 20),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(Icons.delete,
                                    color: Colors.white),
                              ),
                              onDismissed: (_) => _delete(item),
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                decoration: BoxDecoration(
                                  color: item.isDone
                                      ? Colors.green.shade50
                                      : Colors.white,
                                  borderRadius:
                                      BorderRadius.circular(14),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black
                                          .withValues(alpha: 0.06),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: ListTile(
                                  leading: GestureDetector(
                                    onTap: () => _toggleDone(item),
                                    child: Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: item.isDone
                                            ? Colors.green
                                            : Colors.white,
                                        border: Border.all(
                                          color: item.isDone
                                              ? Colors.green
                                              : Colors.grey.shade400,
                                          width: 2,
                                        ),
                                      ),
                                      child: item.isDone
                                          ? const Icon(Icons.check,
                                              color: Colors.white, size: 18)
                                          : null,
                                    ),
                                  ),
                                  title: Text(
                                    item.placeName,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                      color: AppTheme.textDark,
                                      decoration: item.isDone
                                          ? TextDecoration.lineThrough
                                          : null,
                                    ),
                                  ),
                                  subtitle: Text(
                                    item.category.toUpperCase(),
                                    style: TextStyle(
                                      color: _catColor(item.category),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(
                                        Icons.delete_outline,
                                        color: Colors.red),
                                    onPressed: () => _delete(item),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
