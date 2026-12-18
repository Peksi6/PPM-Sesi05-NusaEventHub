import 'package:material_ui/material_ui.dart';

import '../models/registration_ticket.dart';

class RegisteredTicketsScreen extends StatelessWidget {
  final List<RegistrationTicket> tickets;
  final ValueChanged<RegistrationTicket> onCancel;

  const RegisteredTicketsScreen({
    super.key,
    required this.tickets,
    required this.onCancel,
  });

  Future<bool> _confirmCancellation(
    BuildContext context,
    RegistrationTicket ticket,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.warning_amber_rounded,
            size: 40,
            color: Colors.orange,
          ),
          title: const Text('Batalkan Tiket?'),
          content: Text(
            'Apakah Anda yakin ingin membatalkan tiket '
            'seminar "${ticket.event.title}"?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Tidak'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
                foregroundColor: Theme.of(context).colorScheme.onError,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Ya, Batalkan'),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Widget _ticketInfo(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text('$label: $value')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    if (tickets.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.confirmation_number_outlined,
                size: 100,
                color: colors.primary,
              ),
              const SizedBox(height: 20),
              const Text(
                'Belum Ada Tiket',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Silakan daftar seminar atau workshop '
                'untuk mendapatkan tiket.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Tiket Terdaftar',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text('${tickets.length} tiket aktif'),
              const SizedBox(height: 6),
              const Text('Geser tiket ke kiri untuk membatalkan.'),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: tickets.length,
            itemBuilder: (context, index) {
              final ticket = tickets[index];

              return Dismissible(
                key: ValueKey(ticket.id),
                direction: DismissDirection.endToStart,
                confirmDismiss: (direction) {
                  return _confirmCancellation(context, ticket);
                },
                onDismissed: (direction) {
                  onCancel(ticket);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Tiket berhasil dibatalkan.')),
                  );
                },
                background: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.only(right: 24),
                  alignment: Alignment.centerRight,
                  decoration: BoxDecoration(
                    color: colors.error,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    Icons.delete_forever,
                    color: colors.onError,
                    size: 32,
                  ),
                ),
                child: Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        color: colors.primaryContainer,
                        child: Row(
                          children: [
                            Icon(
                              Icons.confirmation_number,
                              color: colors.onPrimaryContainer,
                              size: 32,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                ticket.event.title,
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: colors.onPrimaryContainer,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Chip(
                              avatar: const Icon(
                                Icons.check_circle,
                                size: 18,
                                color: Colors.green,
                              ),
                              label: const Text('Tiket Aktif'),
                              backgroundColor: Colors.green.shade50,
                              labelStyle: TextStyle(
                                color: Colors.green.shade900,
                              ),
                            ),
                            const SizedBox(height: 8),
                            _ticketInfo(Icons.tag, 'ID Tiket', ticket.id),
                            _ticketInfo(Icons.person, 'Nama', ticket.name),
                            _ticketInfo(Icons.badge, 'NIM', ticket.nim),
                            _ticketInfo(Icons.email, 'Email', ticket.email),
                            _ticketInfo(
                              Icons.phone,
                              'WhatsApp',
                              ticket.whatsapp,
                            ),
                            _ticketInfo(
                              Icons.groups,
                              'Peserta',
                              ticket.participantType,
                            ),
                            _ticketInfo(
                              Icons.calendar_month,
                              'Kehadiran',
                              _formatDate(ticket.attendanceDate),
                            ),
                            _ticketInfo(
                              Icons.location_on,
                              'Lokasi',
                              ticket.event.venue,
                            ),
                            _ticketInfo(
                              Icons.inventory_2,
                              'Seminar Kit',
                              ticket.seminarKit,
                            ),
                            _ticketInfo(
                              Icons.volunteer_activism,
                              'Donasi',
                              'Rp ${ticket.donation.toInt()}',
                            ),
                            const Divider(height: 24),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                icon: Icon(
                                  Icons.cancel_outlined,
                                  color: colors.error,
                                ),
                                label: Text(
                                  'Batalkan Tiket',
                                  style: TextStyle(color: colors.error),
                                ),
                                onPressed: () async {
                                  final confirmed = await _confirmCancellation(
                                    context,
                                    ticket,
                                  );

                                  if (!context.mounted) {
                                    return;
                                  }

                                  if (confirmed) {
                                    onCancel(ticket);

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Tiket berhasil dibatalkan.',
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
