import 'package:material_ui/material_ui.dart';

import '../data/sample_events.dart';
import '../models/event_item.dart';
import '../models/registration_ticket.dart';
import '../widgets/event_card.dart';
import '../widgets/filter_bottom_sheet.dart';
import '../widgets/venue_map_viewer.dart';
import 'event_registration_screen.dart';
import 'registered_tickets_screen.dart';

class HomeEventsScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeChanged;

  const HomeEventsScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<HomeEventsScreen> createState() => _HomeEventsScreenState();
}

class _HomeEventsScreenState extends State<HomeEventsScreen> {
  int _selectedIndex = 0;
  String _selectedCategory = 'Semua';

  final List<RegistrationTicket> _tickets = [];

  List<EventItem> get _filteredEvents {
    if (_selectedCategory == 'Semua') {
      return sampleEvents;
    }

    return sampleEvents
        .where((event) => event.category == _selectedCategory)
        .toList();
  }

  Future<void> _showFilter() async {
    final category = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return FilterBottomSheet(selectedCategory: _selectedCategory);
      },
    );

    if (category != null && mounted) {
      setState(() {
        _selectedCategory = category;
      });
    }
  }

  Future<void> _openRegistration(EventItem event) async {
    final ticket = await Navigator.push<RegistrationTicket>(
      context,
      MaterialPageRoute(
        builder: (context) {
          return EventRegistrationScreen(event: event);
        },
      ),
    );

    if (ticket != null && mounted) {
      setState(() {
        _tickets.add(ticket);
        _selectedIndex = 2;
      });
    }
  }

  void _cancelTicket(RegistrationTicket ticket) {
    setState(() {
      _tickets.removeWhere((item) => item.id == ticket.id);
    });
  }

  Widget _buildSeminarPage() {
    final colors = Theme.of(context).colorScheme;
    final events = _filteredEvents;

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: events.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Banner utama yang lebih ringkas
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      colors.primaryContainer,
                      colors.secondaryContainer,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.school,
                      size: 32,
                      color: colors.onPrimaryContainer,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Explore, Learn & Connect',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Temukan seminar dan workshop teknologi.',
                            style: TextStyle(
                              fontSize: 11,
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Judul dan tombol filter
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Seminar & Workshop',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: _showFilter,
                    icon: const Icon(Icons.filter_list, size: 16),
                    label: const Text('Filter', style: TextStyle(fontSize: 12)),
                    style: OutlinedButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ],
              ),

              // Kategori aktif
              Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Chip(
                    visualDensity: VisualDensity.compact,
                    avatar: const Icon(Icons.category, size: 15),
                    label: Text(
                      _selectedCategory,
                      style: const TextStyle(fontSize: 11),
                    ),
                    onDeleted: _selectedCategory == 'Semua'
                        ? null
                        : () {
                            setState(() {
                              _selectedCategory = 'Semua';
                            });
                          },
                  ),
                  Text(
                    '${events.length} kegiatan',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              if (events.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(20),
                  child: Center(
                    child: Text('Tidak ada seminar pada kategori ini.'),
                  ),
                ),
            ],
          );
        }

        final event = events[index - 1];

        return EventCard(event: event, onTap: () => _openRegistration(event));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildSeminarPage(),
      VenueMapViewer(events: sampleEvents),
      RegisteredTicketsScreen(tickets: _tickets, onCancel: _cancelTicket),
    ];

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 52,
        leadingWidth: 42,
        leading: const Icon(Icons.school),
        title: const Text(
          'NusaEvent Hub',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: widget.isDarkMode
                ? 'Aktifkan Mode Terang'
                : 'Aktifkan Mode Gelap',
            onPressed: widget.onThemeChanged,
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
          ),
          IconButton(
            tooltip: 'Tiket Terdaftar',
            onPressed: () {
              setState(() {
                _selectedIndex = 2;
              });
            },
            icon: Badge(
              isLabelVisible: _tickets.isNotEmpty,
              label: Text('${_tickets.length}'),
              child: const Icon(Icons.confirmation_number_outlined),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),

      body: SafeArea(
        child: IndexedStack(index: _selectedIndex, children: pages),
      ),

      bottomNavigationBar: NavigationBar(
        height: 65,
        selectedIndex: _selectedIndex,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.event_note_outlined),
            selectedIcon: Icon(Icons.event_note),
            label: 'Seminar',
          ),
          const NavigationDestination(
            icon: Icon(Icons.photo_library_outlined),
            selectedIcon: Icon(Icons.photo_library),
            label: 'Galeri',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _tickets.isNotEmpty,
              label: Text('${_tickets.length}'),
              child: const Icon(Icons.confirmation_number_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: _tickets.isNotEmpty,
              label: Text('${_tickets.length}'),
              child: const Icon(Icons.confirmation_number),
            ),
            label: 'Tiket',
          ),
        ],
      ),
    );
  }
}
