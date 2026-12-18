import 'package:material_ui/material_ui.dart';

import '../models/event_item.dart';

class VenueMapViewer extends StatelessWidget {
  final List<EventItem> events;

  const VenueMapViewer({super.key, required this.events});

  IconData categoryIcon(String category) {
    switch (category) {
      case 'AI':
        return Icons.psychology;
      case 'Mobile':
        return Icons.phone_android;
      case 'IoT':
        return Icons.sensors;
      case 'Cybersecurity':
        return Icons.security;
      default:
        return Icons.event;
    }
  }

  void showPoster(BuildContext context, EventItem event) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: SizedBox(
          height: 420,
          child: InteractiveViewer(
            minScale: 0.5,
            maxScale: 4,
            child: Center(child: buildPoster(context, event)),
          ),
        ),
      ),
    );
  }

  Widget buildPoster(BuildContext context, EventItem event) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: 280,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colors.primaryContainer, colors.secondaryContainer],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            categoryIcon(event.category),
            size: 36,
            color: colors.onPrimaryContainer,
          ),
          const SizedBox(height: 8),
          Text(
            event.category.toUpperCase(),
            style: TextStyle(
              color: colors.onPrimaryContainer,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Flexible(
            child: Text(
              event.title,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: colors.onPrimaryContainer,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${event.date.day}/${event.date.month}/${event.date.year}',
            style: TextStyle(color: colors.onPrimaryContainer),
          ),
        ],
      ),
    );
  }

  Widget venueRoom(BuildContext context, String name, IconData icon) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      height: 85,
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        border: Border.all(color: colors.primary),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: colors.onPrimaryContainer),
          const SizedBox(height: 5),
          Flexible(
            child: Text(
              name,
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.onPrimaryContainer, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Galeri Poster',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text('Ketuk poster untuk memperbesar.'),
        const SizedBox(height: 16),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: events.length,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 230,
            mainAxisExtent: 210,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final event = events[index];

            return Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => showPoster(context, event),
                child: buildPoster(context, event),
              ),
            );
          },
        ),

        const SizedBox(height: 24),
        const Text(
          'Denah Venue',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text('Gunakan dua jari untuk zoom dan geser denah.'),
        const SizedBox(height: 12),

        Card(
          clipBehavior: Clip.antiAlias,
          child: SizedBox(
            height: 330,
            child: InteractiveViewer(
              minScale: 0.8,
              maxScale: 4,
              boundaryMargin: const EdgeInsets.all(40),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    venueRoom(context, 'Pintu Masuk', Icons.door_front_door),
                    Row(
                      children: [
                        Expanded(
                          child: venueRoom(
                            context,
                            'Auditorium Utama',
                            Icons.groups,
                          ),
                        ),
                        Expanded(
                          child: venueRoom(
                            context,
                            'Lab Komputer',
                            Icons.computer,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: venueRoom(
                            context,
                            'Ruang Seminar A',
                            Icons.meeting_room,
                          ),
                        ),
                        Expanded(
                          child: venueRoom(
                            context,
                            'Ruang Seminar B',
                            Icons.meeting_room,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
