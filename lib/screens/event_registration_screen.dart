import 'package:material_ui/material_ui.dart';

import '../models/event_item.dart';
import '../models/registration_ticket.dart';

class EventRegistrationScreen extends StatefulWidget {
  final EventItem event;

  const EventRegistrationScreen({super.key, required this.event});

  @override
  State<EventRegistrationScreen> createState() =>
      _EventRegistrationScreenState();
}

class _EventRegistrationScreenState extends State<EventRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _nimController = TextEditingController();
  final _emailController = TextEditingController();
  final _whatsappController = TextEditingController();

  String _participantType = 'Mahasiswa';
  String _seminarKit = 'Reguler';
  DateTime? _attendanceDate;

  double _donation = 0;
  bool _agreedToRules = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _nimController.dispose();
    _emailController.dispose();
    _whatsappController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _attendanceDate ?? widget.event.date,
      firstDate: DateTime(2026, 1, 1),
      lastDate: DateTime(2030, 12, 31),
    );

    if (selected != null && mounted) {
      setState(() {
        _attendanceDate = selected;
      });
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _submitRegistration() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_attendanceDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Silakan pilih tanggal kehadiran.')),
      );
      return;
    }

    if (!_agreedToRules) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Anda harus menyetujui tata tertib.')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    final ticket = RegistrationTicket(
      id: 'TKT-${DateTime.now().millisecondsSinceEpoch}',
      event: widget.event,
      name: _nameController.text.trim(),
      nim: _nimController.text.trim(),
      email: _emailController.text.trim(),
      whatsapp: _whatsappController.text.trim(),
      participantType: _participantType,
      attendanceDate: _attendanceDate!,
      seminarKit: _seminarKit,
      donation: _donation,
      agreedToRules: _agreedToRules,
    );

    setState(() {
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pendaftaran seminar berhasil!'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context, ticket);
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: const OutlineInputBorder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Pendaftaran Seminar')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.event.category,
                        style: TextStyle(
                          color: colors.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.event.title,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.event.description,
                        style: TextStyle(color: colors.onPrimaryContainer),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Lokasi: ${widget.event.venue}',
                        style: TextStyle(color: colors.onPrimaryContainer),
                      ),
                      Text(
                        'Tanggal: ${_formatDate(widget.event.date)}',
                        style: TextStyle(color: colors.onPrimaryContainer),
                      ),
                    ],
                  ),
                ),

                _sectionTitle('Data Peserta'),

                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: _decoration('Nama Lengkap', Icons.person),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama lengkap wajib diisi';
                    }

                    if (value.trim().length < 3) {
                      return 'Nama minimal 3 karakter';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _nimController,
                  keyboardType: TextInputType.number,
                  decoration: _decoration('NIM', Icons.badge),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'NIM wajib diisi';
                    }

                    if (!RegExp(r'^\d{8,15}$').hasMatch(value.trim())) {
                      return 'NIM harus terdiri dari 8-15 angka';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _decoration('Email', Icons.email),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email wajib diisi';
                    }

                    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                        .hasMatch(value.trim())) {
                      return 'Format email tidak valid';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _whatsappController,
                  keyboardType: TextInputType.phone,
                  decoration: _decoration('Nomor WhatsApp', Icons.phone),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nomor WhatsApp wajib diisi';
                    }

                    if (!RegExp(r'^(\+62|62|08)\d{8,12}$')
                        .hasMatch(value.trim())) {
                      return 'Nomor WhatsApp tidak valid';
                    }

                    return null;
                  },
                ),

                _sectionTitle('Informasi Kehadiran'),

                DropdownButtonFormField<String>(
                  initialValue: _participantType,
                  decoration: _decoration('Tipe Peserta', Icons.groups),
                  items: const [
                    DropdownMenuItem(
                      value: 'Mahasiswa',
                      child: Text('Mahasiswa'),
                    ),
                    DropdownMenuItem(value: 'Dosen', child: Text('Dosen')),
                    DropdownMenuItem(value: 'Umum', child: Text('Umum')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _participantType = value;
                      });
                    }
                  },
                ),

                const SizedBox(height: 16),

                InkWell(
                  onTap: _selectDate,
                  child: InputDecorator(
                    decoration: _decoration(
                      'Tanggal Kehadiran',
                      Icons.calendar_month,
                    ),
                    child: Text(
                      _attendanceDate == null
                          ? 'Pilih tanggal'
                          : _formatDate(_attendanceDate!),
                    ),
                  ),
                ),

                _sectionTitle('Paket Seminar Kit'),

                DropdownButtonFormField<String>(
                  initialValue: _seminarKit,
                  decoration: _decoration('Pilih Paket', Icons.inventory_2),
                  items: const [
                    DropdownMenuItem(value: 'Reguler', child: Text('Reguler')),
                    DropdownMenuItem(value: 'Premium', child: Text('Premium')),
                    DropdownMenuItem(
                      value: 'Tanpa Kit',
                      child: Text('Tanpa Kit'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _seminarKit = value;
                      });
                    }
                  },
                ),

                _sectionTitle('Donasi Sukarela'),

                Text(
                  'Rp ${_donation.toInt()}',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: colors.primary,
                  ),
                ),

                Slider(
                  value: _donation,
                  min: 0,
                  max: 100000,
                  divisions: 20,
                  label: 'Rp ${_donation.toInt()}',
                  onChanged: (value) {
                    setState(() {
                      _donation = value;
                    });
                  },
                ),

                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text('Rp 0'), Text('Rp 100.000')],
                ),

                _sectionTitle('Persetujuan Tata Tertib'),

                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _agreedToRules,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text('Saya menyetujui tata tertib seminar.'),
                  subtitle: const Text(
                    'Hadir tepat waktu dan menjaga ketertiban selama kegiatan.',
                  ),
                  onChanged: (value) {
                    setState(() {
                      _agreedToRules = value ?? false;
                    });
                  },
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton.icon(
                    onPressed: _isLoading ? null : _submitRegistration,
                    icon: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.confirmation_number),
                    label: Text(
                      _isLoading
                          ? 'Memproses pendaftaran...'
                          : 'Daftar Sekarang',
                    ),
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
