import 'package:flutter/material.dart';

class ProfileFitur {
  final IconData icon;
  final String title;

  // Konstruktor yang benar
  const ProfileFitur({required this.icon, required this.title});
}

// Daftar item yang akan ditampilkan
final List<ProfileFitur> fitur = const [
  ProfileFitur(icon: Icons.account_circle, title: 'Akun'),
  ProfileFitur(icon: Icons.access_time_filled, title: 'Reminder Pintar'),
  ProfileFitur(icon: Icons.add_location_alt, title: 'Lokasi'),
  ProfileFitur(icon: Icons.local_offer, title: 'Promo'),
  ProfileFitur(icon: Icons.history, title: 'Riwayat pesanan'),
  ProfileFitur(icon: Icons.help_outline, title: 'Panduan umum'),
  ProfileFitur(icon: Icons.shield, title: 'Keamanan Akun'),
  ProfileFitur(icon: Icons.language, title: 'Bahasa'),
  ProfileFitur(icon: Icons.help_outline, title: 'Bantuan & Laporan'),
  ProfileFitur(icon: Icons.policy, title: 'Kebijakan Privasi'),
  ProfileFitur(icon: Icons.star_rate, title: 'Beri Rating'),
  ProfileFitur(icon: Icons.logout, title: 'Log Out'),
];
