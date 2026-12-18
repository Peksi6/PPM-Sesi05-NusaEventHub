import '../models/event_item.dart';

final List<EventItem> sampleEvents = [
  EventItem(
    id: 'EV001',
    title: 'Artificial Intelligence for the Future',
    category: 'AI',
    speaker: 'Tim AI Research',
    description: 'Mengenal kecerdasan buatan dan penerapannya dalam kehidupan.',
    venue: 'Auditorium Utama',
    date: DateTime(2027, 1, 10),
    quota: 100,
  ),
  EventItem(
    id: 'EV002',
    title: 'Flutter Mobile Development',
    category: 'Mobile',
    speaker: 'Tim Mobile Development',
    description: 'Workshop pengembangan aplikasi mobile menggunakan Flutter.',
    venue: 'Laboratorium Komputer',
    date: DateTime(2027, 1, 11),
    quota: 50,
  ),
  EventItem(
    id: 'EV003',
    title: 'Smart Technology with IoT',
    category: 'IoT',
    speaker: 'Tim IoT Research',
    description: 'Mempelajari teknologi Internet of Things dan smart devices.',
    venue: 'Ruang Seminar A',
    date: DateTime(2027, 1, 12),
    quota: 75,
  ),
  EventItem(
    id: 'EV004',
    title: 'Cybersecurity Awareness',
    category: 'Cybersecurity',
    speaker: 'Tim Cybersecurity',
    description: 'Mempelajari keamanan digital dan perlindungan data pribadi.',
    venue: 'Ruang Seminar B',
    date: DateTime(2027, 1, 13),
    quota: 80,
  ),
];
